import { NextResponse } from 'next/server';
import prisma from '@/lib/prisma';

export const dynamic = 'force-dynamic';

/* ── Server-side per-subject cache (10 min TTL) ── */
const yearsCache = new Map(); // subjectId → { years, expiry }
const YEARS_TTL_MS = 10 * 60 * 1000;

// GET /api/questions/years?subjectId=X  — returns distinct years + count for that subject
export async function GET(request) {
  try {
    const { searchParams } = new URL(request.url);
    const subjectId = searchParams.get('subjectId');

    if (!subjectId) {
      return NextResponse.json({ error: 'subjectId is required' }, { status: 400 });
    }

    const now = Date.now();
    const cached = yearsCache.get(subjectId);
    if (cached && now < cached.expiry) {
      return NextResponse.json({ years: cached.years }, {
        headers: { 'Cache-Control': 'public, max-age=600, stale-while-revalidate=60' },
      });
    }

    // Get all years with their question counts for this subject
    const rows = await prisma.question.groupBy({
      by: ['year'],
      where: { subjectId: parseInt(subjectId) },
      _count: { id: true },
      orderBy: { year: 'desc' },
    });

    const years = rows.map((r) => ({ year: r.year, count: r._count.id }));

    // Update cache
    yearsCache.set(subjectId, { years, expiry: now + YEARS_TTL_MS });

    return NextResponse.json({ years }, {
      headers: { 'Cache-Control': 'public, max-age=600, stale-while-revalidate=60' },
    });
  } catch (error) {
    console.error('Years fetch error:', error);
    return NextResponse.json({ error: 'Failed to fetch years' }, { status: 500 });
  }
}

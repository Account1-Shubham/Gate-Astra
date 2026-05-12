import { NextResponse } from 'next/server';
import prisma from '@/lib/prisma';

export const dynamic = 'force-dynamic';

/* ── Server-side in-memory cache (5 min TTL) ── */
let cachedBranches = null;
let cacheExpiry = 0;
const CACHE_TTL_MS = 5 * 60 * 1000; // 5 minutes

export async function GET() {
  try {
    const now = Date.now();

    // Return cached data if still fresh
    if (cachedBranches && now < cacheExpiry) {
      return NextResponse.json(cachedBranches, {
        headers: {
          'Cache-Control': 'public, max-age=300, stale-while-revalidate=60',
        },
      });
    }

    // Fetch branches and common subjects in parallel
    const [branches, commonSubjects] = await Promise.all([
      prisma.branch.findMany({
        include: {
          subjects: {
            include: {
              _count: { select: { questions: true } },
            },
            orderBy: { name: 'asc' },
          },
        },
        orderBy: { name: 'asc' },
      }),
      prisma.subject.findMany({
        where: { isCommon: true },
        include: {
          _count: { select: { questions: true } },
        },
        orderBy: { name: 'asc' },
      }),
    ]);

    const payload = { branches, commonSubjects };

    // Update cache
    cachedBranches = payload;
    cacheExpiry = now + CACHE_TTL_MS;

    return NextResponse.json(payload, {
      headers: {
        'Cache-Control': 'public, max-age=300, stale-while-revalidate=60',
      },
    });
  } catch (error) {
    console.error('Branches error:', error);
    return NextResponse.json({ error: 'Failed to fetch branches' }, { status: 500 });
  }
}

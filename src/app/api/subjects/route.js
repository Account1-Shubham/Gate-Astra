import { NextResponse } from 'next/server';
import { requireAdmin } from '@/lib/adminCheck';
import prisma from '@/lib/prisma';

export const dynamic = 'force-dynamic';

/* ── Server-side per-branch cache (5 min TTL) ── */
const subjectsCache = new Map(); // branchId|'all' → { subjects, expiry }
const SUBJECTS_TTL_MS = 5 * 60 * 1000;

export async function GET(request) {
  try {
    const { searchParams } = new URL(request.url);
    const branchId = searchParams.get('branchId');
    const cacheKey = branchId || 'all';

    const now = Date.now();
    const cached = subjectsCache.get(cacheKey);
    if (cached && now < cached.expiry) {
      return NextResponse.json({ subjects: cached.subjects }, {
        headers: { 'Cache-Control': 'public, max-age=300, stale-while-revalidate=60' },
      });
    }

    const where = {};
    if (branchId) {
      where.OR = [
        { branchId: parseInt(branchId) },
        { isCommon: true },
      ];
    }

    const subjects = await prisma.subject.findMany({
      where,
      include: {
        _count: { select: { questions: true } },
        branch: { select: { id: true, name: true, code: true } },
      },
      orderBy: { name: 'asc' },
    });

    subjectsCache.set(cacheKey, { subjects, expiry: now + SUBJECTS_TTL_MS });

    return NextResponse.json({ subjects }, {
      headers: { 'Cache-Control': 'public, max-age=300, stale-while-revalidate=60' },
    });
  } catch (error) {
    console.error('Subjects error:', error);
    return NextResponse.json({ error: 'Failed to fetch subjects' }, { status: 500 });
  }
}

// POST - Create subject (ADMIN only)
export async function POST(request) {
  try {
    const auth = await requireAdmin();
    if (!auth.authorized) {
      return NextResponse.json({ error: auth.error }, { status: auth.status });
    }

    const body = await request.json();
    const { name, code, branchId, isCommon } = body;

    if (!name || !code) {
      return NextResponse.json({ error: 'Name and Code are required' }, { status: 400 });
    }

    const subject = await prisma.subject.create({
      data: {
        name,
        code,
        branchId: branchId ? parseInt(branchId) : null,
        isCommon: Boolean(isCommon)
      }
    });

    return NextResponse.json({ subject });
  } catch (error) {
    console.error('Create subject error:', error);
    if (error.code === 'P2002') {
       return NextResponse.json({ error: 'Subject code already exists' }, { status: 400 });
    }
    return NextResponse.json({ error: 'Failed to create subject' }, { status: 500 });
  }
}

// DELETE - Delete subject (ADMIN only)
export async function DELETE(request) {
  try {
    const auth = await requireAdmin();
    if (!auth.authorized) {
      return NextResponse.json({ error: auth.error }, { status: auth.status });
    }

    const { searchParams } = new URL(request.url);
    const id = searchParams.get('id');

    if (!id) {
      return NextResponse.json({ error: 'Subject ID is required' }, { status: 400 });
    }

    const subject = await prisma.subject.findUnique({
      where: { id: parseInt(id) },
      include: { _count: { select: { questions: true } } }
    });

    if (!subject) {
      return NextResponse.json({ error: 'Subject not found' }, { status: 404 });
    }

    if (subject._count.questions > 0) {
      return NextResponse.json({ error: `Cannot delete: ${subject._count.questions} questions are linked` }, { status: 400 });
    }

    await prisma.subject.delete({
      where: { id: parseInt(id) }
    });

    return NextResponse.json({ message: 'Subject deleted successfully' });
  } catch (error) {
    console.error('Delete subject error:', error);
    return NextResponse.json({ error: 'Failed to delete subject' }, { status: 500 });
  }
}

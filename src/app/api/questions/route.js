import { NextResponse } from 'next/server';
import prisma from '@/lib/prisma';

export const dynamic = 'force-dynamic';

export async function GET(request) {
  try {
    const { searchParams } = new URL(request.url);
    const subjectId = searchParams.get('subjectId');
    const branchId = searchParams.get('branchId');
    const year = searchParams.get('year');
    const page = parseInt(searchParams.get('page') || '1');
    const limit = parseInt(searchParams.get('limit') || '20');
    const skip = (page - 1) * limit;

    const where = {};
    if (subjectId) where.subjectId = parseInt(subjectId);
    if (year) where.year = parseInt(year);
    if (branchId) {
      // Questions from this branch's subjects + common subjects
      where.subject = {
        OR: [
          { branchId: parseInt(branchId) },
          { isCommon: true },
        ],
      };
    }

    const sort = searchParams.get('sort');

    const [questions, total] = await Promise.all([
      prisma.question.findMany({
        where,
        include: { subject: { include: { branch: true } } },
        skip,
        take: limit,
        orderBy: sort === 'recent' ? [{ id: 'desc' }] : [{ year: 'desc' }, { id: 'asc' }],
      }),
      prisma.question.count({ where }),
    ]);

    return NextResponse.json({
      questions,
      pagination: { page, limit, total, totalPages: Math.ceil(total / limit) },
    });
  } catch (error) {
    console.error('Questions fetch error:', error);
    return NextResponse.json({ error: 'Failed to fetch questions' }, { status: 500 });
  }
}

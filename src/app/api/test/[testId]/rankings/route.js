import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

export async function GET(request, { params }) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });

    const { testId } = params;

    // Fetch all completed attempts for this test, include user name
    const attempts = await prisma.testAttempt.findMany({
      where: { testId, submittedAt: { not: null } },
      include: { user: { select: { id: true, name: true } } },
      orderBy: [{ score: 'desc' }, { submittedAt: 'asc' }],
    });

    const rankings = attempts.map((a, idx) => {
      const timeTaken = a.startedAt && a.submittedAt
        ? Math.floor((new Date(a.submittedAt) - new Date(a.startedAt)) / 1000)
        : null;
      const pct = a.totalMarks > 0 ? Math.round((Math.max(0, a.score) / a.totalMarks) * 100) : 0;
      return {
        rank: idx + 1,
        userId: a.user.id,
        name: a.user.name,
        score: a.score,
        totalMarks: a.totalMarks,
        percentage: pct,
        timeTakenSeconds: timeTaken,
        isCurrentUser: a.user.id === session.user.id,
      };
    });

    return NextResponse.json({ rankings, totalParticipants: rankings.length });
  } catch (error) {
    console.error('Rankings fetch error:', error);
    return NextResponse.json({ error: 'Failed to fetch rankings' }, { status: 500 });
  }
}

import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

// GET /api/test/[testId]/leaderboard
export async function GET(request, { params }) {
  try {
    const { testId } = params;

    const test = await prisma.test.findUnique({
      where: { id: testId },
      select: { id: true, title: true, expiresAt: true, duration: true },
    });

    if (!test) {
      return NextResponse.json({ error: 'Test not found' }, { status: 404 });
    }

    // Fetch all submitted attempts, filter by expiry if set
    const where = {
      testId,
      submittedAt: { not: null },
      score: { not: null },
    };

    if (test.expiresAt) {
      where.submittedAt = { not: null, lte: test.expiresAt };
    }

    const attempts = await prisma.testAttempt.findMany({
      where,
      include: {
        user: { select: { id: true, name: true } },
      },
      orderBy: [{ score: 'desc' }, { submittedAt: 'asc' }],
    });

    const session = await getServerSession(authOptions);
    const currentUserId = session?.user?.id;

    const leaderboard = attempts.map((a, i) => ({
      rank: i + 1,
      userId: a.user.id,
      userName: a.user.name,
      isCurrentUser: a.user.id === currentUserId,
      score: a.score,
      totalMarks: a.totalMarks,
      percentage: a.totalMarks > 0 ? Math.round((Math.max(0, a.score) / a.totalMarks) * 100) : 0,
      submittedAt: a.submittedAt,
      startedAt: a.startedAt,
    }));

    const isExpired = test.expiresAt ? new Date() > new Date(test.expiresAt) : false;

    return NextResponse.json({
      leaderboard,
      testTitle: test.title,
      expiresAt: test.expiresAt,
      isExpired,
      totalParticipants: leaderboard.length,
    });
  } catch (error) {
    console.error('Leaderboard error:', error);
    return NextResponse.json({ error: 'Failed to fetch leaderboard' }, { status: 500 });
  }
}

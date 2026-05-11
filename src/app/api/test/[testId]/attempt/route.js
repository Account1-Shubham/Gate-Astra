import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

export async function POST(request, { params }) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { testId } = params;
    const { action } = await request.json();

    if (action === 'start') {
      // Check for existing attempt first
      const existing = await prisma.testAttempt.findUnique({
        where: {
          testId_userId: {
            testId,
            userId: session.user.id,
          },
        },
      });

      // If already submitted, block re-attempt
      if (existing?.submittedAt) {
        return NextResponse.json(
          { error: 'You have already submitted this test' },
          { status: 400 }
        );
      }

      // If already started but not submitted, resume
      if (existing) {
        return NextResponse.json({ attemptId: existing.id, startedAt: existing.startedAt });
      }

      // Create new attempt — use try/catch for race condition safety
      const test = await prisma.test.findUnique({
        where: { id: testId },
        include: { questions: true },
      });

      if (!test) {
        return NextResponse.json(
          { error: 'Test not found' },
          { status: 404 }
        );
      }

      try {
        const attempt = await prisma.testAttempt.create({
          data: {
            testId,
            userId: session.user.id,
            totalMarks: test.questions.length,
          },
        });
        return NextResponse.json({ attemptId: attempt.id, startedAt: attempt.startedAt });
      } catch (createError) {
        // Race condition: another request created the attempt between our check and create
        if (createError.code === 'P2002') {
          const retried = await prisma.testAttempt.findUnique({
            where: {
              testId_userId: { testId, userId: session.user.id },
            },
          });
          if (retried) {
            return NextResponse.json({ attemptId: retried.id, startedAt: retried.startedAt });
          }
        }
        throw createError;
      }
    }

    return NextResponse.json({ error: 'Invalid action' }, { status: 400 });
  } catch (error) {
    console.error('Test attempt error:', error);
    return NextResponse.json(
      { error: 'Failed to process request' },
      { status: 500 }
    );
  }
}

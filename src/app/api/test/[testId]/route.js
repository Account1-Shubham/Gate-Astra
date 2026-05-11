import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

export async function GET(request, { params }) {
  try {
    const { testId } = params;

    const test = await prisma.test.findUnique({
      where: { id: testId },
      include: {
        creator: { select: { name: true } },
        questions: {
          include: {
            question: {
              include: { subject: true },
            },
          },
          orderBy: { order: 'asc' },
        },
      },
    });

    if (!test) {
      return NextResponse.json({ error: 'Test not found' }, { status: 404 });
    }

    // Check if user has already attempted
    const session = await getServerSession(authOptions);
    let attempt = null;
    if (session) {
      attempt = await prisma.testAttempt.findUnique({
        where: {
          testId_userId: {
            testId,
            userId: session.user.id,
          },
        },
      });
    }

    const isSubmitted = !!attempt?.submittedAt;

    // Map questions — hide correct answers until submitted
    const questions = test.questions.map((tq) => {
      const q = { ...tq.question };
      if (!isSubmitted) {
        delete q.correctOption;
        delete q.correctOptions;
        delete q.numericalAnswer;
        delete q.numericalRangeLow;
        delete q.numericalRangeHigh;
        delete q.explanation;
        delete q.explanationImageUrl;
      }
      return {
        order: tq.order,
        ...q,
      };
    });

    // Build section metadata by scanning subject.isCommon
    // Works for both full tests and custom tests
    let sections = null;
    const gaQuestions = questions.filter(q => q.subject && q.subject.isCommon);
    const techQuestions = questions.filter(q => !q.subject || !q.subject.isCommon);

    if (gaQuestions.length > 0 && techQuestions.length > 0) {
      // GA comes first (ordered by 'order' field), then Technical
      sections = [
        { label: 'General Aptitude', start: 1, end: gaQuestions.length },
        { label: 'Technical', start: gaQuestions.length + 1, end: questions.length },
      ];
    } else if (gaQuestions.length > 0) {
      sections = [{ label: 'General Aptitude', start: 1, end: questions.length }];
    } else if (techQuestions.length > 0) {
      sections = [{ label: 'Technical', start: 1, end: questions.length }];
    }

    return NextResponse.json({
      test: {
        id: test.id,
        title: test.title,
        duration: test.duration,
        createdAt: test.createdAt,
        creatorName: test.creator.name,
        questionCount: test.questions.length,
        isFullTest: test.isFullTest,
        joinCode: test.joinCode,
        expiresAt: test.expiresAt,
      },
      questions,
      sections,
      attempt: attempt
        ? {
            id: attempt.id,
            startedAt: attempt.startedAt,
            submittedAt: attempt.submittedAt,
            score: attempt.score,
            totalMarks: attempt.totalMarks,
          }
        : null,
    });
  } catch (error) {
    console.error('Test fetch error:', error);
    return NextResponse.json({ error: 'Failed to fetch test' }, { status: 500 });
  }
}

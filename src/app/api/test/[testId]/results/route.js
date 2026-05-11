import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

export async function GET(request, { params }) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { testId } = params;

    const attempt = await prisma.testAttempt.findUnique({
      where: {
        testId_userId: {
          testId,
          userId: session.user.id,
        },
      },
      include: {
        test: {
          include: {
            creator: { select: { name: true } },
          },
        },
        responses: {
          include: {
            question: {
              include: { subject: true },
            },
          },
        },
      },
    });

    if (!attempt) {
      return NextResponse.json(
        { error: 'No attempt found for this test' },
        { status: 404 }
      );
    }

    if (!attempt.submittedAt) {
      return NextResponse.json(
        { error: 'Test has not been submitted yet' },
        { status: 400 }
      );
    }

    const results = attempt.responses.map((r) => {
      const q = r.question;
      let isCorrect = false;

      if (q.questionType === 'MCQ') {
        isCorrect = r.selectedOption === q.correctOption;
      } else if (q.questionType === 'MSQ') {
        if (r.selectedOptions && q.correctOptions) {
          const selected = new Set(r.selectedOptions.split(','));
          const correct = new Set(q.correctOptions.split(','));
          isCorrect = selected.size === correct.size && [...correct].every(c => selected.has(c));
        }
      } else if (q.questionType === 'NAT') {
        if (r.numericalAnswer !== null) {
          const low = q.numericalRangeLow ?? q.numericalAnswer;
          const high = q.numericalRangeHigh ?? q.numericalAnswer;
          isCorrect = r.numericalAnswer >= low && r.numericalAnswer <= high;
        }
      }

      return {
        questionId: r.questionId,
        questionType: q.questionType,
        marks: q.marks,
        negativeMarks: q.negativeMarks,
        marksAwarded: r.marksAwarded,
        questionText: q.questionText,
        questionImageUrl: q.questionImageUrl,
        optionA: q.optionA,
        optionAImageUrl: q.optionAImageUrl,
        optionB: q.optionB,
        optionBImageUrl: q.optionBImageUrl,
        optionC: q.optionC,
        optionCImageUrl: q.optionCImageUrl,
        optionD: q.optionD,
        optionDImageUrl: q.optionDImageUrl,
        correctOption: q.correctOption,
        correctOptions: q.correctOptions,
        numericalAnswer: q.numericalAnswer,
        numericalRangeLow: q.numericalRangeLow,
        numericalRangeHigh: q.numericalRangeHigh,
        selectedOption: r.selectedOption,
        selectedOptions: r.selectedOptions,
        userNumericalAnswer: r.numericalAnswer,
        isCorrect,
        explanation: q.explanation,
        explanationImageUrl: q.explanationImageUrl,
        subject: q.subject.name,
      };
    });

    return NextResponse.json({
      attempt: {
        id: attempt.id,
        score: attempt.score,
        totalMarks: attempt.totalMarks,
        startedAt: attempt.startedAt,
        submittedAt: attempt.submittedAt,
        percentage: attempt.totalMarks > 0
          ? Math.round((Math.max(0, attempt.score) / attempt.totalMarks) * 100)
          : 0,
      },
      test: {
        id: attempt.test.id,
        title: attempt.test.title,
        creatorName: attempt.test.creator.name,
      },
      results,
    });
  } catch (error) {
    console.error('Results fetch error:', error);
    return NextResponse.json(
      { error: 'Failed to fetch results' },
      { status: 500 }
    );
  }
}

import { NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import prisma from '@/lib/prisma';

/**
 * GATE Marking Scheme:
 * - MCQ: +marks if correct, -negativeMarks if wrong, 0 if unanswered
 * - MSQ: +marks only if ALL correct options selected (no partial, no negative)
 * - NAT: +marks if answer is within range, 0 otherwise (no negative)
 */
function calculateMarks(question, answer) {
  const { questionType, marks, negativeMarks } = question;

  if (questionType === 'MCQ') {
    const selected = answer?.selectedOption;
    if (!selected) return 0; // unanswered
    if (selected === question.correctOption) return marks;
    return -negativeMarks; // wrong answer
  }

  if (questionType === 'MSQ') {
    const selected = answer?.selectedOptions;
    if (!selected || selected.length === 0) return 0; // unanswered

    const correctSet = new Set(question.correctOptions.split(',').map(s => s.trim()));
    const selectedSet = new Set(selected);

    // Must match exactly — all correct selected, no extra
    if (correctSet.size !== selectedSet.size) return 0;
    for (const opt of correctSet) {
      if (!selectedSet.has(opt)) return 0;
    }
    return marks; // all correct
  }

  if (questionType === 'NAT') {
    const userAnswer = answer?.numericalAnswer;
    if (userAnswer === null || userAnswer === undefined || userAnswer === '') return 0;

    const numVal = parseFloat(userAnswer);
    if (isNaN(numVal)) return 0;

    // Check if within accepted range
    const low = question.numericalRangeLow ?? question.numericalAnswer;
    const high = question.numericalRangeHigh ?? question.numericalAnswer;

    if (numVal >= low && numVal <= high) return marks;
    return 0; // NAT has no negative marking
  }

  return 0;
}

export async function POST(request, { params }) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { testId } = params;
    const { answers } = await request.json();
    // answers: { questionId: { selectedOption, selectedOptions, numericalAnswer } }

    const attempt = await prisma.testAttempt.findUnique({
      where: {
        testId_userId: {
          testId,
          userId: session.user.id,
        },
      },
    });

    if (!attempt) {
      return NextResponse.json(
        { error: 'No active attempt found. Start the test first.' },
        { status: 400 }
      );
    }

    if (attempt.submittedAt) {
      return NextResponse.json(
        { error: 'Test already submitted' },
        { status: 400 }
      );
    }

    // Get test questions with full question data
    const testQuestions = await prisma.testQuestion.findMany({
      where: { testId },
      include: { question: true },
    });

    // Calculate score per question
    let totalScore = 0;
    let totalPossible = 0;

    const responseData = testQuestions.map((tq) => {
      const q = tq.question;
      const answer = answers[tq.questionId] || {};
      const awarded = calculateMarks(q, answer);
      totalScore += awarded;
      totalPossible += q.marks;

      return {
        attemptId: attempt.id,
        questionId: tq.questionId,
        selectedOption: answer.selectedOption || null,
        selectedOptions: answer.selectedOptions ? answer.selectedOptions.join(',') : null,
        numericalAnswer: answer.numericalAnswer !== undefined && answer.numericalAnswer !== '' 
          ? parseFloat(answer.numericalAnswer) : null,
        marksAwarded: awarded,
      };
    });

    // Round score to 2 decimal places
    totalScore = Math.round(totalScore * 100) / 100;

    await prisma.$transaction(async (tx) => {
      await tx.response.deleteMany({
        where: { attemptId: attempt.id },
      });

      await tx.response.createMany({
        data: responseData,
      });

      await tx.testAttempt.update({
        where: { id: attempt.id },
        data: {
          submittedAt: new Date(),
          score: totalScore,
          totalMarks: totalPossible,
        },
      });
    });

    return NextResponse.json({
      message: 'Test submitted successfully',
      attemptId: attempt.id,
      score: totalScore,
      totalMarks: totalPossible,
    });
  } catch (error) {
    console.error('Submit error:', error);
    return NextResponse.json(
      { error: 'Failed to submit test' },
      { status: 500 }
    );
  }
}

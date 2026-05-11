import { NextResponse } from 'next/server';
import { requireAdmin } from '@/lib/adminCheck';
import prisma from '@/lib/prisma';

// POST - Create a new question (ADMIN only)
export async function POST(request) {
  try {
    const auth = await requireAdmin();
    if (!auth.authorized) {
      return NextResponse.json({ error: auth.error }, { status: auth.status });
    }

    const body = await request.json();
    const {
      subjectId,
      year,
      questionType,
      marks,
      negativeMarks,
      questionText,
      questionImageUrl,
      optionA, optionAImageUrl,
      optionB, optionBImageUrl,
      optionC, optionCImageUrl,
      optionD, optionDImageUrl,
      correctOption,
      correctOptions,
      numericalAnswer,
      numericalRangeLow,
      numericalRangeHigh,
      explanation,
      explanationImageUrl,
    } = body;

    // Validate required fields
    if (!subjectId || !year || !questionType || !questionText) {
      return NextResponse.json(
        { error: 'Subject, year, question type, and question text are required' },
        { status: 400 }
      );
    }

    if (questionType === 'MCQ' && !correctOption) {
      return NextResponse.json({ error: 'Correct option is required for MCQ' }, { status: 400 });
    }

    if (questionType === 'MSQ' && !correctOptions) {
      return NextResponse.json({ error: 'Correct options are required for MSQ' }, { status: 400 });
    }

    if (questionType === 'NAT' && (numericalAnswer === null || numericalAnswer === undefined || numericalAnswer === '')) {
      return NextResponse.json({ error: 'Numerical answer is required for NAT' }, { status: 400 });
    }

    const question = await prisma.question.create({
      data: {
        subjectId: parseInt(subjectId),
        year: parseInt(year),
        questionType,
        marks: parseInt(marks) || 1,
        negativeMarks: parseFloat(negativeMarks) || 0,
        questionText,
        questionImageUrl: questionImageUrl || null,
        optionA: optionA || null,
        optionAImageUrl: optionAImageUrl || null,
        optionB: optionB || null,
        optionBImageUrl: optionBImageUrl || null,
        optionC: optionC || null,
        optionCImageUrl: optionCImageUrl || null,
        optionD: optionD || null,
        optionDImageUrl: optionDImageUrl || null,
        correctOption: correctOption || null,
        correctOptions: correctOptions || null,
        numericalAnswer: numericalAnswer ? parseFloat(numericalAnswer) : null,
        numericalRangeLow: numericalRangeLow ? parseFloat(numericalRangeLow) : null,
        numericalRangeHigh: numericalRangeHigh ? parseFloat(numericalRangeHigh) : null,
        explanation: explanation || null,
        explanationImageUrl: explanationImageUrl || null,
      },
      include: { subject: true },
    });

    return NextResponse.json({ message: 'Question created successfully', question }, { status: 201 });
  } catch (error) {
    console.error('Question creation error:', error);
    return NextResponse.json({ error: 'Failed to create question' }, { status: 500 });
  }
}

// DELETE - Delete a question by ID (ADMIN only)
export async function DELETE(request) {
  try {
    const auth = await requireAdmin();
    if (!auth.authorized) {
      return NextResponse.json({ error: auth.error }, { status: auth.status });
    }

    const { searchParams } = new URL(request.url);
    const id = searchParams.get('id');

    if (!id) {
      return NextResponse.json({ error: 'Question ID is required' }, { status: 400 });
    }

    await prisma.question.delete({ where: { id: parseInt(id) } });

    return NextResponse.json({ message: 'Question deleted successfully' });
  } catch (error) {
    console.error('Question delete error:', error);
    return NextResponse.json({ error: 'Failed to delete question' }, { status: 500 });
  }
}

// PUT - Update a question by ID (ADMIN only)
export async function PUT(request) {
  try {
    const auth = await requireAdmin();
    if (!auth.authorized) {
      return NextResponse.json({ error: auth.error }, { status: auth.status });
    }

    const body = await request.json();
    const {
      id,
      subjectId,
      year,
      questionType,
      marks,
      negativeMarks,
      questionText,
      questionImageUrl,
      optionA, optionAImageUrl,
      optionB, optionBImageUrl,
      optionC, optionCImageUrl,
      optionD, optionDImageUrl,
      correctOption,
      correctOptions,
      numericalAnswer,
      numericalRangeLow,
      numericalRangeHigh,
      explanation,
      explanationImageUrl,
    } = body;

    if (!id) {
      return NextResponse.json({ error: 'Question ID is required for updating' }, { status: 400 });
    }

    if (!subjectId || !year || !questionType || !questionText) {
      return NextResponse.json(
        { error: 'Subject, year, question type, and question text are required' },
        { status: 400 }
      );
    }

    const question = await prisma.question.update({
      where: { id: parseInt(id) },
      data: {
        subjectId: parseInt(subjectId),
        year: parseInt(year),
        questionType,
        marks: parseInt(marks) || 1,
        negativeMarks: parseFloat(negativeMarks) || 0,
        questionText,
        questionImageUrl: questionImageUrl || null,
        optionA: optionA || null,
        optionAImageUrl: optionAImageUrl || null,
        optionB: optionB || null,
        optionBImageUrl: optionBImageUrl || null,
        optionC: optionC || null,
        optionCImageUrl: optionCImageUrl || null,
        optionD: optionD || null,
        optionDImageUrl: optionDImageUrl || null,
        correctOption: correctOption || null,
        correctOptions: correctOptions || null,
        numericalAnswer: numericalAnswer ? parseFloat(numericalAnswer) : null,
        numericalRangeLow: numericalRangeLow ? parseFloat(numericalRangeLow) : null,
        numericalRangeHigh: numericalRangeHigh ? parseFloat(numericalRangeHigh) : null,
        explanation: explanation || null,
        explanationImageUrl: explanationImageUrl || null,
      },
      include: { subject: true },
    });

    return NextResponse.json({ message: 'Question updated successfully', question }, { status: 200 });
  } catch (error) {
    console.error('Question update error:', error);
    return NextResponse.json({ error: 'Failed to update question' }, { status: 500 });
  }
}

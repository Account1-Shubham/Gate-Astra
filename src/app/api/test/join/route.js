import { NextResponse } from 'next/server';
import prisma from '@/lib/prisma';

// POST /api/test/join  { joinCode: "XK7P2Q" }
export async function POST(request) {
  try {
    const { joinCode } = await request.json();

    if (!joinCode || typeof joinCode !== 'string') {
      return NextResponse.json({ error: 'Join code is required' }, { status: 400 });
    }

    const code = joinCode.trim().toUpperCase();

    const test = await prisma.test.findUnique({
      where: { joinCode: code },
      select: {
        id: true,
        title: true,
        duration: true,
        isFullTest: true,
        expiresAt: true,
        joinCode: true,
        creator: { select: { name: true } },
        _count: { select: { questions: true, attempts: true } },
      },
    });

    if (!test) {
      return NextResponse.json({ error: 'Invalid join code. Please check and try again.' }, { status: 404 });
    }

    return NextResponse.json({ test });
  } catch (error) {
    console.error('Join test error:', error);
    return NextResponse.json({ error: 'Failed to look up test' }, { status: 500 });
  }
}

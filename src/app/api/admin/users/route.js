import { NextResponse } from 'next/server';
import { requireAdmin } from '@/lib/adminCheck';
import prisma from '@/lib/prisma';

/** GET /api/admin/users — list all users */
export async function GET() {
  const check = await requireAdmin();
  if (!check.authorized) {
    return NextResponse.json({ error: check.error }, { status: check.status });
  }

  try {
    const users = await prisma.user.findMany({
      select: {
        id: true,
        name: true,
        email: true,
        role: true,
        createdAt: true,
        firebaseUid: true,
        _count: {
          select: {
            attempts: true,
            tests: true,
          },
        },
      },
      orderBy: { createdAt: 'desc' },
    });

    return NextResponse.json({ users });
  } catch (error) {
    console.error('Admin users error:', error);
    return NextResponse.json({ error: 'Failed to fetch users' }, { status: 500 });
  }
}

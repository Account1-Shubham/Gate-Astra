import { NextResponse } from 'next/server';
import { requireAdmin } from '@/lib/adminCheck';
import prisma from '@/lib/prisma';

/** PATCH /api/admin/users/[userId] — update role or other fields */
export async function PATCH(request, { params }) {
  const check = await requireAdmin();
  if (!check.authorized) {
    return NextResponse.json({ error: check.error }, { status: check.status });
  }

  const { userId } = params;
  const body = await request.json();
  const { role } = body;

  if (!role || !['USER', 'ADMIN'].includes(role)) {
    return NextResponse.json({ error: 'Invalid role. Must be USER or ADMIN.' }, { status: 400 });
  }

  try {
    // Prevent admin from demoting themselves
    if (userId === check.session.user.id && role === 'USER') {
      return NextResponse.json(
        { error: 'You cannot remove your own admin privileges.' },
        { status: 400 }
      );
    }

    const updated = await prisma.user.update({
      where: { id: userId },
      data: { role },
      select: { id: true, name: true, email: true, role: true },
    });

    return NextResponse.json({ user: updated });
  } catch (error) {
    if (error.code === 'P2025') {
      return NextResponse.json({ error: 'User not found' }, { status: 404 });
    }
    console.error('Update user error:', error);
    return NextResponse.json({ error: 'Failed to update user' }, { status: 500 });
  }
}

/** GET /api/admin/users/[userId] — get full details of a single user */
export async function GET(request, { params }) {
  const check = await requireAdmin();
  if (!check.authorized) {
    return NextResponse.json({ error: check.error }, { status: check.status });
  }

  const { userId } = params;

  try {
    const user = await prisma.user.findUnique({
      where: { id: userId },
      select: {
        id: true,
        name: true,
        email: true,
        role: true,
        createdAt: true,
        firebaseUid: true,
        attempts: {
          select: {
            id: true,
            startedAt: true,
            submittedAt: true,
            score: true,
            totalMarks: true,
            test: { select: { id: true, title: true } },
          },
          orderBy: { startedAt: 'desc' },
        },
        tests: {
          select: {
            id: true,
            title: true,
            createdAt: true,
            joinCode: true,
            _count: { select: { attempts: true, questions: true } },
          },
          orderBy: { createdAt: 'desc' },
        },
      },
    });

    if (!user) {
      return NextResponse.json({ error: 'User not found' }, { status: 404 });
    }

    return NextResponse.json({ user });
  } catch (error) {
    console.error('Get user detail error:', error);
    return NextResponse.json({ error: 'Failed to fetch user' }, { status: 500 });
  }
}

/** DELETE /api/admin/users/[userId] — delete a user */
export async function DELETE(request, { params }) {
  const check = await requireAdmin();
  if (!check.authorized) {
    return NextResponse.json({ error: check.error }, { status: check.status });
  }

  const { userId } = params;

  if (userId === check.session.user.id) {
    return NextResponse.json({ error: 'You cannot delete your own account.' }, { status: 400 });
  }

  try {
    await prisma.user.delete({ where: { id: userId } });
    return NextResponse.json({ message: 'User deleted successfully' });
  } catch (error) {
    if (error.code === 'P2025') {
      return NextResponse.json({ error: 'User not found' }, { status: 404 });
    }
    console.error('Delete user error:', error);
    return NextResponse.json({ error: 'Failed to delete user' }, { status: 500 });
  }
}

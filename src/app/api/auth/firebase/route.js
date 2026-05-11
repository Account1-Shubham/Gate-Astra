import { NextResponse } from 'next/server';
import { verifyFirebaseToken } from '@/lib/firebaseAdmin';
import prisma from '@/lib/prisma';

/**
 * POST /api/auth/firebase
 * Accepts a Firebase ID token, verifies it, upserts the user in the DB,
 * and returns the user record so the client can continue NextAuth sign-in.
 */
export async function POST(request) {
  try {
    const { idToken } = await request.json();

    if (!idToken) {
      return NextResponse.json({ error: 'Missing idToken' }, { status: 400 });
    }

    // Verify the Firebase token server-side
    let decoded;
    try {
      decoded = await verifyFirebaseToken(idToken);
    } catch {
      return NextResponse.json({ error: 'Invalid or expired Firebase token' }, { status: 401 });
    }

    const { uid, email, name, picture } = decoded;

    if (!email) {
      return NextResponse.json({ error: 'Google account has no email' }, { status: 400 });
    }

    // Upsert user: find by email or create new (no password for OAuth users)
    const user = await prisma.user.upsert({
      where: { email },
      update: {
        // Update name/picture if coming from Google and they changed it
        name: name || undefined,
        firebaseUid: uid,
      },
      create: {
        email,
        name: name || email.split('@')[0],
        firebaseUid: uid,
        // password is null for OAuth-only users
      },
    });

    return NextResponse.json({
      id: user.id,
      name: user.name,
      email: user.email,
      role: user.role,
    });
  } catch (error) {
    console.error('Firebase auth error:', error);
    return NextResponse.json({ error: 'Authentication failed' }, { status: 500 });
  }
}

// Firebase Admin SDK for server-side token verification
// Only used when FIREBASE_SERVICE_ACCOUNT_KEY is set in env.
// If it's missing, Google sign-in gracefully fails without crashing the app.

let adminAuth = null;

async function getAdminAuth() {
  if (adminAuth) return adminAuth;

  const key = process.env.FIREBASE_SERVICE_ACCOUNT_KEY;
  if (!key) {
    throw new Error(
      'FIREBASE_SERVICE_ACCOUNT_KEY is not set. Google sign-in is unavailable.'
    );
  }

  // Dynamic import to avoid bundling issues with Next.js
  const admin = await import('firebase-admin');

  if (admin.default.apps.length === 0) {
    admin.default.initializeApp({
      credential: admin.default.credential.cert(JSON.parse(key)),
      projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID || 'gate-astra',
    });
  }

  adminAuth = admin.default.auth();
  return adminAuth;
}

/**
 * Verifies a Firebase ID token and returns the decoded token payload.
 * Throws if FIREBASE_SERVICE_ACCOUNT_KEY is not configured.
 * @param {string} idToken
 */
export async function verifyFirebaseToken(idToken) {
  const auth = await getAdminAuth();
  return auth.verifyIdToken(idToken);
}

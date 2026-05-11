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
    // Parse the service account JSON. When the key is stored in a .env file,
    // the private_key field may contain literal "\n" instead of real newlines.
    // We fix that after parsing so firebase-admin can read it correctly.
    let serviceAccount;
    try {
      serviceAccount = JSON.parse(key);
    } catch (e) {
      throw new Error('FIREBASE_SERVICE_ACCOUNT_KEY is not valid JSON. Check your .env file.');
    }
    if (serviceAccount.private_key) {
      serviceAccount.private_key = serviceAccount.private_key.replace(/\\n/g, '\n');
    }
    admin.default.initializeApp({
      credential: admin.default.credential.cert(serviceAccount),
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

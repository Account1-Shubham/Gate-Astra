// Firebase client-side SDK initialization
// All config values are read from NEXT_PUBLIC_ env vars for security.
// Initialization is guarded so it never crashes during SSR/prerender.
import { initializeApp, getApps } from 'firebase/app';
import {
  getAuth,
  GoogleAuthProvider,
  signInWithPopup,
} from 'firebase/auth';

const firebaseConfig = {
  apiKey: process.env.NEXT_PUBLIC_FIREBASE_API_KEY,
  authDomain: process.env.NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN,
  projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID,
  storageBucket: process.env.NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET,
  messagingSenderId: process.env.NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID,
  appId: process.env.NEXT_PUBLIC_FIREBASE_APP_ID,
};

// Only initialize Firebase when the API key is available (i.e. in browser / on Vercel with env vars set).
// During `next build` locally these vars are empty — initialization would throw auth/invalid-api-key.
function getFirebaseApp() {
  if (!firebaseConfig.apiKey) return null;
  // Prevent duplicate initialization in Next.js hot-reload / serverless
  return getApps().length === 0 ? initializeApp(firebaseConfig) : getApps()[0];
}

const app = getFirebaseApp();
export const auth = app ? getAuth(app) : null;
export const googleProvider = app ? new GoogleAuthProvider() : null;

if (googleProvider) {
  // Request profile + email scopes explicitly
  googleProvider.addScope('profile');
  googleProvider.addScope('email');
}

/**
 * Opens a Google sign-in popup window and returns the Firebase ID token
 * on success. Using popup instead of redirect avoids COOP/CORS issues
 * that break signInWithRedirect on many browsers in production.
 *
 * @returns {Promise<{ idToken: string, user: import('firebase/auth').User }>}
 */
export async function signInWithGoogle() {
  if (!auth || !googleProvider) {
    throw new Error('Firebase is not configured. Please set the NEXT_PUBLIC_FIREBASE_* environment variables.');
  }
  const result = await signInWithPopup(auth, googleProvider);
  const idToken = await result.user.getIdToken();
  return { idToken, user: result.user };
}

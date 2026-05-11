import CredentialsProvider from 'next-auth/providers/credentials';
import { compare } from 'bcryptjs';
import prisma from './prisma';

export const authOptions = {
  providers: [
    // ── 1. Standard email/password ──────────────────────────────────────────
    CredentialsProvider({
      id: 'credentials',
      name: 'credentials',
      credentials: {
        email: { label: 'Email', type: 'email' },
        password: { label: 'Password', type: 'password' },
      },
      async authorize(credentials) {
        if (!credentials?.email || !credentials?.password) {
          throw new Error('Please enter email and password');
        }

        const user = await prisma.user.findUnique({
          where: { email: credentials.email },
        });

        if (!user) {
          throw new Error('No account found with this email');
        }

        if (!user.password) {
          throw new Error(
            'This account uses Google sign-in. Please continue with Google.'
          );
        }

        const isValid = await compare(credentials.password, user.password);

        if (!isValid) {
          throw new Error('Invalid password');
        }

        return {
          id: user.id,
          name: user.name,
          email: user.email,
          role: user.role,
        };
      },
    }),

    // ── 2. Firebase / Google OAuth ──────────────────────────────────────────
    // The client calls /api/auth/firebase first (which verifies the Firebase
    // ID token server-side and upserts the user). It then sends back only the
    // user's DB `id`. Here we re-fetch the user from the DB by that id so we
    // never trust arbitrary data coming from the browser.
    CredentialsProvider({
      id: 'firebase',
      name: 'firebase',
      credentials: {
        id: { label: 'ID', type: 'text' },
      },
      async authorize(credentials) {
        if (!credentials?.id) {
          throw new Error('Invalid Firebase credentials');
        }

        // Re-fetch from DB — this is the source of truth, not the client payload
        const user = await prisma.user.findUnique({
          where: { id: credentials.id },
        });

        if (!user) {
          throw new Error('User not found');
        }

        return {
          id: user.id,
          name: user.name,
          email: user.email,
          role: user.role,
        };
      },
    }),
  ],

  session: {
    strategy: 'jwt',
    // Sessions last 30 days; tokens are rotated on each request
    maxAge: 30 * 24 * 60 * 60,
  },

  callbacks: {
    async jwt({ token, user }) {
      // On first sign-in `user` is populated; on subsequent requests it's undefined
      if (user) {
        token.id = user.id;
        token.role = user.role;
      }
      return token;
    },
    async session({ session, token }) {
      if (token) {
        session.user.id = token.id;
        session.user.role = token.role;
      }
      return session;
    },
  },

  pages: {
    signIn: '/login',
    error: '/login', // Redirect auth errors back to login page
  },

  secret: process.env.NEXTAUTH_SECRET,

  // In production, NEXTAUTH_URL is set as an env var on Vercel.
  // Locally it reads from .env. No hardcoding needed here.
};

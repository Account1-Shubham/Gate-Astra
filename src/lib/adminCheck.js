import { getServerSession } from 'next-auth';
import { authOptions } from './auth';
import prisma from './prisma';

/**
 * Verifies the current user is authenticated AND has ADMIN role.
 * Returns { authorized: true, session } or { authorized: false, response }.
 */
export async function requireAdmin() {
  const session = await getServerSession(authOptions);

  if (!session || !session.user) {
    return {
      authorized: false,
      status: 401,
      error: 'Unauthorized — please log in',
    };
  }

  // Fetch role from database (session.user.role is also set via JWT callback,
  // but double-checking the DB is the safest approach for admin operations)
  const user = await prisma.user.findUnique({
    where: { id: session.user.id },
    select: { role: true },
  });

  if (!user || user.role !== 'ADMIN') {
    return {
      authorized: false,
      status: 403,
      error: 'Forbidden — admin access required',
    };
  }

  return { authorized: true, session };
}

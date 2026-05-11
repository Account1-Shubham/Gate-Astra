'use client';

import { useState, useEffect } from 'react';
import Link from 'next/link';
import { useSession, signOut } from 'next-auth/react';
import { usePathname } from 'next/navigation';

export default function Navbar() {
  const { data: session, status } = useSession();
  const pathname = usePathname();
  const [menuOpen, setMenuOpen] = useState(false);

  // Hide navbar completely during active exam sessions
  // Pattern: /test/<uuid>  — but NOT /test/create or /test/<id>/results etc.
  const isExamPage = /^\/test\/[^/]+$/.test(pathname) && pathname !== '/test/create';
  if (isExamPage) return null;

  // Close menu on route change
  useEffect(() => {
    setMenuOpen(false);
  }, [pathname]);

  // Prevent body scroll when menu is open
  useEffect(() => {
    if (menuOpen) {
      document.body.style.overflow = 'hidden';
    } else {
      document.body.style.overflow = '';
    }
    return () => { document.body.style.overflow = ''; };
  }, [menuOpen]);

  const isAdmin = session?.user?.role === 'ADMIN';

  return (
    <nav className="navbar">
      <div className="navbar-inner">
        <Link href="/" className="navbar-brand">
          <svg viewBox="0 0 28 28" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M14 2L2 8l12 6 12-6-12-6z" fill="url(#g1)" />
            <path d="M2 20l12 6 12-6" stroke="url(#g2)" strokeWidth="2" fill="none" />
            <path d="M2 14l12 6 12-6" stroke="url(#g3)" strokeWidth="2" fill="none" />
            <defs>
              <linearGradient id="g1" x1="2" y1="2" x2="26" y2="14">
                <stop stopColor="#6366f1" />
                <stop offset="1" stopColor="#a78bfa" />
              </linearGradient>
              <linearGradient id="g2" x1="2" y1="20" x2="26" y2="26">
                <stop stopColor="#6366f1" />
                <stop offset="1" stopColor="#a78bfa" />
              </linearGradient>
              <linearGradient id="g3" x1="2" y1="14" x2="26" y2="20">
                <stop stopColor="#818cf8" />
                <stop offset="1" stopColor="#c4b5fd" />
              </linearGradient>
            </defs>
          </svg>
          Gate Astra
        </Link>

        {/* Hamburger button — visible only on mobile via CSS */}
        <button
          className="navbar-hamburger"
          onClick={() => setMenuOpen(!menuOpen)}
          aria-label="Toggle navigation menu"
          aria-expanded={menuOpen}
        >
          <span className={`hamburger-line ${menuOpen ? 'open' : ''}`} />
          <span className={`hamburger-line ${menuOpen ? 'open' : ''}`} />
          <span className={`hamburger-line ${menuOpen ? 'open' : ''}`} />
        </button>

        {/* Backdrop overlay — mobile only */}
        {menuOpen && (
          <div
            className="navbar-backdrop"
            onClick={() => setMenuOpen(false)}
          />
        )}

        {/* Nav links — drawer on mobile, inline on desktop */}
        <div className={`navbar-links ${menuOpen ? 'open' : ''}`}>
          <Link href="/" className={`nav-link ${pathname === '/' ? 'active' : ''}`}>
            Home
          </Link>
          <Link href="/questions" className={`nav-link ${pathname === '/questions' ? 'active' : ''}`}>
            Questions
          </Link>
          {status === 'authenticated' ? (
            <>
              <Link href="/test/create" className={`nav-link ${pathname === '/test/create' ? 'active' : ''}`}>
                Create Test
              </Link>
              {isAdmin && (
                <Link href="/admin" className={`nav-link ${pathname.startsWith('/admin') ? 'active' : ''}`}>
                  ⚙️ Admin
                </Link>
              )}
              <Link href="/profile" className={`nav-link ${pathname === '/profile' ? 'active' : ''}`}>
                Profile
              </Link>
              <button
                onClick={() => signOut({ callbackUrl: '/' })}
                className="btn btn-secondary btn-sm"
              >
                Logout
              </button>
            </>
          ) : (
            <>
              <Link href="/login" className="nav-link">
                Login
              </Link>
            </>
          )}
        </div>
      </div>
    </nav>
  );
}

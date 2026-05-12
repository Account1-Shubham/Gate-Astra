'use client';

import { useState, useEffect, useCallback } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter } from 'next/navigation';
import Link from 'next/link';

/* ─── Leaderboard modal ─────────────────────────────────────── */
function LeaderboardModal({ test, onClose }) {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    (async () => {
      try {
        const res = await fetch(`/api/test/${test.id}/leaderboard`);
        const json = await res.json();
        if (res.ok) setData(json);
      } finally { setLoading(false); }
    })();
  }, [test.id]);

  const rank1Icon = ['🥇', '🥈', '🥉'];

  return (
    <div style={{ position: 'fixed', inset: 0, zIndex: 9999, background: 'rgba(0,0,0,0.75)', backdropFilter: 'blur(6px)', display: 'flex', alignItems: 'center', justifyContent: 'center', padding: '20px' }}>
      <div style={{ background: 'var(--bg-card)', border: '1px solid var(--border-color)', borderRadius: '20px', padding: '32px', maxWidth: '600px', width: '100%', maxHeight: '80vh', display: 'flex', flexDirection: 'column', boxShadow: '0 32px 80px rgba(0,0,0,0.6)' }}>
        {/* Header */}
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', marginBottom: '20px', flexShrink: 0 }}>
          <div>
            <h2 style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.4rem', fontWeight: 800, marginBottom: '4px' }}>
              🏆 Leaderboard
            </h2>
            <p style={{ color: 'var(--text-secondary)', fontSize: '0.85rem' }}>{test.title}</p>
            {data?.expiresAt && (
              <div style={{ marginTop: '4px', fontSize: '0.78rem', fontWeight: 600, color: data.isExpired ? 'var(--error)' : 'var(--warning)' }}>
                {data.isExpired ? '✅ Final — Leaderboard Closed' : `⏰ Closes: ${new Date(data.expiresAt).toLocaleString('en-IN', { dateStyle: 'medium', timeStyle: 'short' })}`}
              </div>
            )}
          </div>
          <button onClick={onClose} style={{ background: 'none', border: 'none', cursor: 'pointer', color: 'var(--text-muted)', fontSize: '1.4rem', lineHeight: 1 }}>✕</button>
        </div>

        {/* Body */}
        <div style={{ overflowY: 'auto', flex: 1 }}>
          {loading ? (
            <div className="loading-spinner"><div className="spinner" /></div>
          ) : !data || data.leaderboard.length === 0 ? (
            <div className="card empty-state">
              <div className="empty-state-icon">📭</div>
              <h3>No submissions yet</h3>
              <p>No one has completed this test yet.</p>
            </div>
          ) : (
            <>
              {/* Quick stats */}
              <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr 1fr', gap: '12px', marginBottom: '20px' }}>
                {[
                  { label: 'Participants', value: data.totalParticipants },
                  { label: 'Top Score', value: data.leaderboard[0] ? `${data.leaderboard[0].score}/${data.leaderboard[0].totalMarks}` : '—' },
                  { label: 'Avg Score', value: data.leaderboard.length ? `${Math.round(data.leaderboard.reduce((s, e) => s + e.percentage, 0) / data.leaderboard.length)}%` : '—' },
                ].map(s => (
                  <div key={s.label} style={{ padding: '14px', borderRadius: '12px', background: 'rgba(99,102,241,0.08)', border: '1px solid rgba(99,102,241,0.2)', textAlign: 'center' }}>
                    <div style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.4rem', fontWeight: 800, background: 'var(--accent-gradient)', WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent', backgroundClip: 'text' }}>{s.value}</div>
                    <div style={{ fontSize: '0.72rem', color: 'var(--text-muted)', fontWeight: 600, marginTop: '2px' }}>{s.label}</div>
                  </div>
                ))}
              </div>

              {/* Leaderboard rows */}
              <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                {data.leaderboard.map((entry) => (
                  <div
                    key={entry.userId}
                    style={{
                      display: 'flex', alignItems: 'center', gap: '12px', padding: '12px 16px',
                      borderRadius: '12px',
                      background: entry.isCurrentUser ? 'rgba(99,102,241,0.12)' : 'rgba(17,24,39,0.6)',
                      border: `1px solid ${entry.isCurrentUser ? 'rgba(99,102,241,0.4)' : 'rgba(99,102,241,0.1)'}`,
                    }}
                  >
                    {/* Rank */}
                    <div style={{ width: '32px', textAlign: 'center', fontFamily: 'Outfit,sans-serif', fontSize: entry.rank <= 3 ? '1.4rem' : '1.1rem', fontWeight: 800, flexShrink: 0, color: entry.rank <= 3 ? undefined : 'var(--text-muted)' }}>
                      {entry.rank <= 3 ? rank1Icon[entry.rank - 1] : `#${entry.rank}`}
                    </div>

                    {/* Avatar */}
                    <div style={{ width: '36px', height: '36px', borderRadius: '50%', background: 'var(--accent-gradient)', display: 'flex', alignItems: 'center', justifyContent: 'center', fontFamily: 'Outfit,sans-serif', fontWeight: 800, fontSize: '0.9rem', color: '#fff', flexShrink: 0 }}>
                      {entry.userName?.charAt(0).toUpperCase() || '?'}
                    </div>

                    {/* Name */}
                    <div style={{ flex: 1, minWidth: 0 }}>
                      <div style={{ fontWeight: 600, fontSize: '0.9rem', display: 'flex', alignItems: 'center', gap: '6px' }}>
                        {entry.userName}
                        {entry.isCurrentUser && <span style={{ fontSize: '0.68rem', padding: '2px 6px', borderRadius: '50px', background: 'rgba(99,102,241,0.2)', color: '#a5b4fc', fontWeight: 700 }}>You</span>}
                      </div>
                      <div style={{ fontSize: '0.75rem', color: 'var(--text-muted)' }}>
                        {entry.submittedAt ? new Date(entry.submittedAt).toLocaleString('en-IN', { dateStyle: 'short', timeStyle: 'short' }) : '—'}
                      </div>
                    </div>

                    {/* Score */}
                    <div style={{ textAlign: 'right', flexShrink: 0 }}>
                      <div style={{ fontFamily: 'Outfit,sans-serif', fontWeight: 800, fontSize: '1rem', color: entry.rank === 1 ? '#fbbf24' : 'var(--text-primary)' }}>
                        {entry.score}/{entry.totalMarks}
                      </div>
                      <div style={{ fontSize: '0.72rem', fontWeight: 600, color: entry.percentage >= 75 ? 'var(--success)' : entry.percentage >= 50 ? 'var(--warning)' : 'var(--error)' }}>
                        {entry.percentage}%
                      </div>
                    </div>
                  </div>
                ))}
              </div>
            </>
          )}
        </div>
      </div>
    </div>
  );
}

/* ─── Main profile page ─────────────────────────────────────── */
export default function ProfilePage() {
  const { data: session, status } = useSession();
  const router = useRouter();
  const [profile, setProfile] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [leaderboardTest, setLeaderboardTest] = useState(null); // test to show leaderboard for
  const [copiedCodes, setCopiedCodes] = useState({}); // testId -> bool

  const fetchProfile = useCallback(async () => {
    try {
      const res = await fetch('/api/profile');
      const data = await res.json();
      if (res.ok) setProfile(data.user);
      else setError(data.error || 'Failed to load profile');
    } catch { setError('Failed to fetch profile'); }
    finally { setLoading(false); }
  }, []);

  useEffect(() => {
    if (status === 'unauthenticated') { router.push('/login'); return; }
    if (status === 'authenticated') fetchProfile();
  }, [status, router, fetchProfile]);

  const copyCode = (testId, code) => {
    navigator.clipboard.writeText(code);
    setCopiedCodes(p => ({ ...p, [testId]: true }));
    setTimeout(() => setCopiedCodes(p => ({ ...p, [testId]: false })), 2000);
  };

  if (loading || status === 'loading') {
    return <div className="container page-wrapper"><div className="loading-spinner"><div className="spinner" /></div></div>;
  }

  if (error || !profile) {
    return (
      <div className="container page-wrapper">
        <div className="card empty-state">
          <div className="empty-state-icon">⚠️</div>
          <h3>{error || 'Could not load profile'}</h3>
          <p style={{ color: 'var(--text-secondary)', marginTop: '8px' }}>Try logging out and logging back in.</p>
          <Link href="/" className="btn btn-primary" style={{ marginTop: '16px' }}>Go Home</Link>
        </div>
      </div>
    );
  }

  const initials = profile.name ? profile.name.split(' ').map(n => n[0]).join('').toUpperCase() : '?';

  return (
    <div className="container page-wrapper">

      {/* Avatar + info */}
      <div className="profile-header">
        <div className="profile-avatar">{initials}</div>
        <div className="profile-info">
          <h2>{profile.name}</h2>
          <p>{profile.email}</p>
          <p style={{ fontSize: '0.8rem', color: 'var(--text-muted)' }}>
            Joined {new Date(profile.createdAt).toLocaleDateString('en-IN', { year: 'numeric', month: 'long', day: 'numeric' })}
          </p>
        </div>
      </div>

      <div className="grid-2">

        {/* ── Test Attempts ── */}
        <div>
          <div className="page-header">
            <h2 className="page-title" style={{ fontSize: '1.5rem' }}>Test History</h2>
            <p className="page-description">Tests you have taken</p>
          </div>
          {profile.attempts.length === 0 ? (
            <div className="card empty-state">
              <div className="empty-state-icon">📝</div>
              <h3>No tests taken yet</h3>
              <p>Take a test to see your history here</p>
            </div>
          ) : (
            <div className="card" style={{ overflow: 'auto' }}>
              <table className="data-table">
                <thead>
                  <tr>
                    <th>Test</th>
                    <th>Score</th>
                    <th>Status</th>
                    <th>Date</th>
                  </tr>
                </thead>
                <tbody>
                  {profile.attempts.map((attempt) => (
                    <tr key={attempt.id}>
                      <td>
                        <Link href={`/test/${attempt.test.id}/results`} style={{ color: 'var(--accent-secondary)', textDecoration: 'none' }}>
                          {attempt.test.title}
                        </Link>
                      </td>
                      <td>
                        {attempt.submittedAt ? (
                          <span className="badge badge-info">{attempt.score}/{attempt.totalMarks}</span>
                        ) : '—'}
                      </td>
                      <td>
                        {attempt.submittedAt ? (
                          <span className="badge badge-success">Completed</span>
                        ) : (
                          <span className="badge badge-warning">In Progress</span>
                        )}
                      </td>
                      <td style={{ color: 'var(--text-muted)', fontSize: '0.85rem' }}>
                        {new Date(attempt.startedAt).toLocaleDateString()}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>

        {/* ── Created Tests ── */}
        <div>
          <div className="page-header">
            <h2 className="page-title" style={{ fontSize: '1.5rem' }}>Created Tests</h2>
            <p className="page-description">Tests you have created</p>
          </div>
          {profile.tests.length === 0 ? (
            <div className="card empty-state">
              <div className="empty-state-icon">🎲</div>
              <h3>No tests created</h3>
              <p><Link href="/test/create" style={{ color: 'var(--accent-secondary)' }}>Create your first test</Link></p>
            </div>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
              {profile.tests.map((test) => {
                const isExpired = test.expiresAt && new Date() > new Date(test.expiresAt);
                return (
                  <div key={test.id} className="card" style={{ padding: '18px' }}>
                    {/* Title row */}
                    <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', marginBottom: '10px', flexWrap: 'wrap', gap: '8px' }}>
                      <Link href={`/test/${test.id}`} style={{ color: 'var(--accent-secondary)', textDecoration: 'none', fontFamily: 'Outfit,sans-serif', fontWeight: 700, fontSize: '0.95rem', flex: 1 }}>
                        {test.title}
                      </Link>
                      <div style={{ display: 'flex', gap: '6px', flexShrink: 0 }}>
                        <span className="badge badge-info">{test._count.questions} Qs</span>
                        <span className="badge badge-info">{test._count.attempts} attempts</span>
                      </div>
                    </div>

                    {/* Meta row */}
                    <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap', fontSize: '0.78rem', color: 'var(--text-muted)', marginBottom: '12px' }}>
                      <span>{new Date(test.createdAt).toLocaleDateString('en-IN')}</span>
                      {test.expiresAt && (
                        <span style={{ color: isExpired ? 'var(--error)' : 'var(--warning)', fontWeight: 600 }}>
                          {isExpired ? '✅ Expired' : `⏰ Expires ${new Date(test.expiresAt).toLocaleString('en-IN', { dateStyle: 'short', timeStyle: 'short' })}`}
                        </span>
                      )}
                    </div>

                    {/* Join Code + actions */}
                    <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
                      {/* Join code pill */}
                      {test.joinCode && (
                        <div style={{ display: 'flex', alignItems: 'center', gap: '6px', padding: '5px 10px', borderRadius: '8px', background: 'rgba(99,102,241,0.1)', border: '1px solid rgba(99,102,241,0.25)' }}>
                          <span style={{ fontSize: '0.68rem', fontWeight: 700, color: 'var(--accent-secondary)', textTransform: 'uppercase', letterSpacing: '0.06em' }}>Code</span>
                          <span style={{ fontFamily: 'monospace', fontWeight: 800, fontSize: '0.95rem', color: '#a5b4fc', letterSpacing: '0.1em' }}>{test.joinCode}</span>
                          <button
                            onClick={() => copyCode(test.id, test.joinCode)}
                            style={{ background: 'none', border: 'none', cursor: 'pointer', color: copiedCodes[test.id] ? 'var(--success)' : 'var(--text-muted)', fontSize: '0.75rem', padding: '0' }}
                            title="Copy code"
                          >
                            {copiedCodes[test.id] ? '✓' : '📋'}
                          </button>
                        </div>
                      )}

                      {/* Leaderboard button */}
                      <button
                        onClick={() => setLeaderboardTest(test)}
                        style={{ padding: '5px 12px', borderRadius: '8px', border: '1px solid rgba(99,102,241,0.25)', background: 'rgba(99,102,241,0.08)', color: 'var(--accent-secondary)', fontSize: '0.78rem', fontWeight: 600, cursor: 'pointer', display: 'flex', alignItems: 'center', gap: '5px' }}
                      >
                        🏆 Leaderboard
                        {isExpired && <span style={{ fontSize: '0.65rem', background: 'var(--success-bg)', color: 'var(--success)', borderRadius: '4px', padding: '1px 5px', fontWeight: 700 }}>Final</span>}
                      </button>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>

      </div>

      {/* Leaderboard modal */}
      {leaderboardTest && <LeaderboardModal test={leaderboardTest} onClose={() => setLeaderboardTest(null)} />}
    </div>
  );
}

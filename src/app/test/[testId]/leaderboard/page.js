'use client';

import { useState, useEffect } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter, useParams } from 'next/navigation';
import Link from 'next/link';

const medalColor = (rank) => {
  if (rank === 1) return '#FFD700';
  if (rank === 2) return '#C0C0C0';
  if (rank === 3) return '#CD7F32';
  return null;
};

const fmtTime = (secs) => {
  if (secs === null) return '—';
  const h = Math.floor(secs / 3600), m = Math.floor((secs % 3600) / 60), s = secs % 60;
  if (h > 0) return `${h}h ${m}m ${s}s`;
  if (m > 0) return `${m}m ${s}s`;
  return `${s}s`;
};

export default function LeaderboardPage() {
  const { testId } = useParams();
  const { status } = useSession();
  const router = useRouter();

  const [data, setData]     = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError]   = useState('');

  useEffect(() => {
    if (status === 'unauthenticated') { router.push('/login'); return; }
    if (status === 'authenticated') fetchRankings();
  }, [status]);

  const fetchRankings = async () => {
    try {
      const res = await fetch(`/api/test/${testId}/rankings`);
      const d   = await res.json();
      if (!res.ok) { setError(d.error || 'Failed to load rankings'); } else { setData(d); }
    } catch { setError('Failed to load rankings'); }
    finally { setLoading(false); }
  };

  if (loading || status === 'loading') return <div className="loading-spinner"><div className="spinner"/></div>;
  if (error) return (
    <div className="container page-wrapper">
      <div className="card empty-state"><div className="empty-state-icon">❌</div><h3>{error}</h3><Link href="/" className="btn btn-primary" style={{ marginTop:'16px' }}>Go Home</Link></div>
    </div>
  );

  const myEntry = data?.rankings?.find(r => r.isCurrentUser);

  return (
    <div className="container page-wrapper">
      {/* Header */}
      <div className="page-header">
        <div style={{ display:'flex', alignItems:'center', gap:'16px', marginBottom:'8px' }}>
          <Link href={`/test/${testId}/results`} className="btn btn-secondary btn-sm" style={{ fontSize:'0.8rem' }}>← Back to Results</Link>
        </div>
        <h1 className="page-title">🏆 Leaderboard</h1>
        <p className="page-description">{data?.totalParticipants || 0} student{data?.totalParticipants !== 1 ? 's' : ''} completed this test</p>
      </div>

      {/* My rank card */}
      {myEntry && (
        <div className="card" style={{
          marginBottom:'28px', padding:'20px 28px',
          background:'linear-gradient(135deg, rgba(99,102,241,0.12), rgba(168,85,247,0.12))',
          border:'1px solid var(--accent-primary)',
          display:'flex', alignItems:'center', justifyContent:'space-between', flexWrap:'wrap', gap:'16px',
        }}>
          <div>
            <div style={{ fontSize:'0.8rem', color:'var(--accent-secondary)', fontWeight:700, textTransform:'uppercase', letterSpacing:'0.05em', marginBottom:'4px' }}>Your Rank</div>
            <div style={{ fontFamily:'Outfit,sans-serif', fontSize:'2.5rem', fontWeight:900, background:'var(--accent-gradient)', WebkitBackgroundClip:'text', WebkitTextFillColor:'transparent', backgroundClip:'text' }}>
              #{myEntry.rank}
            </div>
          </div>
          <div style={{ display:'flex', gap:'24px', flexWrap:'wrap' }}>
            <div style={{ textAlign:'center' }}>
              <div style={{ fontFamily:'Outfit,sans-serif', fontSize:'1.5rem', fontWeight:800 }}>{myEntry.score}/{myEntry.totalMarks}</div>
              <div style={{ fontSize:'0.75rem', color:'var(--text-secondary)' }}>Score</div>
            </div>
            <div style={{ textAlign:'center' }}>
              <div style={{ fontFamily:'Outfit,sans-serif', fontSize:'1.5rem', fontWeight:800 }}>{myEntry.percentage}%</div>
              <div style={{ fontSize:'0.75rem', color:'var(--text-secondary)' }}>Percentile</div>
            </div>
            <div style={{ textAlign:'center' }}>
              <div style={{ fontFamily:'Outfit,sans-serif', fontSize:'1.5rem', fontWeight:800 }}>{fmtTime(myEntry.timeTakenSeconds)}</div>
              <div style={{ fontSize:'0.75rem', color:'var(--text-secondary)' }}>Time Taken</div>
            </div>
          </div>
        </div>
      )}

      {/* Rankings Table */}
      {data?.rankings?.length === 0 ? (
        <div className="card empty-state">
          <div className="empty-state-icon">📊</div>
          <h3>No submissions yet</h3>
          <p>Be the first to submit this test!</p>
        </div>
      ) : (
        <div className="card" style={{ padding:0, overflow:'hidden' }}>
          <table className="data-table" style={{ width:'100%' }}>
            <thead>
              <tr>
                <th style={{ padding:'14px 20px' }}>Rank</th>
                <th style={{ padding:'14px 20px' }}>Student</th>
                <th style={{ padding:'14px 20px', textAlign:'center' }}>Score</th>
                <th style={{ padding:'14px 20px', textAlign:'center' }}>Percentage</th>
                <th style={{ padding:'14px 20px', textAlign:'center' }}>Time Taken</th>
              </tr>
            </thead>
            <tbody>
              {data.rankings.map((r) => {
                const medal = medalColor(r.rank);
                const isMe  = r.isCurrentUser;
                return (
                  <tr key={r.userId} style={{ background: isMe ? 'rgba(99,102,241,0.06)' : 'transparent', transition:'background 0.15s' }}>
                    <td style={{ padding:'14px 20px' }}>
                      <div style={{ display:'flex', alignItems:'center', gap:'8px' }}>
                        {medal ? (
                          <span style={{ fontSize:'1.4rem' }}>{r.rank===1?'🥇':r.rank===2?'🥈':'🥉'}</span>
                        ) : (
                          <span style={{ fontFamily:'Outfit,sans-serif', fontWeight:700, fontSize:'1rem', color:'var(--text-secondary)', minWidth:'24px' }}>#{r.rank}</span>
                        )}
                      </div>
                    </td>
                    <td style={{ padding:'14px 20px' }}>
                      <div style={{ display:'flex', alignItems:'center', gap:'10px' }}>
                        <div style={{ width:'32px', height:'32px', borderRadius:'50%', background:'var(--accent-gradient)', display:'flex', alignItems:'center', justifyContent:'center', color:'#fff', fontWeight:800, fontSize:'0.85rem', flexShrink:0 }}>
                          {r.name.charAt(0).toUpperCase()}
                        </div>
                        <div>
                          <span style={{ fontWeight:600 }}>{r.name}</span>
                          {isMe && <span className="badge badge-info" style={{ marginLeft:'8px', fontSize:'0.65rem' }}>You</span>}
                        </div>
                      </div>
                    </td>
                    <td style={{ padding:'14px 20px', textAlign:'center', fontFamily:'Outfit,sans-serif', fontWeight:700 }}>
                      {r.score}<span style={{ color:'var(--text-muted)', fontSize:'0.85rem' }}>/{r.totalMarks}</span>
                    </td>
                    <td style={{ padding:'14px 20px', textAlign:'center' }}>
                      <span style={{
                        padding:'4px 10px', borderRadius:'20px', fontWeight:700, fontSize:'0.85rem',
                        background: r.percentage >= 70 ? 'var(--success-bg)' : r.percentage >= 40 ? 'rgba(245,158,11,0.1)' : 'var(--error-bg)',
                        color:       r.percentage >= 70 ? 'var(--success)'    : r.percentage >= 40 ? 'var(--warning)'       : 'var(--error)',
                      }}>
                        {r.percentage}%
                      </span>
                    </td>
                    <td style={{ padding:'14px 20px', textAlign:'center', color:'var(--text-secondary)', fontSize:'0.9rem' }}>
                      {fmtTime(r.timeTakenSeconds)}
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
      )}
    </div>
  );
}

'use client';

import { useState, useEffect, useRef } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter } from 'next/navigation';

/* ─── tiny particle canvas ──────────────────────────────────── */
function ParticleCanvas() {
  const ref = useRef(null);
  useEffect(() => {
    const canvas = ref.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    let w = (canvas.width = canvas.offsetWidth);
    let h = (canvas.height = canvas.offsetHeight);
    const onResize = () => { w = canvas.width = canvas.offsetWidth; h = canvas.height = canvas.offsetHeight; };
    window.addEventListener('resize', onResize);
    const N = 60;
    const pts = Array.from({ length: N }, () => ({
      x: Math.random() * w, y: Math.random() * h,
      vx: (Math.random() - 0.5) * 0.4, vy: (Math.random() - 0.5) * 0.4,
      r: Math.random() * 2 + 1, a: Math.random(),
    }));
    let frame;
    const draw = () => {
      ctx.clearRect(0, 0, w, h);
      pts.forEach(p => {
        p.x += p.vx; p.y += p.vy;
        if (p.x < 0 || p.x > w) p.vx *= -1;
        if (p.y < 0 || p.y > h) p.vy *= -1;
        ctx.beginPath(); ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
        ctx.fillStyle = `rgba(99,102,241,${p.a * 0.5})`; ctx.fill();
      });
      for (let i = 0; i < N; i++) for (let j = i + 1; j < N; j++) {
        const dx = pts[i].x - pts[j].x, dy = pts[i].y - pts[j].y;
        const d = Math.sqrt(dx * dx + dy * dy);
        if (d < 100) {
          ctx.beginPath(); ctx.moveTo(pts[i].x, pts[i].y); ctx.lineTo(pts[j].x, pts[j].y);
          ctx.strokeStyle = `rgba(99,102,241,${(1 - d / 100) * 0.15})`; ctx.lineWidth = 0.6; ctx.stroke();
        }
      }
      frame = requestAnimationFrame(draw);
    };
    draw();
    return () => { cancelAnimationFrame(frame); window.removeEventListener('resize', onResize); };
  }, []);
  return <canvas ref={ref} style={{ position: 'absolute', inset: 0, width: '100%', height: '100%', pointerEvents: 'none', zIndex: 0 }} />;
}

/* ─── generating overlay ────────────────────────────────────── */
const GEN_STEPS = [
  { icon: '🔍', text: 'Scanning question pool…' },
  { icon: '📐', text: 'Structuring sections…' },
  { icon: '⚖️', text: 'Balancing MCQ / MSQ / NAT…' },
  { icon: '🔀', text: 'Optimising question order…' },
  { icon: '🖼️', text: 'Pre-loading images…' },
  { icon: '✅', text: 'Finalising your test…' },
];

function GeneratingOverlay({ title }) {
  const [step, setStep] = useState(0);
  const [progress, setProgress] = useState(0);
  useEffect(() => {
    const interval = setInterval(() => {
      setStep(s => { const next = Math.min(s + 1, GEN_STEPS.length - 1); setProgress(Math.round((next / (GEN_STEPS.length - 1)) * 100)); return next; });
    }, 600);
    return () => clearInterval(interval);
  }, []);
  return (
    <div style={{ position: 'fixed', inset: 0, zIndex: 9999, background: 'rgba(0,0,0,0.85)', backdropFilter: 'blur(10px)', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
      <div style={{ textAlign: 'center', maxWidth: '380px', width: '90%', padding: '40px 32px', background: 'var(--bg-card)', border: '1px solid rgba(99,102,241,0.3)', borderRadius: '24px', boxShadow: '0 40px 100px rgba(0,0,0,0.6), 0 0 60px rgba(99,102,241,0.15)' }}>
        <div style={{ fontSize: '3.5rem', marginBottom: '16px', animation: 'spin 2s linear infinite', display: 'inline-block' }}>⚛️</div>
        <h3 style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.3rem', fontWeight: 800, marginBottom: '4px' }}>Generating Your Test</h3>
        <p style={{ color: 'var(--text-muted)', fontSize: '0.85rem', marginBottom: '28px' }}>{title}</p>
        <div style={{ height: '6px', borderRadius: '3px', background: 'var(--bg-secondary)', marginBottom: '20px', overflow: 'hidden' }}>
          <div style={{ height: '100%', borderRadius: '3px', background: 'linear-gradient(90deg, #6366f1, #8b5cf6)', width: `${progress}%`, transition: 'width 0.5s ease', boxShadow: '0 0 8px rgba(99,102,241,0.6)' }} />
        </div>
        <div style={{ display: 'flex', flexDirection: 'column', gap: '10px', textAlign: 'left' }}>
          {GEN_STEPS.map((s, i) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: '10px', opacity: i <= step ? 1 : 0.3, transition: 'opacity 0.4s ease' }}>
              <div style={{ width: '28px', height: '28px', borderRadius: '50%', flexShrink: 0, display: 'flex', alignItems: 'center', justifyContent: 'center', background: i < step ? '#10b981' : i === step ? 'var(--accent-primary)' : 'var(--bg-secondary)', fontSize: '0.85rem', transition: 'background 0.4s ease' }}>
                {i < step ? '✓' : s.icon}
              </div>
              <span style={{ fontSize: '0.82rem', fontWeight: i === step ? 700 : 500, color: i === step ? 'var(--text-primary)' : 'var(--text-secondary)' }}>{s.text}</span>
            </div>
          ))}
        </div>
        <div style={{ marginTop: '20px', fontSize: '0.78rem', color: 'var(--text-muted)' }}>Images are being pre-loaded — exam will be lightning fast ⚡</div>
      </div>
      <style>{`@keyframes spin { to { transform: rotate(360deg); } }`}</style>
    </div>
  );
}

/* ─── success card ──────────────────────────────────────────── */
function SuccessCard({ result, onCopyCode, copiedCode, onTakeTest, onCreateAnother }) {
  const joinUrl = typeof window !== 'undefined' ? `${window.location.origin}/test/create` : '/test/create';

  const shareWhatsApp = () => {
    const expires = result.expiresAt
      ? `\nExpires: ${new Date(result.expiresAt).toLocaleString('en-IN', { dateStyle: 'medium', timeStyle: 'short' })}`
      : '';
    const text = encodeURIComponent(
      `🎯 Join my GATE test: "${result.title || 'GATE Practice Test'}"\n\n` +
      `📋 Join Code: *${result.joinCode}*\n` +
      `🔗 Join at: ${joinUrl}\n` +
      `📊 ${result.questionCount} questions · ${result.totalMarks} marks · ${result.duration} min` +
      expires
    );
    window.open(`https://wa.me/?text=${text}`, '_blank');
  };

  const isExpired = result.expiresAt && new Date() > new Date(result.expiresAt);

  return (
    <div style={{ animation: 'slideUp 0.5s ease', background: 'var(--bg-card)', border: '1px solid rgba(16,185,129,0.3)', borderRadius: '20px', padding: '36px', maxWidth: '560px', width: '100%', boxShadow: '0 32px 80px rgba(0,0,0,0.4), 0 0 40px rgba(16,185,129,0.08)' }}>
      {/* Header */}
      <div style={{ textAlign: 'center', marginBottom: '28px' }}>
        <div style={{ fontSize: '3.5rem', marginBottom: '12px', animation: 'bounce 0.6s ease' }}>🚀</div>
        <h2 style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.6rem', fontWeight: 800, marginBottom: '6px' }}>Test Ready!</h2>
        <p style={{ color: 'var(--text-secondary)', fontSize: '0.9rem' }}>
          {result.questionCount} questions • {result.totalMarks} marks • {result.duration} min
          {result.isFullTest && <span className="badge badge-warning" style={{ marginLeft: '8px' }}>Full GATE Test</span>}
        </p>
        {result.expiresAt && (
          <div style={{ marginTop: '8px', fontSize: '0.8rem', color: isExpired ? 'var(--error)' : 'var(--warning)', fontWeight: 600 }}>
            ⏰ {isExpired ? 'Expired' : `Expires ${new Date(result.expiresAt).toLocaleString('en-IN', { dateStyle: 'medium', timeStyle: 'short' })}`}
          </div>
        )}
      </div>

      {/* Join Code — the hero element */}
      <div style={{ marginBottom: '20px', textAlign: 'center' }}>
        <div style={{ fontSize: '0.72rem', fontWeight: 700, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.08em', marginBottom: '10px' }}>
          Test Join Code
        </div>
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '12px', flexWrap: 'wrap' }}>
          <div style={{
            fontFamily: 'monospace', fontSize: '2.6rem', fontWeight: 900, letterSpacing: '0.18em',
            padding: '16px 28px', borderRadius: '16px',
            background: 'rgba(99,102,241,0.12)', border: '2px solid rgba(99,102,241,0.35)',
            color: '#a5b4fc',
            boxShadow: '0 0 30px rgba(99,102,241,0.15)',
          }}>{result.joinCode}</div>
          <button
            onClick={onCopyCode}
            style={{
              padding: '12px 20px', borderRadius: '12px', border: 'none',
              background: copiedCode ? '#10b981' : 'var(--accent-primary)',
              color: '#fff', fontWeight: 700, fontSize: '0.9rem', cursor: 'pointer',
              transition: 'background 0.3s ease',
            }}
          >
            {copiedCode ? '✓ Copied!' : '📋 Copy'}
          </button>
        </div>
        <p style={{ fontSize: '0.78rem', color: 'var(--text-muted)', marginTop: '10px' }}>
          Share this code · friends join at <strong style={{ color: 'var(--accent-secondary)' }}>/test/create</strong>
        </p>
      </div>

      {/* WhatsApp share */}
      <button
        onClick={shareWhatsApp}
        style={{
          width: '100%', padding: '13px', borderRadius: '12px', border: 'none',
          background: 'linear-gradient(135deg, #25D366, #128C7E)',
          color: '#fff', fontWeight: 700, fontSize: '0.95rem', cursor: 'pointer',
          display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '8px',
          marginBottom: '16px', boxShadow: '0 4px 20px rgba(37,211,102,0.25)',
        }}
      >
        <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
          <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
        </svg>
        Share on WhatsApp
      </button>

      {/* CTA */}
      <div style={{ display: 'flex', gap: '12px' }}>
        <button onClick={onTakeTest} className="btn btn-primary" style={{ flex: 1, padding: '14px' }}>▶ Take Test Now</button>
        <button onClick={onCreateAnother} className="btn btn-secondary" style={{ flex: 1, padding: '14px' }}>+ Create Another</button>
      </div>

      <style>{`
        @keyframes slideUp { from { opacity:0; transform:translateY(30px); } to { opacity:1; transform:translateY(0); } }
        @keyframes bounce { 0%,100% { transform: scale(1); } 50% { transform: scale(1.25); } }
      `}</style>
    </div>
  );
}

/* ─── join test panel ───────────────────────────────────────── */
function JoinTestPanel() {
  const router = useRouter();
  const [code, setCode] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [preview, setPreview] = useState(null);

  const handleLookup = async (e) => {
    e.preventDefault();
    if (!code.trim()) return;
    setError('');
    setPreview(null);
    setLoading(true);
    try {
      const res = await fetch('/api/test/join', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ joinCode: code.trim() }),
      });
      const data = await res.json();
      if (!res.ok) { setError(data.error || 'Test not found'); }
      else { setPreview(data.test); }
    } catch { setError('Something went wrong. Try again.'); }
    finally { setLoading(false); }
  };

  const handleJoin = () => {
    if (preview) router.push(`/test/${preview.id}`);
  };

  const isExpired = preview?.expiresAt && new Date() > new Date(preview.expiresAt);

  return (
    <div>
      <form onSubmit={handleLookup} style={{ display: 'flex', flexDirection: 'column', gap: '16px' }}>
        <div className="form-group" style={{ margin: 0 }}>
          <label className="form-label" htmlFor="joinCode">Enter Join Code</label>
          <input
            id="joinCode"
            type="text"
            className="form-input"
            placeholder="e.g. XK7P2Q"
            value={code}
            onChange={e => setCode(e.target.value.toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 6))}
            style={{ fontFamily: 'monospace', fontSize: '1.4rem', letterSpacing: '0.2em', textTransform: 'uppercase', textAlign: 'center' }}
            maxLength={6}
            required
          />
          <span style={{ fontSize: '0.78rem', color: 'var(--text-muted)' }}>6-character code shared by the test creator</span>
        </div>

        {error && (
          <div style={{ padding: '10px 14px', borderRadius: '8px', background: 'var(--error-bg)', border: '1px solid var(--error)', color: 'var(--error)', fontSize: '0.88rem' }}>
            ⚠️ {error}
          </div>
        )}

        <button type="submit" disabled={loading || code.length < 6} style={{
          padding: '14px', borderRadius: '12px', border: 'none',
          background: code.length === 6 ? 'linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%)' : 'var(--bg-secondary)',
          color: '#fff', fontWeight: 800, fontSize: '1rem', cursor: code.length < 6 ? 'not-allowed' : 'pointer',
          fontFamily: 'Outfit,sans-serif', transition: 'all 0.2s',
        }}>
          {loading ? '🔍 Looking up…' : '🔍 Find Test'}
        </button>
      </form>

      {/* Preview card */}
      {preview && (
        <div style={{ marginTop: '20px', padding: '20px', borderRadius: '16px', background: isExpired ? 'var(--error-bg)' : 'rgba(99,102,241,0.08)', border: `1px solid ${isExpired ? 'var(--error)' : 'rgba(99,102,241,0.3)'}`, animation: 'fadeIn 0.3s ease' }}>
          <div style={{ fontFamily: 'Outfit,sans-serif', fontWeight: 700, fontSize: '1.1rem', marginBottom: '6px' }}>{preview.title}</div>
          <div style={{ display: 'flex', gap: '8px', flexWrap: 'wrap', marginBottom: '12px' }}>
            <span className="badge badge-info">{preview._count?.questions} Qs</span>
            <span className="badge badge-info">{preview.duration} min</span>
            {preview.isFullTest && <span className="badge badge-warning">Full GATE Test</span>}
            <span style={{ fontSize: '0.8rem', color: 'var(--text-muted)' }}>by {preview.creator?.name}</span>
          </div>
          {preview.expiresAt && (
            <div style={{ fontSize: '0.82rem', fontWeight: 600, marginBottom: '12px', color: isExpired ? 'var(--error)' : 'var(--warning)' }}>
              ⏰ {isExpired ? '❌ This test has expired — submissions won\'t count for leaderboard' : `Expires: ${new Date(preview.expiresAt).toLocaleString('en-IN', { dateStyle: 'medium', timeStyle: 'short' })}`}
            </div>
          )}
          <button
            onClick={handleJoin}
            className="btn btn-primary"
            style={{ width: '100%', padding: '12px' }}
          >
            ▶ Join Test Now
          </button>
        </div>
      )}
    </div>
  );
}

/* ─── main page ─────────────────────────────────────────────── */
export default function CreateTestPage() {
  const { data: session, status } = useSession();
  const router = useRouter();

  const [activeTab, setActiveTab] = useState('create'); // 'create' | 'join'
  const [branches, setBranches] = useState([]);
  const [subjects, setSubjects] = useState([]);
  const [form, setForm] = useState({
    title: '',
    duration: '30',
    questionCount: '10',
    branchId: '',
    subjectIds: [],
    isFullTest: false,
    expiresAt: '',
  });
  const [result, setResult] = useState(null);
  const [loading, setLoading] = useState(false);
  const [generating, setGenerating] = useState(false);
  const [error, setError] = useState('');
  const [copiedCode, setCopiedCode] = useState(false);

  useEffect(() => {
    if (status === 'unauthenticated') { router.push('/login'); return; }
    fetchBranches();
  }, [status, router]);

  useEffect(() => {
    if (form.branchId) fetchSubjects(form.branchId);
    else setSubjects([]);
    setForm(prev => ({ ...prev, subjectIds: [] }));
  }, [form.branchId]);

  const fetchBranches = async () => {
    try { const res = await fetch('/api/branches'); const data = await res.json(); if (res.ok) setBranches(data.branches); } catch { }
  };

  const fetchSubjects = async (branchId) => {
    try { const res = await fetch(`/api/subjects?branchId=${branchId}`); const data = await res.json(); if (res.ok) setSubjects(data.subjects); } catch { }
  };

  const toggleSubject = (id) => {
    setForm(prev => ({
      ...prev,
      subjectIds: prev.subjectIds.includes(String(id)) ? prev.subjectIds.filter(s => s !== String(id)) : [...prev.subjectIds, String(id)],
    }));
  };

  const handleFullTestToggle = () => {
    setForm(prev => ({ ...prev, isFullTest: !prev.isFullTest, duration: !prev.isFullTest ? '180' : '30', questionCount: !prev.isFullTest ? '65' : '10' }));
  };

  // Quick expiry shortcuts
  const setQuickExpiry = (hours) => {
    const d = new Date(Date.now() + hours * 3600 * 1000);
    // datetime-local needs YYYY-MM-DDTHH:MM format in local time
    const pad = n => String(n).padStart(2, '0');
    const val = `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`;
    setForm(prev => ({ ...prev, expiresAt: val }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError('');
    if (!form.branchId) { setError('Please select a branch — all tests are branch-specific.'); return; }
    setGenerating(true);
    setLoading(true);
    const minDelay = new Promise(res => setTimeout(res, 3800));
    try {
      const [res] = await Promise.all([
        fetch('/api/test/create', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            ...form,
            expiresAt: form.expiresAt ? new Date(form.expiresAt).toISOString() : null,
            clientTimestamp: Date.now(),
          }),
        }),
        minDelay,
      ]);
      const data = await res.json();
      if (!res.ok) { setError(data.error || 'Failed to create test'); return; }
      if (data.imageUrls?.length > 0) data.imageUrls.forEach(url => { const img = new Image(); img.src = url; });
      setResult({ ...data, title: form.title });
    } catch { setError('Something went wrong. Please try again.'); }
    finally { setLoading(false); setGenerating(false); }
  };

  const copyCode = () => {
    navigator.clipboard.writeText(result.joinCode);
    setCopiedCode(true);
    setTimeout(() => setCopiedCode(false), 2500);
  };

  const resetForm = () => {
    setResult(null);
    setCopiedCode(false);
    setForm({ title: '', duration: '30', questionCount: '10', branchId: form.branchId, subjectIds: [], isFullTest: false, expiresAt: '' });
  };

  if (status === 'loading') return <div className="loading-spinner"><div className="spinner" /></div>;

  return (
    <>
      <style>{`
        @keyframes floatUp { from { opacity:0; transform:translateY(24px); } to { opacity:1; transform:translateY(0); } }
        @keyframes fadeIn  { from { opacity:0; } to { opacity:1; } }
        .create-card { animation: floatUp 0.6s ease both; }
        .gate-hero { position:relative; overflow:hidden; background:linear-gradient(135deg,#0f0f1a 0%,#1a1040 40%,#0d1b2a 100%); padding:56px 20px 48px; text-align:center; }
        .gate-hero-glow { position:absolute; top:-60px; left:50%; transform:translateX(-50%); width:400px; height:400px; border-radius:50%; background:radial-gradient(circle,rgba(99,102,241,0.25) 0%,transparent 70%); pointer-events:none; }
        .full-toggle { cursor:pointer; border:2px solid transparent; border-radius:16px; padding:18px; transition:all 0.25s ease; position:relative; overflow:hidden; }
        .full-toggle.active { border-color:var(--accent-primary); background:rgba(99,102,241,0.08); }
        .full-toggle:not(.active) { border-color:var(--border-color); }
        .tab-btn { flex:1; padding:11px 16px; border:none; border-radius:10px; font-family:'Inter',sans-serif; font-size:0.9rem; font-weight:600; cursor:pointer; transition:all 0.2s ease; }
        .tab-btn.active { background:var(--accent-primary); color:#fff; box-shadow:0 4px 14px rgba(99,102,241,0.3); }
        .tab-btn:not(.active) { background:var(--bg-secondary); color:var(--text-secondary); }
        .quick-btn { padding:6px 12px; border-radius:8px; border:1px solid var(--border-color); background:var(--bg-secondary); color:var(--text-secondary); font-size:0.78rem; font-weight:600; cursor:pointer; transition:all 0.15s; }
        .quick-btn:hover { border-color:var(--accent-primary); color:var(--accent-secondary); background:rgba(99,102,241,0.08); }
      `}</style>

      {generating && <GeneratingOverlay title={form.title} />}

      <div style={{ minHeight: '100vh', background: 'var(--bg-primary)', fontFamily: 'Inter,sans-serif' }}>

        {/* Hero */}
        <div className="gate-hero">
          <ParticleCanvas />
          <div className="gate-hero-glow" />
          <div style={{ position: 'relative', zIndex: 1 }}>
            <div style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', padding: '6px 16px', borderRadius: '999px', background: 'rgba(99,102,241,0.15)', border: '1px solid rgba(99,102,241,0.3)', fontSize: '0.78rem', fontWeight: 700, color: '#a5b4fc', letterSpacing: '0.08em', textTransform: 'uppercase', marginBottom: '20px' }}>
              <span>⚡</span> Gate Astra — Test Hub
            </div>
            <h1 style={{ fontFamily: 'Outfit,sans-serif', fontSize: 'clamp(1.8rem, 5vw, 2.8rem)', fontWeight: 900, lineHeight: 1.15, marginBottom: '16px', background: 'linear-gradient(135deg, #e0e7ff 0%, #a5b4fc 50%, #818cf8 100%)', WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent' }}>
              Create or Join a Test
            </h1>
            <p style={{ color: 'rgba(255,255,255,0.55)', fontSize: '1rem', maxWidth: '480px', margin: '0 auto', lineHeight: 1.6 }}>
              Generate a test and get a Join Code · Share with friends · View leaderboard
            </p>
          </div>
        </div>

        {/* Content */}
        <div style={{ maxWidth: '640px', margin: '0 auto', padding: '32px 20px 64px' }}>

          {result ? (
            <div className="create-card" style={{ display: 'flex', justifyContent: 'center' }}>
              <SuccessCard result={result} onCopyCode={copyCode} copiedCode={copiedCode} onTakeTest={() => router.push(result.link)} onCreateAnother={resetForm} />
            </div>
          ) : (
            <div className="card create-card" style={{ borderRadius: '20px', padding: '32px' }}>

              {/* Tabs */}
              <div style={{ display: 'flex', gap: '8px', marginBottom: '28px', padding: '6px', background: 'var(--bg-primary)', borderRadius: '14px' }}>
                <button className={`tab-btn ${activeTab === 'create' ? 'active' : ''}`} onClick={() => setActiveTab('create')}>
                  🎲 Create Test
                </button>
                <button className={`tab-btn ${activeTab === 'join' ? 'active' : ''}`} onClick={() => setActiveTab('join')}>
                  🔑 Join Test
                </button>
              </div>

              {/* ── JOIN PANEL ── */}
              {activeTab === 'join' && <JoinTestPanel />}

              {/* ── CREATE FORM ── */}
              {activeTab === 'create' && (
                <>
                  {error && (
                    <div style={{ padding: '12px 16px', borderRadius: '10px', marginBottom: '20px', background: 'var(--error-bg)', border: '1px solid var(--error)', color: 'var(--error)', fontSize: '0.88rem', fontWeight: 500 }}>
                      ⚠️ {error}
                    </div>
                  )}

                  <form onSubmit={handleSubmit} style={{ display: 'flex', flexDirection: 'column', gap: '20px' }}>

                    {/* Full GATE toggle */}
                    <div className={`full-toggle ${form.isFullTest ? 'active' : ''}`} onClick={handleFullTestToggle}>
                      <div style={{ display: 'flex', alignItems: 'flex-start', gap: '14px' }}>
                        <div style={{ width: '26px', height: '26px', borderRadius: '8px', flexShrink: 0, marginTop: '2px', border: '2px solid var(--accent-primary)', display: 'flex', alignItems: 'center', justifyContent: 'center', background: form.isFullTest ? 'var(--accent-primary)' : 'transparent', fontSize: '14px', color: 'white', fontWeight: 700, transition: 'background 0.2s' }}>
                          {form.isFullTest ? '✓' : ''}
                        </div>
                        <div>
                          <div style={{ fontWeight: 700, fontSize: '1rem', marginBottom: '4px', display: 'flex', alignItems: 'center', gap: '8px' }}>
                            🎯 Full GATE Test
                            <span style={{ padding: '2px 8px', borderRadius: '6px', background: 'rgba(99,102,241,0.15)', color: '#a5b4fc', fontSize: '0.72rem', fontWeight: 700 }}>RECOMMENDED</span>
                          </div>
                          <div style={{ fontSize: '0.82rem', color: 'var(--text-muted)', lineHeight: 1.5 }}>
                            65 questions • 100 marks • 3 hours<br />
                            <span style={{ color: 'var(--accent-primary)', fontWeight: 600 }}>GA (10) + Technical (55) • MCQ → MSQ → NAT order</span>
                          </div>
                        </div>
                      </div>
                    </div>

                    {/* Title */}
                    <div className="form-group" style={{ margin: 0 }}>
                      <label className="form-label" htmlFor="title">Test Title</label>
                      <input id="title" type="text" className="form-input" placeholder="e.g., GATE CS 2025 Practice – Attempt 1" value={form.title} onChange={e => setForm({ ...form, title: e.target.value })} required />
                    </div>

                    {/* Branch */}
                    <div className="form-group" style={{ margin: 0 }}>
                      <label className="form-label">Branch <span style={{ color: 'var(--error)', marginLeft: '4px', fontWeight: 700 }}>*</span></label>
                      <select className="form-select" value={form.branchId} onChange={e => setForm({ ...form, branchId: e.target.value })}>
                        <option value="">— Select branch (required) —</option>
                        {branches.map(b => <option key={b.id} value={b.id}>{b.name} ({b.code})</option>)}
                      </select>
                    </div>

                    {/* Custom params */}
                    {!form.isFullTest && (
                      <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '16px' }}>
                        <div className="form-group" style={{ margin: 0 }}>
                          <label className="form-label" htmlFor="questionCount">Questions</label>
                          <input id="questionCount" type="number" className="form-input" min="1" max="100" value={form.questionCount} onChange={e => setForm({ ...form, questionCount: e.target.value })} required />
                        </div>
                        <div className="form-group" style={{ margin: 0 }}>
                          <label className="form-label" htmlFor="duration">Duration (min)</label>
                          <input id="duration" type="number" className="form-input" min="5" max="300" value={form.duration} onChange={e => setForm({ ...form, duration: e.target.value })} required />
                        </div>
                      </div>
                    )}

                    {form.isFullTest && (
                      <div style={{ padding: '14px 16px', borderRadius: '12px', background: 'rgba(99,102,241,0.06)', border: '1px solid rgba(99,102,241,0.2)', fontSize: '0.85rem', color: 'var(--text-secondary)', lineHeight: 1.6 }}>
                        📋 <strong>Structure:</strong> Q1-5 General Aptitude 1-mark → Q6-10 General Aptitude 2-mark → Q11-35 Technical 1-mark → Q36-65 Technical 2-mark
                      </div>
                    )}

                    {/* Subjects */}
                    {subjects.length > 0 && (
                      <div className="form-group" style={{ margin: 0 }}>
                        <label className="form-label">Filter by Subjects <span style={{ fontWeight: 400, color: 'var(--text-muted)' }}>(optional)</span></label>
                        <div className="checkbox-grid">
                          {subjects.map(s => (
                            <label key={s.id} className={`checkbox-item ${form.subjectIds.includes(String(s.id)) ? 'checked' : ''}`}>
                              <input type="checkbox" checked={form.subjectIds.includes(String(s.id))} onChange={() => toggleSubject(s.id)} />
                              {s.name}
                              {s.isCommon && <span style={{ fontSize: '0.7rem', color: 'var(--warning)' }}> (GA)</span>}
                              <span style={{ fontSize: '0.75rem', color: 'var(--text-muted)' }}> ({s._count?.questions})</span>
                            </label>
                          ))}
                        </div>
                      </div>
                    )}

                    {/* Test Expiry */}
                    <div className="form-group" style={{ margin: 0 }}>
                      <label className="form-label" htmlFor="expiresAt">
                        ⏰ Test Expires At
                        <span style={{ fontWeight: 400, color: 'var(--text-muted)', marginLeft: '6px' }}>(optional — affects leaderboard)</span>
                      </label>
                      <input
                        id="expiresAt"
                        type="datetime-local"
                        className="form-input"
                        value={form.expiresAt}
                        onChange={e => setForm({ ...form, expiresAt: e.target.value })}
                        min={new Date().toISOString().slice(0, 16)}
                      />
                      {/* Quick-select buttons */}
                      <div style={{ display: 'flex', gap: '8px', marginTop: '8px', flexWrap: 'wrap' }}>
                        {[['1h', 1], ['3h', 3], ['6h', 6], ['12h', 12], ['24h', 24], ['48h', 48]].map(([label, h]) => (
                          <button key={label} type="button" className="quick-btn" onClick={() => setQuickExpiry(h)}>+{label}</button>
                        ))}
                        {form.expiresAt && <button type="button" className="quick-btn" style={{ color: 'var(--error)', borderColor: 'var(--error)' }} onClick={() => setForm(p => ({ ...p, expiresAt: '' }))}>✕ Clear</button>}
                      </div>
                      {form.expiresAt && (
                        <div style={{ fontSize: '0.78rem', color: 'var(--warning)', marginTop: '6px', fontWeight: 500 }}>
                          ⏰ Leaderboard closes: {new Date(form.expiresAt).toLocaleString('en-IN', { dateStyle: 'full', timeStyle: 'short' })}
                        </div>
                      )}
                    </div>

                    {/* Submit */}
                    <button
                      type="submit"
                      disabled={loading}
                      style={{
                        padding: '16px', borderRadius: '14px', border: 'none',
                        background: loading ? 'var(--bg-secondary)' : 'linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%)',
                        color: '#fff', fontWeight: 800, fontSize: '1rem',
                        cursor: loading ? 'not-allowed' : 'pointer',
                        letterSpacing: '0.02em',
                        boxShadow: loading ? 'none' : '0 8px 24px rgba(99,102,241,0.35)',
                        transition: 'all 0.2s ease', fontFamily: 'Outfit,sans-serif',
                      }}
                    >
                      {loading ? '⚙️ Generating…' : form.isFullTest ? '🚀 Generate Full GATE Test' : '🎲 Generate Custom Test'}
                    </button>
                  </form>
                </>
              )}
            </div>
          )}

          {/* Info badges */}
          {!result && activeTab === 'create' && (
            <div style={{ display: 'flex', flexWrap: 'wrap', gap: '10px', marginTop: '20px', justifyContent: 'center' }}>
              {[
                { icon: '🔑', text: 'Unique Join Code' },
                { icon: '⚡', text: 'Images pre-loaded' },
                { icon: '📐', text: 'GATE-structured ordering' },
                { icon: '🏆', text: 'Leaderboard with expiry' },
              ].map(b => (
                <div key={b.text} style={{ display: 'flex', alignItems: 'center', gap: '6px', padding: '6px 12px', borderRadius: '999px', background: 'var(--bg-card)', border: '1px solid var(--border-color)', fontSize: '0.78rem', color: 'var(--text-secondary)', fontWeight: 500 }}>
                  <span>{b.icon}</span> {b.text}
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </>
  );
}

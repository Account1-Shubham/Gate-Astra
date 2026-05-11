'use client';

import { useState, useEffect, useCallback, useRef } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter, useParams } from 'next/navigation';
import { parseImageUrl } from '@/lib/imageUtils';
import FormattedText from '@/components/FormattedText';

/* ─────────────────────────────────────────────────────────────────────────────
   SUBMIT CONFIRMATION MODAL
───────────────────────────────────────────────────────────────────────────── */
function SubmitModal({ questions, answers, markedForReview, onConfirm, onCancel, submitting }) {
  const answered = questions.filter(q => {
    const a = answers[q.id];
    if (!a) return false;
    return !!(a.selectedOption || (a.selectedOptions?.length > 0) || (a.numericalAnswer !== undefined && a.numericalAnswer !== ''));
  }).length;
  const marked = markedForReview.size;
  const unanswered = questions.length - answered;

  return (
    <div style={{
      position: 'fixed', inset: 0, zIndex: 99999,
      background: 'rgba(0,0,0,0.75)', backdropFilter: 'blur(6px)',
      display: 'flex', alignItems: 'center', justifyContent: 'center',
    }}>
      <div style={{
        background: 'var(--bg-card)', border: '1px solid var(--border-color)',
        borderRadius: '20px', padding: '40px', maxWidth: '440px', width: '90%',
        boxShadow: '0 32px 80px rgba(0,0,0,0.6)', textAlign: 'center',
      }}>
        <div style={{ fontSize: '3rem', marginBottom: '12px' }}>📋</div>
        <h2 style={{ fontFamily: 'Outfit, sans-serif', fontSize: '1.5rem', fontWeight: 800, marginBottom: '8px' }}>
          Submit Test?
        </h2>
        <p style={{ color: 'var(--text-secondary)', fontSize: '0.9rem', marginBottom: '28px' }}>
          Once submitted, you cannot change your answers.
        </p>

        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr 1fr', gap: '12px', marginBottom: '28px' }}>
          <div style={{ padding: '16px 8px', borderRadius: '12px', background: 'var(--success-bg)', border: '1px solid var(--success)' }}>
            <div style={{ fontFamily: 'Outfit, sans-serif', fontSize: '2rem', fontWeight: 800, color: 'var(--success)' }}>{answered}</div>
            <div style={{ fontSize: '0.72rem', color: 'var(--success)', fontWeight: 600 }}>Answered</div>
          </div>
          <div style={{ padding: '16px 8px', borderRadius: '12px', background: 'var(--error-bg)', border: '1px solid var(--error)' }}>
            <div style={{ fontFamily: 'Outfit, sans-serif', fontSize: '2rem', fontWeight: 800, color: 'var(--error)' }}>{unanswered}</div>
            <div style={{ fontSize: '0.72rem', color: 'var(--error)', fontWeight: 600 }}>Unanswered</div>
          </div>
          <div style={{ padding: '16px 8px', borderRadius: '12px', background: 'rgba(245,158,11,0.1)', border: '1px solid var(--warning)' }}>
            <div style={{ fontFamily: 'Outfit, sans-serif', fontSize: '2rem', fontWeight: 800, color: 'var(--warning)' }}>{marked}</div>
            <div style={{ fontSize: '0.72rem', color: 'var(--warning)', fontWeight: 600 }}>For Review</div>
          </div>
        </div>

        {unanswered > 0 && (
          <div style={{ padding: '12px 16px', borderRadius: '10px', background: 'var(--error-bg)', border: '1px solid var(--error)', marginBottom: '20px', fontSize: '0.85rem', color: 'var(--error)', fontWeight: 500 }}>
            ⚠️ You have {unanswered} unanswered question{unanswered > 1 ? 's' : ''}. These will be marked as skipped.
          </div>
        )}

        <div style={{ display: 'flex', gap: '12px' }}>
          <button onClick={onCancel} disabled={submitting} style={{
            flex: 1, padding: '13px', borderRadius: '10px', border: '1px solid var(--border-color)',
            background: 'var(--bg-secondary)', color: 'var(--text-primary)', fontWeight: 600, fontSize: '0.95rem', cursor: 'pointer',
          }}>
            Continue Test
          </button>
          <button onClick={onConfirm} disabled={submitting} style={{
            flex: 1, padding: '13px', borderRadius: '10px', border: 'none',
            background: 'var(--accent-primary)', color: '#fff', fontWeight: 700, fontSize: '0.95rem',
            cursor: submitting ? 'not-allowed' : 'pointer', opacity: submitting ? 0.7 : 1,
          }}>
            {submitting ? 'Submitting…' : '✅ Submit Now'}
          </button>
        </div>
      </div>
    </div>
  );
}

/* ─────────────────────────────────────────────────────────────────────────────
   SCIENTIFIC CALCULATOR
───────────────────────────────────────────────────────────────────────────── */
function ScientificCalculator({ onClose }) {
  const [display, setDisplay] = useState('0');
  const [exprLabel, setExprLabel] = useState('');
  const [expr, setExpr] = useState('');
  const [current, setCurrent] = useState('');
  const [freshEntry, setFreshEntry] = useState(true);
  const [memory, setMemory] = useState(0);
  const [angleMode, setAngleMode] = useState('DEG');

  const toRad = (v) => (angleMode === 'DEG' ? (v * Math.PI) / 180 : v);
  const fmt = (n) => {
    if (!Number.isFinite(n)) return 'Error';
    const s = parseFloat(Number(n).toFixed(10)).toString();
    return s === '-0' ? '0' : s;
  };
  const normalizeExpr = (s) => s.replace(/×/g, '*').replace(/÷/g, '/').replace(/−/g, '-').replace(/xʸ/g, '**');
  const safeEval = (s) => {
    const normalized = normalizeExpr(s).trim();
    if (!normalized) return NaN;
    if (!/^[0-9+\-*/().\s*]*$/.test(normalized)) return NaN;
    try {
      const result = Function(`"use strict"; return (${normalized});`)();
      return typeof result === 'number' && Number.isFinite(result) ? result : NaN;
    } catch { return NaN; }
  };
  const clear = () => { setDisplay('0'); setExpr(''); setCurrent(''); setExprLabel(''); setFreshEntry(true); };
  const pushDigit = (d) => {
    if (display === 'Error') clear();
    let next = current;
    if (freshEntry || next === '') { next = d === '.' ? '0.' : d; }
    else { if (d === '.' && next.includes('.')) return; if (next === '0' && d !== '.') next = d; else next += d; }
    setCurrent(next); setDisplay(next); setFreshEntry(false); setExprLabel(expr + next);
  };
  const pushOp = (operator) => {
    if (display === 'Error') return;
    let base = expr;
    if (current) base += current; else if (!base) base = display || '0';
    if (/[+\-×÷]$/.test(base)) base = base.slice(0, -1) + operator;
    else if (base.endsWith('xʸ')) base = base.slice(0, -2) + operator;
    else base += operator;
    setExpr(base); setExprLabel(base); setCurrent(''); setFreshEntry(true); setDisplay(display);
  };
  const pushParen = (paren) => {
    if (display === 'Error') return;
    let base = expr;
    if (paren === '(') {
      if (current) { base += current; setCurrent(''); } else if (!base && display && display !== '0') base = display;
      if (base && /[0-9)]$/.test(base)) base += '×';
      base += '('; setExpr(base); setExprLabel(base); setFreshEntry(true); return;
    }
    if (current) { base += current; setCurrent(''); }
    if (!base || /[+\-×÷(]$/.test(base)) return;
    base += ')'; setExpr(base); setExprLabel(base); setFreshEntry(true);
  };
  const equals = () => {
    if (display === 'Error') return;
    let fullExpr = expr + current;
    if (!fullExpr) return;
    if (/[+\-×÷]$/.test(fullExpr)) fullExpr = fullExpr.slice(0, -1);
    if (fullExpr.endsWith('xʸ')) fullExpr = fullExpr.slice(0, -2);
    const result = safeEval(fullExpr);
    setExprLabel(`${fullExpr} =`);
    if (!Number.isFinite(result)) { setDisplay('Error'); setExpr(''); setCurrent(''); setFreshEntry(true); return; }
    const out = fmt(result); setDisplay(out); setCurrent(out); setExpr(''); setFreshEntry(true);
  };
  const unary = (fn) => {
    if (display === 'Error') return;
    const val = parseFloat(current !== '' ? current : display);
    if (!Number.isFinite(val)) { setDisplay('Error'); setCurrent(''); setExpr(''); setExprLabel(''); setFreshEntry(true); return; }
    let result; try { result = fn(val); } catch { result = NaN; }
    if (!Number.isFinite(result)) { setDisplay('Error'); setCurrent(''); setExpr(''); setExprLabel(''); setFreshEntry(true); return; }
    const out = fmt(result); setDisplay(out); setCurrent(out); setExpr(''); setExprLabel(''); setFreshEntry(true);
  };
  const bksp = () => {
    if (display === 'Error') { clear(); return; }
    if (!freshEntry) { const next = current.length > 1 ? current.slice(0, -1) : ''; setCurrent(next); setDisplay(next || '0'); setExprLabel(expr + next); if (!next) setFreshEntry(true); return; }
    const next = display.length > 1 ? display.slice(0, -1) : '0'; setDisplay(next); setCurrent(next === '0' ? '' : next);
  };
  const negate = () => {
    if (display === 'Error') return;
    const raw = current !== '' ? current : display;
    if (raw === '0') return;
    const next = raw.startsWith('-') ? raw.slice(1) : `-${raw}`;
    setCurrent(next); setDisplay(next); setExprLabel(expr + next);
  };
  const currentNumber = parseFloat(current !== '' ? current : display);
  const memoryBase = Number.isFinite(currentNumber) ? currentNumber : 0;

  const B = ({ label, onClick, variant = 'num', wide = false }) => (
    <button onClick={onClick} style={{
      gridColumn: wide ? 'span 2' : 'span 1', padding: '10px 4px',
      borderRadius: '8px', cursor: 'pointer', fontWeight: 600, fontSize: '0.85rem', transition: 'all 0.1s ease',
      borderBottom: '3px solid rgba(0,0,0,0.3)', borderTop: '1px solid rgba(255,255,255,0.05)',
      borderRight: '1px solid rgba(0,0,0,0.2)', borderLeft: '1px solid rgba(255,255,255,0.02)',
      background: variant === 'op' ? '#4f46e5' : variant === 'fn' ? '#334155' : variant === 'eq' ? '#059669' : variant === 'del' ? '#b91c1c' : '#475569',
      color: variant === 'fn' ? '#94a3b8' : variant === 'del' ? '#fca5a5' : '#f8fafc',
      boxShadow: '0 2px 4px rgba(0,0,0,0.2)'
    }} onMouseDown={(e) => { e.currentTarget.style.transform = 'translateY(2px)'; e.currentTarget.style.borderBottom = '1px solid rgba(0,0,0,0.3)'; }} 
       onMouseUp={(e) => { e.currentTarget.style.transform = 'translateY(0)'; e.currentTarget.style.borderBottom = '3px solid rgba(0,0,0,0.3)'; }}
       onMouseLeave={(e) => { e.currentTarget.style.transform = 'translateY(0)'; e.currentTarget.style.borderBottom = '3px solid rgba(0,0,0,0.3)'; }}
       >{label}</button>
  );

  return (
    <div style={{ position: 'fixed', bottom: '76px', right: '20px', width: '290px', background: '#1e293b', border: '2px solid #0f172a', borderRadius: '16px', boxShadow: '0 20px 60px rgba(0,0,0,0.8), inset 0 2px 4px rgba(255,255,255,0.1)', zIndex: 9998, userSelect: 'none', overflow: 'hidden' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', padding: '10px 14px', borderBottom: '1px solid #0f172a', background: '#0f172a' }}>
        <span style={{ fontFamily: 'Outfit,sans-serif', fontWeight: 700, fontSize: '0.9rem', color: '#e2e8f0' }}>🧮 Calculator</span>
        <div style={{ display: 'flex', gap: '8px' }}>
          <button onClick={() => setAngleMode(m => m === 'DEG' ? 'RAD' : 'DEG')} style={{ padding: '3px 8px', borderRadius: '4px', border: '1px solid #475569', background: '#334155', color: '#e2e8f0', fontSize: '0.72rem', fontWeight: 700, cursor: 'pointer', boxShadow: '0 2px 4px rgba(0,0,0,0.2)' }}>{angleMode}</button>
          <button onClick={onClose} style={{ background: 'none', border: 'none', cursor: 'pointer', color: '#94a3b8', fontSize: '1rem' }}>✕</button>
        </div>
      </div>
      <div style={{ padding: '8px 14px 4px', background: '#cbd5e1', borderBottom: '2px solid #0f172a', boxShadow: 'inset 0 4px 8px rgba(0,0,0,0.1)' }}>
        <div style={{ minHeight: '16px', textAlign: 'right', fontSize: '0.75rem', color: '#475569', fontFamily: 'monospace', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{exprLabel || '\u00a0'}</div>
        <div style={{ textAlign: 'right', fontSize: '1.8rem', fontFamily: 'monospace', fontWeight: 800, overflowX: 'auto', whiteSpace: 'nowrap', color: '#0f172a', padding: '4px 0' }}>{display}</div>
        {memory !== 0 && <div style={{ textAlign: 'right', fontSize: '0.75rem', color: '#1e3a8a', fontWeight: 'bold' }}>M: {memory}</div>}
      </div>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(5,1fr)', gap: '6px', padding: '12px 10px 16px', background: '#1e293b' }}>
        <B label="MC" onClick={() => setMemory(0)} variant="fn" />
        <B label="MR" onClick={() => { const v = String(memory); setDisplay(v); setCurrent(v); setFreshEntry(true); setExprLabel(expr + v); }} variant="fn" />
        <B label="M+" onClick={() => setMemory(m => m + memoryBase)} variant="fn" />
        <B label="M−" onClick={() => setMemory(m => m - memoryBase)} variant="fn" />
        <B label="C" onClick={clear} variant="del" />
        <B label="sin" onClick={() => unary(v => Math.sin(toRad(v)))} variant="fn" />
        <B label="cos" onClick={() => unary(v => Math.cos(toRad(v)))} variant="fn" />
        <B label="tan" onClick={() => unary(v => Math.tan(toRad(v)))} variant="fn" />
        <B label="log" onClick={() => unary(v => Math.log10(v))} variant="fn" />
        <B label="ln" onClick={() => unary(v => Math.log(v))} variant="fn" />
        <B label="√" onClick={() => unary(Math.sqrt)} variant="fn" />
        <B label="x²" onClick={() => unary(v => v * v)} variant="fn" />
        <B label="xʸ" onClick={() => pushOp('xʸ')} variant="fn" />
        <B label="1/x" onClick={() => unary(v => 1 / v)} variant="fn" />
        <B label="⌫" onClick={bksp} variant="del" />
        <B label="π" onClick={() => { const v = fmt(Math.PI); setDisplay(v); setCurrent(v); setFreshEntry(true); setExprLabel(expr + v); }} variant="fn" />
        <B label="e" onClick={() => { const v = fmt(Math.E); setDisplay(v); setCurrent(v); setFreshEntry(true); setExprLabel(expr + v); }} variant="fn" />
        <B label="eˣ" onClick={() => unary(Math.exp)} variant="fn" />
        <B label="±" onClick={negate} variant="fn" />
        <B label="÷" onClick={() => pushOp('÷')} variant="op" />
        <B label="7" onClick={() => pushDigit('7')} />
        <B label="8" onClick={() => pushDigit('8')} />
        <B label="9" onClick={() => pushDigit('9')} />
        <B label="%" onClick={() => unary(v => v / 100)} variant="fn" />
        <B label="×" onClick={() => pushOp('×')} variant="op" />
        <B label="4" onClick={() => pushDigit('4')} />
        <B label="5" onClick={() => pushDigit('5')} />
        <B label="6" onClick={() => pushDigit('6')} />
        <B label="(" onClick={() => pushParen('(')} />
        <B label="−" onClick={() => pushOp('−')} variant="op" />
        <B label="1" onClick={() => pushDigit('1')} />
        <B label="2" onClick={() => pushDigit('2')} />
        <B label="3" onClick={() => pushDigit('3')} />
        <B label=")" onClick={() => pushParen(')')} />
        <B label="+" onClick={() => pushOp('+')} variant="op" />
        <B label="0" onClick={() => pushDigit('0')} wide />
        <B label="." onClick={() => pushDigit('.')} />
        <B label="=" onClick={equals} variant="eq" wide />
      </div>
    </div>
  );
}

/* ─────────────────────────────────────────────────────────────────────────────
   MAIN TEST PAGE
───────────────────────────────────────────────────────────────────────────── */
export default function TakeTestPage() {
  const { testId } = useParams();
  const { data: session, status } = useSession();
  const router = useRouter();

  const [test, setTest] = useState(null);
  const [questions, setQuestions] = useState([]);
  const [sections, setSections] = useState(null);
  const [attempt, setAttempt] = useState(null);
  const [currentQ, setCurrentQ] = useState(0);
  const [answers, setAnswers] = useState({});
  const [markedForReview, setMarkedForReview] = useState(new Set());
  const [timeLeft, setTimeLeft] = useState(null);
  const [loading, setLoading] = useState(true);
  const [submitting, setSubmitting] = useState(false);
  const [submitted, setSubmitted] = useState(false);
  const [error, setError] = useState('');
  const [showCalc, setShowCalc] = useState(false);
  const [showModal, setShowModal] = useState(false);
  const [showFeedbackModal, setShowFeedbackModal] = useState(false);
  const [feedbackRating, setFeedbackRating] = useState(0);
  const [feedbackHover, setFeedbackHover] = useState(0);
  const [feedbackText, setFeedbackText] = useState('');
  const [feedbackSubmitting, setFeedbackSubmitting] = useState(false);
  const timerRef = useRef(null);

  useEffect(() => {
    if (status === 'unauthenticated') { router.push(`/login?callbackUrl=/test/${testId}`); return; }
    if (status === 'authenticated') fetchTest();
  }, [status, testId]);

  // Auto‑enter fullscreen on exam start
  useEffect(() => {
    if (!loading && test && !submitted) {
      document.documentElement.requestFullscreen?.().catch(() => { });
    }
  }, [loading, test, submitted]);

  const fetchTest = async () => {
    try {
      const res = await fetch(`/api/test/${testId}`);
      const data = await res.json();
      if (!res.ok) { setError(data.error || 'Failed to load test'); setLoading(false); return; }
      setTest(data.test);
      setQuestions(data.questions);
      setSections(data.sections);

      if (data.attempt?.submittedAt) { setSubmitted(true); setAttempt(data.attempt); setLoading(false); return; }

      const aRes = await fetch(`/api/test/${testId}/attempt`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ action: 'start' }),
      });
      const aData = await aRes.json();
      if (aRes.ok) {
        setAttempt(aData);
        const end = new Date(aData.startedAt).getTime() + data.test.duration * 60000;
        setTimeLeft(Math.max(0, Math.floor((end - Date.now()) / 1000)));
      } else { setError(aData.error || 'Failed to start test'); }
      setLoading(false);
    } catch { setError('Failed to load test'); setLoading(false); }
  };

  const submitFeedback = async () => {
    setFeedbackSubmitting(true);
    try {
      await fetch('/api/feedback', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ testId, rating: feedbackRating, comments: feedbackText }),
      });
      localStorage.setItem(`feedback_given_${testId}`, 'true');
    } catch (e) {
      console.error(e);
    }
    setShowFeedbackModal(false);
    setFeedbackSubmitting(false);
  };

  const skipFeedback = () => {
    localStorage.setItem(`feedback_given_${testId}`, 'true');
    setShowFeedbackModal(false);
  };

  const submitTest = useCallback(async () => {
    if (submitting) return;
    setSubmitting(true);
    if (document.fullscreenElement) await document.exitFullscreen().catch(() => { });
    try {
      const res = await fetch(`/api/test/${testId}/submit`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ answers }),
      });
      const data = await res.json();
      if (res.ok) {
        clearInterval(timerRef.current);
        setAttempt(a => ({ ...a, score: data.score, totalMarks: data.totalMarks, submittedAt: new Date().toISOString() }));
        setSubmitted(true);
        const hasFeedback = localStorage.getItem(`feedback_given_${testId}`);
        if (!hasFeedback) {
          setTimeout(() => setShowFeedbackModal(true), 1500);
        }
      } else { setError(data.error || 'Failed to submit'); }
    } catch { setError('Failed to submit test'); }
    finally { setSubmitting(false); setShowModal(false); }
  }, [answers, submitting, testId]);

  useEffect(() => {
    if (timeLeft === null || timeLeft <= 0 || submitted) return;
    timerRef.current = setInterval(() => {
      setTimeLeft(p => { if (p <= 1) { clearInterval(timerRef.current); submitTest(); return 0; } return p - 1; });
    }, 1000);
    return () => clearInterval(timerRef.current);
  }, [timeLeft, submitted, submitTest]);

  const fmtTime = (s) => {
    if (s === null) return '--:--';
    const h = Math.floor(s / 3600), m = Math.floor((s % 3600) / 60), sec = s % 60;
    if (h > 0) return `${h}:${String(m).padStart(2, '0')}:${String(sec).padStart(2, '0')}`;
    return `${String(m).padStart(2, '0')}:${String(sec).padStart(2, '0')}`;
  };

  const selectMCQ = (id, opt) => setAnswers(p => ({ ...p, [id]: { ...p[id], selectedOption: opt } }));
  const toggleMSQ = (id, opt) => setAnswers(p => { const c = p[id]?.selectedOptions || []; const n = c.includes(opt) ? c.filter(o => o !== opt) : [...c, opt].sort(); return { ...p, [id]: { ...p[id], selectedOptions: n } }; });
  const setNAT = (id, v) => setAnswers(p => ({ ...p, [id]: { ...p[id], numericalAnswer: v } }));
  const clearAns = (id) => { const a = { ...answers }; delete a[id]; setAnswers(a); };
  const toggleMark = (id) => setMarkedForReview(s => { const n = new Set(s); n.has(id) ? n.delete(id) : n.add(id); return n; });

  const isAnswered = id => {
    const a = answers[id];
    if (!a) return false;
    return !!(a.selectedOption || a.selectedOptions?.length || (a.numericalAnswer !== undefined && a.numericalAnswer !== ''));
  };

  const getStatus = (q, idx) => {
    if (markedForReview.has(q.id) && isAnswered(q.id)) return 'both';
    if (markedForReview.has(q.id)) return 'review';
    if (isAnswered(q.id)) return 'answered';
    if (idx < currentQ) return 'visited';
    return 'pending';
  };

  const statusStyle = {
    both: { background: 'linear-gradient(135deg,#10b981,#f59e0b)', color: '#fff' },
    review: { background: '#f59e0b', color: '#000' },
    answered: { background: '#10b981', color: '#fff' },
    visited: { background: 'var(--error-bg)', color: 'var(--error)', border: '1px solid var(--error)' },
    pending: { background: 'var(--bg-secondary)', color: 'var(--text-secondary)' },
  };

  // Get current section name for the active question
  const getCurrentSection = (idx) => {
    if (!sections) return null;
    for (const sec of sections) {
      if (idx + 1 >= sec.start && idx + 1 <= sec.end) return sec.label;
    }
    return null;
  };

  if (loading || status === 'loading') return <div className="loading-spinner"><div className="spinner" /></div>;

  if (error && !test) return (
    <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', height: '100vh', background: 'var(--bg-primary)' }}>
      <div className="card" style={{ textAlign: 'center', padding: '40px' }}>
        <div style={{ fontSize: '3rem', marginBottom: '16px' }}>❌</div>
        <h3 style={{ marginBottom: '8px' }}>{error}</h3>
        <p style={{ color: 'var(--text-secondary)', fontSize: '0.9rem' }}>Please close this tab and try again.</p>
      </div>
    </div>
  );

  if (submitted) {
    const pct = attempt?.totalMarks > 0 ? Math.round((Math.max(0, attempt.score) / attempt.totalMarks) * 100) : 0;
    return (
      <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', height: '100vh', background: 'var(--bg-primary)' }}>
        <div className="card" style={{ maxWidth: '500px', width: '90%', textAlign: 'center' }}>
          <div style={{ fontSize: '4rem', marginBottom: '16px' }}>🎉</div>
          <h2 style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.75rem', marginBottom: '8px' }}>Test Submitted!</h2>
          {attempt?.score !== undefined && (
            <>
              <div className="score-circle" style={{ margin: '24px auto' }}>{attempt.score}/{attempt.totalMarks}</div>
              <p style={{ color: 'var(--text-secondary)', fontSize: '1.1rem', marginBottom: '24px' }}>You scored {pct}%</p>
            </>
          )}
          <div style={{ display: 'flex', gap: '12px', justifyContent: 'center' }}>
            <button
              onClick={() => router.push(`/test/${testId}/results`)}
              className="btn btn-primary"
            >
              View Detailed Results
            </button>
            <button
              onClick={() => router.push('/')}
              className="btn btn-secondary"
            >
              Home
            </button>
          </div>
        </div>

        {/* FEEDBACK MODAL OVERLAY */}
        {showFeedbackModal && (
          <div style={{ position: 'fixed', top: 0, left: 0, width: '100%', height: '100%', background: 'rgba(0,0,0,0.7)', backdropFilter: 'blur(5px)', zIndex: 10000, display: 'flex', alignItems: 'center', justifyContent: 'center', padding: '20px' }}>
            <div className="card" style={{ maxWidth: '450px', width: '100%', background: 'var(--bg-secondary)', border: '1px solid var(--border-color)', position: 'relative' }}>
              <h3 style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.4rem', textAlign: 'center', marginBottom: '8px' }}>How was your experience?</h3>
              <p style={{ color: 'var(--text-secondary)', textAlign: 'center', fontSize: '0.9rem', marginBottom: '24px' }}>Please rate the test quality and platform experience.</p>
              
              <div style={{ display: 'flex', justifyContent: 'center', gap: '8px', marginBottom: '24px' }}>
                {[1, 2, 3, 4, 5].map(star => (
                  <button
                    key={star}
                    onClick={() => setFeedbackRating(star)}
                    onMouseEnter={() => setFeedbackHover(star)}
                    onMouseLeave={() => setFeedbackHover(0)}
                    style={{
                      background: 'none', border: 'none', cursor: 'pointer',
                      fontSize: '2.5rem', transition: 'all 0.1s',
                      color: star <= (feedbackHover || feedbackRating) ? '#fbbf24' : 'var(--bg-card)',
                      textShadow: star <= (feedbackHover || feedbackRating) ? '0 0 15px rgba(251, 191, 36, 0.4)' : 'none',
                      transform: star <= feedbackHover ? 'scale(1.1)' : 'scale(1)'
                    }}
                  >
                    ★
                  </button>
                ))}
              </div>

              <div className="form-group" style={{ marginBottom: '24px' }}>
                <textarea
                  className="form-input"
                  placeholder="Any suggestions or comments? (Optional)"
                  value={feedbackText}
                  onChange={e => setFeedbackText(e.target.value)}
                  style={{ minHeight: '100px', resize: 'vertical' }}
                />
              </div>

              <div style={{ display: 'flex', gap: '12px' }}>
                <button 
                  onClick={skipFeedback} 
                  className="btn btn-secondary" 
                  style={{ flex: 1 }}
                  disabled={feedbackSubmitting}
                >
                  Skip
                </button>
                <button 
                  onClick={submitFeedback} 
                  className="btn btn-primary" 
                  style={{ flex: 2 }}
                  disabled={feedbackRating === 0 || feedbackSubmitting}
                >
                  {feedbackSubmitting ? 'Submitting...' : 'Submit Feedback'}
                </button>
              </div>
            </div>
          </div>
        )}
      </div>
    );
  }

  const cq = questions[currentQ];
  const answeredCount = questions.filter(q => isAnswered(q.id)).length;
  const reviewCount = markedForReview.size;
  const notAnswered = questions.length - answeredCount;
  const totalMarks = questions.reduce((s, q) => s + (q.marks || 1), 0);
  const isWarning = timeLeft !== null && timeLeft < 300;
  const typeBadge = { MCQ: 'badge-info', MSQ: 'badge-warning', NAT: 'badge-success' };
  const currentSection = getCurrentSection(currentQ);

  return (
    <div style={{ display: 'flex', height: '100vh', overflow: 'hidden', background: 'var(--bg-primary)', fontFamily: 'Inter,sans-serif' }}>

      {/* ── LEFT SIDEBAR ─────────────────────────────── */}
      <div style={{ width: '260px', minWidth: '260px', borderRight: '1px solid var(--border-color)', background: 'var(--bg-card)', display: 'flex', flexDirection: 'column', overflowY: 'auto' }}>

        {/* Test title + meta */}
        <div style={{ padding: '16px', borderBottom: '1px solid var(--border-color)' }}>
          <div style={{ fontFamily: 'Outfit,sans-serif', fontWeight: 700, fontSize: '1rem', marginBottom: '4px' }}>{test.title}</div>
          <div style={{ fontSize: '0.8rem', color: 'var(--text-secondary)' }}>{questions.length} Questions • {totalMarks} Marks</div>
        </div>

        {/* Timer */}
        <div style={{ padding: '12px 16px', borderBottom: '1px solid var(--border-color)', background: isWarning ? 'var(--error-bg)' : 'transparent', transition: 'background 0.5s' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
            <span style={{ fontSize: '1.1rem' }}>⏱️</span>
            <span style={{
              fontFamily: 'Outfit,sans-serif', fontSize: '1.6rem', fontWeight: 800,
              color: isWarning ? 'var(--error)' : 'var(--text-primary)',
              animation: isWarning ? 'timerPulse 1s ease infinite' : 'none',
            }}>
              {fmtTime(timeLeft)}
            </span>
          </div>
          {isWarning && <div style={{ fontSize: '0.72rem', color: 'var(--error)', fontWeight: 600, marginTop: '2px' }}>⚠️ Less than 5 minutes remaining!</div>}
        </div>

        {/* Status counts */}
        <div style={{ padding: '12px 16px', borderBottom: '1px solid var(--border-color)', display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '8px' }}>
          {[
            { label: 'Answered', count: answeredCount, bg: 'var(--success)', color: '#fff' },
            { label: 'Unanswered', count: notAnswered, bg: 'var(--error-bg)', color: 'var(--error)', bdr: '1px solid var(--error)' },
            { label: 'For Review', count: reviewCount, bg: '#f59e0b', color: '#000' },
            { label: 'Not Visited', count: Math.max(0, questions.length - answeredCount - reviewCount), bg: 'var(--bg-secondary)', color: 'var(--text-secondary)', bdr: '1px solid var(--border-color)' },
          ].map(({ label, count, bg, color, bdr }) => (
            <div key={label} style={{ textAlign: 'center', padding: '8px 4px', borderRadius: '10px', background: bg, color, border: bdr }}>
              <div style={{ fontFamily: 'Outfit,sans-serif', fontSize: '1.4rem', fontWeight: 800 }}>{count}</div>
              <div style={{ fontSize: '0.62rem', fontWeight: 600, lineHeight: 1.2 }}>{label}</div>
            </div>
          ))}
        </div>

        {/* Question grid with section labels */}
        <div style={{ padding: '12px 16px', flex: 1 }}>
          <div style={{ fontSize: '0.72rem', fontWeight: 700, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.05em', marginBottom: '8px' }}>Jump to</div>

          {sections ? (
            sections.map((sec) => {
              const secQuestions = questions.slice(sec.start - 1, sec.end);
              const secOffset = sec.start - 1;
              return (
                <div key={sec.label} style={{ marginBottom: '14px' }}>
                  <div style={{
                    fontSize: '0.68rem', fontWeight: 700, color: 'var(--accent-primary)',
                    textTransform: 'uppercase', letterSpacing: '0.06em',
                    marginBottom: '6px', padding: '4px 6px',
                    background: 'rgba(99,102,241,0.08)', borderRadius: '6px',
                    borderLeft: '3px solid var(--accent-primary)',
                  }}>
                    {sec.label}
                  </div>
                  <div style={{ display: 'grid', gridTemplateColumns: 'repeat(5,1fr)', gap: '5px' }}>
                    {secQuestions.map((q, i) => {
                      const idx = secOffset + i;
                      const st = getStatus(q, idx);
                      const ss = statusStyle[st];
                      return (
                        <button key={idx} onClick={() => setCurrentQ(idx)} style={{
                          width: '36px', height: '36px', borderRadius: '7px',
                          border: idx === currentQ ? '2px solid var(--accent-primary)' : (ss.border || '1px solid transparent'),
                          background: idx === currentQ ? 'var(--accent-primary)' : ss.background,
                          color: idx === currentQ ? '#fff' : ss.color,
                          fontWeight: 700, fontSize: '0.72rem', cursor: 'pointer', transition: 'all 0.12s',
                        }}>{idx + 1}</button>
                      );
                    })}
                  </div>
                </div>
              );
            })
          ) : (
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(5,1fr)', gap: '5px' }}>
              {questions.map((q, idx) => {
                const st = getStatus(q, idx);
                const ss = statusStyle[st];
                return (
                  <button key={idx} onClick={() => setCurrentQ(idx)} style={{
                    width: '36px', height: '36px', borderRadius: '7px',
                    border: idx === currentQ ? '2px solid var(--accent-primary)' : (ss.border || '1px solid transparent'),
                    background: idx === currentQ ? 'var(--accent-primary)' : ss.background,
                    color: idx === currentQ ? '#fff' : ss.color,
                    fontWeight: 700, fontSize: '0.72rem', cursor: 'pointer', transition: 'all 0.12s',
                  }}>{idx + 1}</button>
                );
              })}
            </div>
          )}

          {/* Legend */}
          <div style={{ marginTop: '16px', display: 'flex', flexDirection: 'column', gap: '6px' }}>
            {[
              { color: '#10b981', label: 'Answered' },
              { color: '#f59e0b', label: 'Marked for Review' },
              { color: 'var(--error)', label: 'Visited / Unanswered' },
              { color: 'var(--text-muted)', label: 'Not Visited' },
            ].map(({ color, label }) => (
              <div key={label} style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '0.7rem', color: 'var(--text-secondary)' }}>
                <div style={{ width: '10px', height: '10px', borderRadius: '3px', background: color, flexShrink: 0 }} />
                {label}
              </div>
            ))}
          </div>
        </div>

        {/* Submit */}
        <div style={{ padding: '16px', borderTop: '1px solid var(--border-color)' }}>
          <button className="btn btn-primary" style={{ width: '100%' }} onClick={() => setShowModal(true)} disabled={submitting}>
            {submitting ? 'Submitting…' : '✅ Submit Test'}
          </button>
        </div>
      </div>

      {/* ── MAIN AREA ─────────────────────────────────── */}
      <div style={{ flex: 1, overflow: 'auto', display: 'flex', flexDirection: 'column' }}>

        {/* Top bar — NO navigation links */}
        <div style={{ padding: '10px 20px', borderBottom: '1px solid var(--border-color)', background: 'var(--bg-card)', display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexShrink: 0 }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
            {currentSection && (
              <span style={{
                padding: '4px 10px', borderRadius: '6px', fontSize: '0.75rem', fontWeight: 700,
                background: 'rgba(99,102,241,0.12)', color: 'var(--accent-primary)',
                border: '1px solid rgba(99,102,241,0.25)', textTransform: 'uppercase', letterSpacing: '0.05em',
              }}>
                {currentSection}
              </span>
            )}
            <span style={{ fontFamily: 'Outfit,sans-serif', fontWeight: 700, fontSize: '0.9rem', color: 'var(--text-secondary)' }}>
              Q {currentQ + 1} / {questions.length}
            </span>
          </div>
          <button onClick={() => setShowCalc(c => !c)} style={{
            padding: '6px 14px', borderRadius: '8px', border: '1px solid var(--border-color)',
            background: showCalc ? 'var(--accent-primary)' : 'var(--bg-secondary)',
            color: showCalc ? '#fff' : 'var(--text-primary)',
            fontWeight: 600, fontSize: '0.8rem', cursor: 'pointer',
          }}>🧮 Calculator</button>
        </div>

        {/* Question card */}
        {cq && (
          <div style={{ padding: '20px', flex: 1 }}>
            <div className="card">
              {/* Meta — type badge + marks ONLY (no subject/year tag) */}
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '12px', flexWrap: 'wrap', gap: '8px' }}>
                <div style={{ display: 'flex', gap: '6px' }}>
                  <span className={`badge ${typeBadge[cq.questionType] || 'badge-info'}`}>{cq.questionType}</span>
                  <span className="badge badge-info">{cq.marks || 1} Mark{(cq.marks || 1) > 1 ? 's' : ''}</span>
                  {cq.negativeMarks > 0 && <span className="badge badge-error">-{cq.negativeMarks}</span>}
                </div>
                {/* Section label on question card */}
                {currentSection && (
                  <span style={{ fontSize: '0.75rem', color: 'var(--text-muted)', fontWeight: 500 }}>
                    {currentSection}
                  </span>
                )}
              </div>
              {/* ↑ Subject/year tags intentionally REMOVED during exam ↑ */}

              {/* Question text + image */}
              <div className="question-text">
                {cq.questionText && <FormattedText text={cq.questionText} />}
                {cq.questionImageUrl && (
                  <div style={{ marginTop: '12px' }}>
                    <img src={parseImageUrl(cq.questionImageUrl)} alt="Question" className="question-image" />
                  </div>
                )}
              </div>

              {/* MCQ */}
              {cq.questionType === 'MCQ' && (
                <div className="options-list">
                  {['A', 'B', 'C', 'D'].map(opt => {
                    if (!cq[`option${opt}`] && !cq[`option${opt}ImageUrl`]) return null;
                    const sel = answers[cq.id]?.selectedOption === opt;
                    return (
                      <div key={opt} className={`option-item ${sel ? 'selected' : ''}`} onClick={() => selectMCQ(cq.id, opt)}>
                        <span className="option-letter">{opt}</span>
                        <span className="option-text">
                          <FormattedText text={cq[`option${opt}`]} />
                          {cq[`option${opt}ImageUrl`] && <div style={{ marginTop: '6px' }}><img src={parseImageUrl(cq[`option${opt}ImageUrl`])} alt={`Option ${opt}`} /></div>}
                        </span>
                      </div>
                    );
                  })}
                </div>
              )}

              {/* MSQ */}
              {cq.questionType === 'MSQ' && (
                <>
                  <p style={{ color: 'var(--warning)', fontSize: '0.85rem', marginBottom: '12px', fontWeight: 500 }}>⚠️ Select ALL correct options. No partial marking. No negative marking.</p>
                  <div className="options-list">
                    {['A', 'B', 'C', 'D'].map(opt => {
                      if (!cq[`option${opt}`] && !cq[`option${opt}ImageUrl`]) return null;
                      const chk = (answers[cq.id]?.selectedOptions || []).includes(opt);
                      return (
                        <div key={opt} className={`option-item ${chk ? 'selected' : ''}`} onClick={() => toggleMSQ(cq.id, opt)}>
                          <span className="option-letter" style={chk ? {} : { borderRadius: '4px' }}>{chk ? '✓' : opt}</span>
                          <span className="option-text">
                            <FormattedText text={cq[`option${opt}`]} />
                            {cq[`option${opt}ImageUrl`] && <div style={{ marginTop: '6px' }}><img src={parseImageUrl(cq[`option${opt}ImageUrl`])} alt={`Option ${opt}`} /></div>}
                          </span>
                        </div>
                      );
                    })}
                  </div>
                </>
              )}

              {/* NAT */}
              {cq.questionType === 'NAT' && (
                <div style={{ marginTop: '8px' }}>
                  <p style={{ color: 'var(--success)', fontSize: '0.85rem', marginBottom: '12px', fontWeight: 500 }}>📝 Enter a numerical value. No negative marking.</p>
                  <div className="form-group">
                    <label className="form-label">Your Answer</label>
                    <input type="number" step="any" className="form-input"
                      placeholder="Enter your numerical answer"
                      value={answers[cq.id]?.numericalAnswer ?? ''}
                      onChange={e => setNAT(cq.id, e.target.value)}
                      style={{ maxWidth: '300px', fontSize: '1.1rem' }}
                    />
                  </div>
                </div>
              )}

              {/* Bottom nav */}
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginTop: '24px', flexWrap: 'wrap', gap: '8px' }}>
                <button className="btn btn-secondary" onClick={() => setCurrentQ(p => Math.max(0, p - 1))} disabled={currentQ === 0}>← Previous</button>
                <div style={{ display: 'flex', gap: '8px' }}>
                  {isAnswered(cq.id) && <button className="btn btn-secondary btn-sm" onClick={() => clearAns(cq.id)}>Clear</button>}
                  <button onClick={() => toggleMark(cq.id)} style={{
                    padding: '8px 16px', borderRadius: '8px',
                    border: '1px solid var(--warning)',
                    background: markedForReview.has(cq.id) ? 'var(--warning)' : 'transparent',
                    color: markedForReview.has(cq.id) ? '#000' : 'var(--warning)',
                    fontWeight: 600, fontSize: '0.85rem', cursor: 'pointer',
                  }}>
                    {markedForReview.has(cq.id) ? '🚩 Marked' : '🚩 Mark for Review'}
                  </button>
                </div>
                <button className="btn btn-primary" onClick={() => setCurrentQ(p => Math.min(questions.length - 1, p + 1))} disabled={currentQ === questions.length - 1}>Next →</button>
              </div>
            </div>
          </div>
        )}
      </div>

      {/* Calculator */}
      {showCalc && <ScientificCalculator onClose={() => setShowCalc(false)} />}

      {/* Submit Modal */}
      {showModal && (
        <SubmitModal
          questions={questions}
          answers={answers}
          markedForReview={markedForReview}
          onConfirm={submitTest}
          onCancel={() => setShowModal(false)}
          submitting={submitting}
        />
      )}
    </div>
  );
}

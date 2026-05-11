'use client';

import { useState, useEffect } from 'react';
import { parseImageUrl } from '@/lib/imageUtils';
import FormattedText from '@/components/FormattedText';

/* ─── Icon helpers ─────────────────────────────────────────── */
function ChevronRight() {
  return (
    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
      <polyline points="9 18 15 12 9 6" />
    </svg>
  );
}

/* ─── Branch icon map ──────────────────────────────────────── */
const BRANCH_ICONS = {
  CS: '💻', EC: '📡', EE: '⚡', ME: '⚙️', CE: '🏗️',
  CH: '🧪', BT: '🧬', AE: '✈️', AG: '🌾', IN: '📊',
  MA: '📐', PH: '🔬', XE: '🔩', XL: '🧫',
};

/* ─── Subject color palette ────────────────────────────────── */
const SUBJECT_COLORS = [
  '#6366f1', '#8b5cf6', '#a78bfa', '#06b6d4',
  '#10b981', '#f59e0b', '#ef4444', '#ec4899',
];

/* ─── Step breadcrumb ──────────────────────────────────────── */
function Breadcrumb({ branch, subject, year, onReset, onBranchClick, onSubjectClick }) {
  return (
    <nav className="qb-breadcrumb">
      <button className="qb-crumb qb-crumb-home" onClick={onReset} title="Back to branches">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
          <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/>
        </svg>
        Question Bank
      </button>
      {branch && (
        <>
          <span className="qb-crumb-sep"><ChevronRight /></span>
          <button className="qb-crumb" onClick={onBranchClick}>{branch.name}</button>
        </>
      )}
      {subject && (
        <>
          <span className="qb-crumb-sep"><ChevronRight /></span>
          <button className="qb-crumb" onClick={onSubjectClick}>{subject.name}</button>
        </>
      )}
      {year && (
        <>
          <span className="qb-crumb-sep"><ChevronRight /></span>
          <span className="qb-crumb qb-crumb-active">GATE {year}</span>
        </>
      )}
    </nav>
  );
}

/* ─── Main Component ───────────────────────────────────────── */
export default function QuestionsPage() {
  // Navigation state
  const [step, setStep] = useState('branch'); // 'branch' | 'subject' | 'year' | 'questions'
  const [selectedBranch, setSelectedBranch] = useState(null);
  const [selectedSubject, setSelectedSubject] = useState(null);
  const [selectedYear, setSelectedYear] = useState(null);

  // Data state
  const [branches, setBranches] = useState([]);
  const [commonSubjects, setCommonSubjects] = useState([]);
  const [subjects, setSubjects] = useState([]);
  const [years, setYears] = useState([]);
  const [questions, setQuestions] = useState([]);
  const [pagination, setPagination] = useState(null);
  const [page, setPage] = useState(1);

  // Loading states
  const [loadingBranches, setLoadingBranches] = useState(true);
  const [loadingSubjects, setLoadingSubjects] = useState(false);
  const [loadingYears, setLoadingYears] = useState(false);
  const [loadingQuestions, setLoadingQuestions] = useState(false);

  const [shownAnswers, setShownAnswers] = useState(new Set());
  const toggleAnswer = (id) => setShownAnswers(s => { const n = new Set(s); n.has(id) ? n.delete(id) : n.add(id); return n; });

  /* ── Fetch branches on mount ── */
  useEffect(() => {
    (async () => {
      try {
        setLoadingBranches(true);
        const res = await fetch('/api/branches');
        const data = await res.json();
        if (res.ok) {
          setBranches(data.branches);
          setCommonSubjects(data.commonSubjects || []);
        }
      } finally {
        setLoadingBranches(false);
      }
    })();
  }, []);

  /* ── Fetch subjects when branch selected ── */
  useEffect(() => {
    if (!selectedBranch) return;
    (async () => {
      try {
        setLoadingSubjects(true);
        const res = await fetch(`/api/subjects?branchId=${selectedBranch.id}`);
        const data = await res.json();
        if (res.ok) setSubjects(data.subjects);
      } finally {
        setLoadingSubjects(false);
      }
    })();
  }, [selectedBranch]);

  /* ── Fetch years when subject selected ── */
  useEffect(() => {
    if (!selectedSubject) return;
    (async () => {
      try {
        setLoadingYears(true);
        const res = await fetch(`/api/questions/years?subjectId=${selectedSubject.id}`);
        const data = await res.json();
        if (res.ok) setYears(data.years);
      } finally {
        setLoadingYears(false);
      }
    })();
  }, [selectedSubject]);

  /* ── Fetch questions when year selected ── */
  useEffect(() => {
    if (!selectedYear || !selectedSubject) return;
    (async () => {
      try {
        setLoadingQuestions(true);
        const params = new URLSearchParams({
          subjectId: selectedSubject.id,
          year: selectedYear,
          page,
          limit: '20',
        });
        const res = await fetch(`/api/questions?${params}`);
        const data = await res.json();
        if (res.ok) {
          setQuestions(data.questions);
          setPagination(data.pagination);
        }
      } finally {
        setLoadingQuestions(false);
      }
    })();
  }, [selectedYear, selectedSubject, page]);

  /* ── Navigation handlers ── */
  const handleSelectBranch = (branch) => {
    setSelectedBranch(branch);
    setSelectedSubject(null);
    setSelectedYear(null);
    setSubjects([]);
    setYears([]);
    setQuestions([]);
    setStep('subject');
  };

  const handleSelectSubject = (subject) => {
    setSelectedSubject(subject);
    setSelectedYear(null);
    setYears([]);
    setQuestions([]);
    setPage(1);
    setShownAnswers(new Set());
    setStep('year');
  };

  const handleSelectYear = (year) => {
    setSelectedYear(year);
    setPage(1);
    setShownAnswers(new Set());
    setStep('questions');
  };

  const handleReset = () => {
    setStep('branch');
    setSelectedBranch(null);
    setSelectedSubject(null);
    setSelectedYear(null);
    setSubjects([]);
    setYears([]);
    setQuestions([]);
  };

  const typeBadgeClass = { MCQ: 'badge-info', MSQ: 'badge-warning', NAT: 'badge-success' };

  /* ── Total question count for a branch ── */
  const branchTotal = (branch) =>
    branch.subjects.reduce((s, sub) => s + (sub._count?.questions || 0), 0);

  /* ─────────────────── RENDER ──────────────────────────────── */
  return (
    <div className="qb-page">
      {/* Page header */}
      <div className="qb-header">
        <div className="qb-header-inner">
          <div>
            <h1 className="qb-title">
              {step === 'branch' && 'Choose a Branch'}
              {step === 'subject' && `${selectedBranch?.name} — Choose a Subject`}
              {step === 'year' && `${selectedSubject?.name} — Choose a Year`}
              {step === 'questions' && `GATE ${selectedYear} · ${selectedSubject?.name}`}
            </h1>
            <p className="qb-subtitle">
              {step === 'branch' && 'Select your engineering branch to browse its PYQ question bank'}
              {step === 'subject' && 'Pick a subject to see available exam years'}
              {step === 'year' && 'Select a year to view questions from that GATE exam'}
              {step === 'questions' && `Showing ${questions.length} questions · ${pagination?.total || 0} total`}
            </p>
          </div>
        </div>

        {/* Breadcrumb */}
        {step !== 'branch' && (
          <Breadcrumb
            branch={selectedBranch}
            subject={selectedSubject}
            year={selectedYear}
            onReset={handleReset}
            onBranchClick={() => { setStep('subject'); setSelectedSubject(null); setSelectedYear(null); }}
            onSubjectClick={() => { setStep('year'); setSelectedYear(null); }}
          />
        )}
      </div>

      {/* ── STEP 1: BRANCHES ── */}
      {step === 'branch' && (
        <div className="qb-step-area">
          {loadingBranches ? (
            <div className="qb-center-loader"><div className="spinner" /></div>
          ) : (
            <>
              <div className="qb-cards-grid">
                {branches.map((branch) => {
                  const icon = BRANCH_ICONS[branch.code] || '📚';
                  const total = branchTotal(branch);
                  return (
                    <button
                      key={branch.id}
                      className="qb-branch-card"
                      onClick={() => handleSelectBranch(branch)}
                    >
                      <div className="qb-branch-icon">{icon}</div>
                      <div className="qb-branch-body">
                        <div className="qb-branch-code">{branch.code}</div>
                        <div className="qb-branch-name">{branch.name}</div>
                        <div className="qb-branch-meta">
                          <span>{branch.subjects.length} Subjects</span>
                          <span className="qb-dot" />
                          <span>{total.toLocaleString()} Qs</span>
                        </div>
                      </div>
                      <div className="qb-branch-arrow"><ChevronRight /></div>
                      <div className="qb-card-glow" />
                    </button>
                  );
                })}
              </div>

              {/* Common Subjects */}
              {commonSubjects.length > 0 && (
                <div className="qb-common-section">
                  <div className="qb-section-divider">
                    <span>Common to All Branches</span>
                  </div>
                  <div className="qb-cards-grid qb-cards-grid--sm">
                    {commonSubjects.map((sub) => (
                      <button
                        key={sub.id}
                        className="qb-subject-card qb-subject-card--common"
                        onClick={() => {
                          setSelectedBranch({ id: null, name: 'Common', code: 'ALL' });
                          handleSelectSubject(sub);
                        }}
                      >
                        <div className="qb-subject-icon" style={{ background: 'rgba(245,158,11,0.15)', borderColor: 'rgba(245,158,11,0.3)', color: '#f59e0b' }}>★</div>
                        <div className="qb-subject-body">
                          <div className="qb-subject-name">{sub.name}</div>
                          <div className="qb-subject-count">{sub._count?.questions || 0} questions</div>
                        </div>
                        <ChevronRight />
                      </button>
                    ))}
                  </div>
                </div>
              )}
            </>
          )}
        </div>
      )}

      {/* ── STEP 2: SUBJECTS ── */}
      {step === 'subject' && (
        <div className="qb-step-area">
          {loadingSubjects ? (
            <div className="qb-center-loader"><div className="spinner" /></div>
          ) : subjects.length === 0 ? (
            <div className="card empty-state">
              <div className="empty-state-icon">📭</div>
              <h3>No subjects found</h3>
              <p>This branch has no subjects yet.</p>
            </div>
          ) : (
            <div className="qb-cards-grid">
              {subjects.map((sub, i) => {
                const color = SUBJECT_COLORS[i % SUBJECT_COLORS.length];
                const isCommon = sub.isCommon;
                return (
                  <button
                    key={sub.id}
                    className="qb-subject-card"
                    onClick={() => handleSelectSubject(sub)}
                    style={{ '--sub-color': color }}
                  >
                    <div className="qb-subject-icon" style={{ background: `${color}20`, borderColor: `${color}40`, color }}>
                      {isCommon ? '★' : sub.name.charAt(0).toUpperCase()}
                    </div>
                    <div className="qb-subject-body">
                      <div className="qb-subject-name">{sub.name}</div>
                      <div className="qb-subject-meta">
                        <span className="qb-subject-code">{sub.code}</span>
                        {isCommon && <span className="qb-common-tag">Common</span>}
                      </div>
                      <div className="qb-subject-count">{sub._count?.questions || 0} questions</div>
                    </div>
                    <ChevronRight />
                    <div className="qb-card-glow" style={{ '--glow-color': color }} />
                  </button>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* ── STEP 3: YEARS ── */}
      {step === 'year' && (
        <div className="qb-step-area">
          {loadingYears ? (
            <div className="qb-center-loader"><div className="spinner" /></div>
          ) : years.length === 0 ? (
            <div className="card empty-state">
              <div className="empty-state-icon">📭</div>
              <h3>No questions yet</h3>
              <p>No questions have been added for {selectedSubject?.name} yet.</p>
            </div>
          ) : (
            <div className="qb-year-grid">
              {years.map((y) => (
                <button
                  key={y.year}
                  className="qb-year-card"
                  onClick={() => handleSelectYear(y.year)}
                >
                  <div className="qb-year-badge">GATE</div>
                  <div className="qb-year-value">{y.year}</div>
                  <div className="qb-year-count">{y.count} question{y.count !== 1 ? 's' : ''}</div>
                  <div className="qb-card-glow" />
                </button>
              ))}
            </div>
          )}
        </div>
      )}

      {/* ── STEP 4: QUESTIONS ── */}
      {step === 'questions' && (
        <div className="qb-step-area">
          {loadingQuestions ? (
            <div className="qb-center-loader"><div className="spinner" /></div>
          ) : questions.length === 0 ? (
            <div className="card empty-state">
              <div className="empty-state-icon">📭</div>
              <h3>No questions found</h3>
            </div>
          ) : (
            <>
              {questions.map((q, idx) => {
                const correctOptsList = q.correctOptions ? q.correctOptions.split(',') : [];
                return (
                  <div key={q.id} className="card question-card">
                    <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '8px', flexWrap: 'wrap', gap: '8px' }}>
                      <span className="question-number">Question {(page - 1) * 20 + idx + 1}</span>
                      <div style={{ display: 'flex', gap: '6px' }}>
                        <span className={`badge ${typeBadgeClass[q.questionType] || 'badge-info'}`}>{q.questionType || 'MCQ'}</span>
                        <span className="badge badge-info">{q.marks || 1}M</span>
                        {q.negativeMarks > 0 && <span className="badge badge-error">-{q.negativeMarks}</span>}
                        {q.negativeMarks === 0 && q.questionType !== 'MCQ' && <span className="badge badge-success">No -ve</span>}
                      </div>
                    </div>

                    <div className="question-meta">
                      <span className="question-tag">{q.subject.name}</span>
                      {q.subject.branch && <span className="question-tag">{q.subject.branch.code}</span>}
                      {q.subject.isCommon && <span className="question-tag" style={{ background: 'var(--warning)', color: '#000' }}>Common</span>}
                      <span className="question-tag">GATE {q.year}</span>
                    </div>

                    <div className="question-text">
                      {q.questionText && <FormattedText text={q.questionText} />}
                      {q.questionImageUrl && <div style={{ marginTop: '10px' }}><img src={parseImageUrl(q.questionImageUrl)} alt="Question" className="question-image" /></div>}
                    </div>

                    {(q.questionType === 'MCQ' || q.questionType === 'MSQ') && (
                      <div className="options-list">
                        {['A', 'B', 'C', 'D'].map((opt) => {
                          if (!q[`option${opt}`] && !q[`option${opt}ImageUrl`]) return null;
                          const isCorrect = q.questionType === 'MCQ' ? q.correctOption === opt : correctOptsList.includes(opt);
                          const revealed = shownAnswers.has(q.id);
                          return (
                            <div key={opt} className={`option-item ${revealed && isCorrect ? 'correct' : ''}`}>
                              <span className="option-letter">{opt}</span>
                              <span className="option-text">
                                <FormattedText text={q[`option${opt}`]} />
                                {q[`option${opt}ImageUrl`] && <div style={{ marginTop: '6px' }}><img src={parseImageUrl(q[`option${opt}ImageUrl`])} alt={`Option ${opt}`} /></div>}
                                {revealed && isCorrect && <span style={{ marginLeft: '8px', fontSize: '0.8rem', color: 'var(--success)', fontWeight: 600 }}>✓</span>}
                              </span>
                            </div>
                          );
                        })}
                      </div>
                    )}

                    {q.questionType === 'NAT' && shownAnswers.has(q.id) && (
                      <div className="card" style={{ padding: '16px', background: 'var(--success-bg)', border: '1px solid var(--success)' }}>
                        <strong style={{ color: 'var(--success)' }}>Answer: </strong>
                        <span style={{ fontWeight: 700, fontSize: '1.1rem' }}>{q.numericalAnswer}</span>
                        {q.numericalRangeLow !== q.numericalRangeHigh && (
                          <span style={{ color: 'var(--text-secondary)', marginLeft: '8px', fontSize: '0.9rem' }}>
                            (Range: {q.numericalRangeLow} – {q.numericalRangeHigh})
                          </span>
                        )}
                      </div>
                    )}

                    <button
                      onClick={() => toggleAnswer(q.id)}
                      style={{
                        marginTop: '12px', padding: '7px 16px', borderRadius: '8px', border: '1px solid var(--border-color)',
                        background: shownAnswers.has(q.id) ? 'var(--success-bg)' : 'var(--bg-secondary)',
                        color: shownAnswers.has(q.id) ? 'var(--success)' : 'var(--text-secondary)',
                        fontWeight: 600, fontSize: '0.82rem', cursor: 'pointer', transition: 'all 0.2s',
                      }}
                    >
                      {shownAnswers.has(q.id) ? '🙈 Hide Answer' : '👁 Show Answer'}
                    </button>

                    {shownAnswers.has(q.id) && q.explanation && (
                      <div className="explanation-box" style={{ marginTop: '8px' }}>
                        <strong>Explanation:</strong> <FormattedText text={q.explanation} />
                        {q.explanationImageUrl && <img src={parseImageUrl(q.explanationImageUrl)} alt="Explanation" style={{ maxWidth: '100%', marginTop: '8px', borderRadius: '8px' }} />}
                      </div>
                    )}
                  </div>
                );
              })}

              {pagination && pagination.totalPages > 1 && (
                <div className="pagination">
                  <button onClick={() => setPage((p) => Math.max(1, p - 1))} disabled={page === 1}>← Prev</button>
                  {Array.from({ length: Math.min(pagination.totalPages, 7) }, (_, i) => {
                    let pageNum;
                    if (pagination.totalPages <= 7) pageNum = i + 1;
                    else if (page <= 4) pageNum = i + 1;
                    else if (page >= pagination.totalPages - 3) pageNum = pagination.totalPages - 6 + i;
                    else pageNum = page - 3 + i;
                    return (
                      <button key={pageNum} className={page === pageNum ? 'active' : ''} onClick={() => setPage(pageNum)}>
                        {pageNum}
                      </button>
                    );
                  })}
                  <button onClick={() => setPage((p) => Math.min(pagination.totalPages, p + 1))} disabled={page === pagination.totalPages}>Next →</button>
                </div>
              )}
            </>
          )}
        </div>
      )}
    </div>
  );
}

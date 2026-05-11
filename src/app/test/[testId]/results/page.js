'use client';

import { useState, useEffect } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter, useParams } from 'next/navigation';
import Link from 'next/link';
import { parseImageUrl } from '@/lib/imageUtils';
import FormattedText from '@/components/FormattedText';

export default function ResultsPage() {
  const { testId } = useParams();
  const { data: session, status } = useSession();
  const router = useRouter();
  const [results, setResults] = useState(null);
  const [testInfo, setTestInfo] = useState(null);
  const [attemptInfo, setAttemptInfo] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [showFeedbackModal, setShowFeedbackModal] = useState(false);
  const [feedbackRating, setFeedbackRating] = useState(0);
  const [feedbackHover, setFeedbackHover] = useState(0);
  const [feedbackText, setFeedbackText] = useState('');
  const [feedbackSubmitting, setFeedbackSubmitting] = useState(false);

  useEffect(() => {
    if (status === 'unauthenticated') {
      router.push('/login');
      return;
    }
    if (status === 'authenticated') {
      fetchResults();
    }
  }, [status, testId]);

  const fetchResults = async () => {
    try {
      const res = await fetch(`/api/test/${testId}/results`);
      const data = await res.json();
      if (!res.ok) {
        setError(data.error || 'Failed to fetch results');
        setLoading(false);
        return;
      }
      setResults(data.results);
      setTestInfo(data.test);
      setAttemptInfo(data.attempt);
      setLoading(false);

      // Check if feedback was already submitted for this test to decide whether to show the modal
      const hasGivenFeedback = localStorage.getItem(`feedback_given_${testId}`);
      if (!hasGivenFeedback) {
        setTimeout(() => setShowFeedbackModal(true), 1500); // Show shortly after results load
      }
    } catch (err) {
      setError('Failed to load results');
      setLoading(false);
    }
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

  if (loading || status === 'loading') {
    return <div className="loading-spinner"><div className="spinner"></div></div>;
  }

  if (error) {
    return (
      <div className="container page-wrapper">
        <div className="card empty-state">
          <div className="empty-state-icon">❌</div>
          <h3>{error}</h3>
          <Link href="/" className="btn btn-primary" style={{ marginTop: '16px' }}>Go Home</Link>
        </div>
      </div>
    );
  }

  const correct = results.filter((r) => r.isCorrect).length;
  const incorrect = results.filter((r) => !r.isCorrect && (r.selectedOption || r.selectedOptions || r.userNumericalAnswer !== null)).length;
  const unanswered = results.filter((r) => !r.selectedOption && !r.selectedOptions && r.userNumericalAnswer === null).length;
  const marksObtained = results.reduce((sum, r) => sum + r.marksAwarded, 0);
  const negativeTotal = results.filter((r) => r.marksAwarded < 0).reduce((sum, r) => sum + r.marksAwarded, 0);

  const typeBadge = { MCQ: 'badge-info', MSQ: 'badge-warning', NAT: 'badge-success' };

  return (
    <div className="container page-wrapper">
      <div className="page-header">
        <h1 className="page-title">Test Results</h1>
        <p className="page-description">{testInfo.title} — by {testInfo.creatorName}</p>
      </div>

      {/* Summary Cards */}
      <div className="results-summary">
        <div className="card result-stat">
          <div className="score-circle">
            {attemptInfo.percentage}%
          </div>
          <div className="stat-label">Score</div>
        </div>
        <div className="card result-stat">
          <div className="stat-value">{Math.round(marksObtained * 100) / 100}/{attemptInfo.totalMarks}</div>
          <div className="stat-label">Marks</div>
        </div>
        <div className="card result-stat">
          <div className="stat-value" style={{ color: 'var(--success)' }}>{correct}</div>
          <div className="stat-label">Correct</div>
        </div>
        <div className="card result-stat">
          <div className="stat-value" style={{ color: 'var(--error)' }}>{incorrect}</div>
          <div className="stat-label">Incorrect</div>
        </div>
        <div className="card result-stat">
          <div className="stat-value" style={{ color: 'var(--text-muted)' }}>{unanswered}</div>
          <div className="stat-label">Unanswered</div>
        </div>
        {negativeTotal < 0 && (
          <div className="card result-stat">
            <div className="stat-value" style={{ color: 'var(--error)' }}>{Math.round(negativeTotal * 100) / 100}</div>
            <div className="stat-label">Negative Marks</div>
          </div>
        )}
      </div>

      <div style={{ marginBottom: '12px', color: 'var(--text-secondary)', fontSize: '0.9rem' }}>
        Submitted on {new Date(attemptInfo.submittedAt).toLocaleString('en-IN')}
      </div>

      {/* Detailed Review */}
      <div className="page-header" style={{ marginTop: '32px' }}>
        <h2 className="page-title" style={{ fontSize: '1.5rem' }}>Detailed Review</h2>
      </div>

      {results.map((r, idx) => {
        const correctOptsList = r.correctOptions ? r.correctOptions.split(',') : [];
        const selectedOptsList = r.selectedOptions ? r.selectedOptions.split(',') : [];

        return (
          <div key={r.questionId} className="card question-card">
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '8px', flexWrap: 'wrap', gap: '8px' }}>
              <div style={{ display: 'flex', gap: '8px', alignItems: 'center', flexWrap: 'wrap' }}>
                <span className="question-number">Question {idx + 1}</span>
                <span className={`badge ${typeBadge[r.questionType]}`}>{r.questionType}</span>
                <span className="badge badge-info">{r.marks}M</span>
              </div>
              <div style={{ display: 'flex', gap: '8px', alignItems: 'center' }}>
                <span className={`badge ${r.marksAwarded > 0 ? 'badge-success' : r.marksAwarded < 0 ? 'badge-error' : 'badge-warning'}`}>
                  {r.marksAwarded > 0 ? `+${r.marksAwarded}` : r.marksAwarded === 0 ? '0' : r.marksAwarded}
                </span>
                {r.isCorrect ? (
                  <span className="badge badge-success">✓ Correct</span>
                ) : (r.selectedOption || r.selectedOptions || r.userNumericalAnswer !== null) ? (
                  <span className="badge badge-error">✗ Wrong</span>
                ) : (
                  <span className="badge badge-warning">— Unanswered</span>
                )}
              </div>
            </div>

            <div className="question-meta">
              <span className="question-tag">{r.subject}</span>
            </div>

            <div className="question-text">
              {r.questionText && <FormattedText text={r.questionText} />}
              {r.questionImageUrl && (
                <div style={{ marginTop: '12px' }}>
                  <img src={parseImageUrl(r.questionImageUrl)} alt="Question" className="question-image" />
                </div>
              )}
            </div>

            {/* MCQ Review */}
            {r.questionType === 'MCQ' && (
              <div className="options-list">
                {['A', 'B', 'C', 'D'].map((opt) => {
                  if (!r[`option${opt}`] && !r[`option${opt}ImageUrl`]) return null;
                  let className = 'option-item';
                  if (opt === r.correctOption) className += ' correct';
                  else if (opt === r.selectedOption && opt !== r.correctOption) className += ' incorrect';

                  return (
                    <div key={opt} className={className}>
                      <span className="option-letter">{opt}</span>
                      <span className="option-text">
                        <FormattedText text={r[`option${opt}`]} />
                        {r[`option${opt}ImageUrl`] && <img src={parseImageUrl(r[`option${opt}ImageUrl`])} alt={`Option ${opt}`} />}
                        {opt === r.correctOption && (
                          <span style={{ marginLeft: '8px', fontSize: '0.8rem', color: 'var(--success)', fontWeight: 600 }}>← Correct</span>
                        )}
                        {opt === r.selectedOption && opt !== r.correctOption && (
                          <span style={{ marginLeft: '8px', fontSize: '0.8rem', color: 'var(--error)', fontWeight: 600 }}>← Your Answer</span>
                        )}
                      </span>
                    </div>
                  );
                })}
              </div>
            )}

            {/* MSQ Review */}
            {r.questionType === 'MSQ' && (
              <div className="options-list">
                {['A', 'B', 'C', 'D'].map((opt) => {
                  if (!r[`option${opt}`] && !r[`option${opt}ImageUrl`]) return null;
                  const isCorrectOpt = correctOptsList.includes(opt);
                  const isSelected = selectedOptsList.includes(opt);
                  let className = 'option-item';
                  if (isCorrectOpt) className += ' correct';
                  else if (isSelected && !isCorrectOpt) className += ' incorrect';

                  return (
                    <div key={opt} className={className}>
                      <span className="option-letter">{opt}</span>
                      <span className="option-text">
                        <FormattedText text={r[`option${opt}`]} />
                        {r[`option${opt}ImageUrl`] && <img src={parseImageUrl(r[`option${opt}ImageUrl`])} alt={`Option ${opt}`} />}
                        {isCorrectOpt && (
                          <span style={{ marginLeft: '8px', fontSize: '0.8rem', color: 'var(--success)', fontWeight: 600 }}>← Correct</span>
                        )}
                        {isSelected && !isCorrectOpt && (
                          <span style={{ marginLeft: '8px', fontSize: '0.8rem', color: 'var(--error)', fontWeight: 600 }}>← Your Pick</span>
                        )}
                        {isSelected && isCorrectOpt && (
                          <span style={{ marginLeft: '8px', fontSize: '0.8rem', color: 'var(--success)', fontWeight: 600 }}> ✓ You selected</span>
                        )}
                      </span>
                    </div>
                  );
                })}
              </div>
            )}

            {/* NAT Review */}
            {r.questionType === 'NAT' && (
              <div style={{ marginTop: '12px' }}>
                <div style={{ display: 'flex', gap: '24px', flexWrap: 'wrap' }}>
                  <div className="card" style={{ padding: '16px', flex: 1, minWidth: '150px' }}>
                    <div style={{ fontSize: '0.8rem', color: 'var(--text-muted)', marginBottom: '4px' }}>Correct Answer</div>
                    <div style={{ fontSize: '1.3rem', fontWeight: 700, color: 'var(--success)' }}>
                      {r.numericalAnswer}
                      {r.numericalRangeLow !== r.numericalRangeHigh && (
                        <span style={{ fontSize: '0.85rem', fontWeight: 400, color: 'var(--text-secondary)' }}>
                          {' '}(Range: {r.numericalRangeLow} – {r.numericalRangeHigh})
                        </span>
                      )}
                    </div>
                  </div>
                  <div className="card" style={{ padding: '16px', flex: 1, minWidth: '150px' }}>
                    <div style={{ fontSize: '0.8rem', color: 'var(--text-muted)', marginBottom: '4px' }}>Your Answer</div>
                    <div style={{
                      fontSize: '1.3rem', fontWeight: 700,
                      color: r.userNumericalAnswer !== null ? (r.isCorrect ? 'var(--success)' : 'var(--error)') : 'var(--text-muted)'
                    }}>
                      {r.userNumericalAnswer !== null ? r.userNumericalAnswer : 'Not answered'}
                    </div>
                  </div>
                </div>
              </div>
            )}

            {r.explanation && (
              <div className="explanation-box">
                <strong>Explanation:</strong> <FormattedText text={r.explanation} />
                {r.explanationImageUrl && (
                  <img src={parseImageUrl(r.explanationImageUrl)} alt="Explanation" style={{ maxWidth: '100%', marginTop: '8px', borderRadius: '8px' }} />
                )}
              </div>
            )}
          </div>
        );
      })}

      <div style={{ textAlign: 'center', marginTop: '32px', paddingBottom: '32px' }}>
        <Link href="/" className="btn btn-secondary" style={{ marginRight: '12px' }}>Home</Link>
        <Link href="/profile" className="btn btn-primary">View Profile</Link>
      </div>

      {/* FEEDBACK MODAL OVERLAY */}
      {showFeedbackModal && (
        <div style={{ position: 'fixed', top: 0, left: 0, width: '100%', height: '100%', background: 'rgba(0,0,0,0.7)', backdropFilter: 'blur(5px)', zIndex: 10000, display: 'flex', alignItems: 'center', justifyContent: 'center', padding: '20px' }}>
          <div className="card" style={{ maxWidth: '450px', width: '100%', background: 'var(--bg-secondary)', border: '1px solid var(--border-color)' }}>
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

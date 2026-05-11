'use client';

import { useState, useEffect, useRef } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter } from 'next/navigation';
import RichTextEditor from '@/components/RichTextEditor';

const defaultForm = {
  branchId: '',
  subjectId: '',
  year: '',
  questionType: 'MCQ',
  marks: '1',
  questionText: '',
  questionImageUrl: '',
  optionA: '', optionAImageUrl: '',
  optionB: '', optionBImageUrl: '',
  optionC: '', optionCImageUrl: '',
  optionD: '', optionDImageUrl: '',
  correctOption: '',
  correctOptions: [],
  numericalAnswer: '',
  numericalRangeLow: '',
  numericalRangeHigh: '',
  explanation: '',
  explanationImageUrl: '',
};

function getNegativeMarks(type, marks) {
  if (type !== 'MCQ') return 0;
  return marks === '2' ? 0.67 : 0.33;
}

export default function AdminQuestionsPage() {
  const { data: session, status } = useSession();
  const router = useRouter();
  
  // Tab state
  const [activeTab, setActiveTab] = useState('manual');

  // Manual Enter Form states
  const [branches, setBranches] = useState([]);
  const [subjects, setSubjects] = useState([]);
  const [form, setForm] = useState(defaultForm);
  const [editingId, setEditingId] = useState(null);
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState({ text: '', type: '' });
  const [recentQuestions, setRecentQuestions] = useState([]);

  // PDF Bulk Upload states
  const fileInputRef = useRef(null);
  const [pdfFile, setPdfFile] = useState(null);
  const [pdfLoading, setPdfLoading] = useState(false);
  const [pdfMessage, setPdfMessage] = useState({ text: '', type: '' });
  
  // Global defaults for Bulk Upload
  const [bulkDefaults, setBulkDefaults] = useState({
     branchId: '',
     subjectId: '',
     year: new Date().getFullYear().toString(),
     questionType: 'MCQ',
     marks: '1'
  });
  const [parsedChunks, setParsedChunks] = useState([]);

  // Subject Management States
  const [subjectForm, setSubjectForm] = useState({ name: '', code: '', branchId: '', isCommon: false });
  const [subjectSaving, setSubjectSaving] = useState(false);
  const [subjectMsg, setSubjectMsg] = useState({ text: '', type: '' });

  const isAdmin = session?.user?.role === 'ADMIN';

  useEffect(() => {
    if (status === 'unauthenticated') router.push('/login?callbackUrl=/admin/questions');
    if (status === 'authenticated' && !isAdmin) {
      // Non-admin user — don't load admin data
      return;
    }
    if (status === 'authenticated' && isAdmin) {
      fetchBranches();
      fetchRecent();
    }
  }, [status, router, isAdmin]);

  useEffect(() => {
    if (form.branchId) fetchSubjects(form.branchId);
    else fetchAllSubjects();
  }, [form.branchId]);
  
  useEffect(() => {
    if (bulkDefaults.branchId) fetchSubjects(bulkDefaults.branchId);
    else fetchAllSubjects();
  }, [bulkDefaults.branchId]);

  useEffect(() => {
    if (subjectForm.branchId) fetchSubjects(subjectForm.branchId);
    else fetchAllSubjects();
  }, [subjectForm.branchId]);

  const fetchBranches = async () => {
    const res = await fetch('/api/branches');
    const data = await res.json();
    if (res.ok) setBranches(data.branches);
  };

  const fetchSubjects = async (branchId) => {
    const res = await fetch(`/api/subjects?branchId=${branchId}`);
    const data = await res.json();
    if (res.ok) setSubjects(data.subjects);
  };

  const fetchAllSubjects = async () => {
    const res = await fetch('/api/subjects');
    const data = await res.json();
    if (res.ok) setSubjects(data.subjects);
  };

  const handleAddSubject = async (e) => {
    e.preventDefault();
    setSubjectSaving(true);
    setSubjectMsg({ text: '', type: '' });
    try {
      const res = await fetch('/api/subjects', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(subjectForm)
      });
      const data = await res.json();
      if (res.ok) {
        setSubjectMsg({ text: `✅ Subject added!`, type: 'success' });
        setSubjectForm({ ...subjectForm, name: '', code: '', isCommon: false });
        if (subjectForm.branchId) fetchSubjects(subjectForm.branchId);
        else fetchAllSubjects();
      } else {
        setSubjectMsg({ text: `❌ ${data.error}`, type: 'error' });
      }
    } catch (err) {
      setSubjectMsg({ text: '❌ Failed to add subject', type: 'error' });
    } finally {
      setSubjectSaving(false);
    }
  };

  const handleDeleteSubject = async (id) => {
    if (!confirm('Are you sure you want to delete this subject?')) return;
    try {
      const res = await fetch(`/api/subjects?id=${id}`, { method: 'DELETE' });
      const data = await res.json();
      if (res.ok) {
        setSubjectMsg({ text: '🗑️ Subject deleted', type: 'success' });
        if (subjectForm.branchId) fetchSubjects(subjectForm.branchId);
        else fetchAllSubjects();
      } else {
        setSubjectMsg({ text: `❌ ${data.error}`, type: 'error' });
      }
    } catch (err) {
      setSubjectMsg({ text: '❌ Failed to delete subject', type: 'error' });
    }
  };

  const fetchRecent = async () => {
    const res = await fetch('/api/questions?limit=10&page=1&sort=recent');
    const data = await res.json();
    if (res.ok) setRecentQuestions(data.questions);
  };

  const toggleCorrectOption = (opt) => {
    const c = form.correctOptions;
    setForm({ ...form, correctOptions: c.includes(opt) ? c.filter(o => o !== opt) : [...c, opt].sort() });
  };

  const handleManualSubmit = async (e) => {
    e.preventDefault();
    await saveQuestion(form, (msg, type) => setMessage({ text: msg, type }), () => {
      setForm({
        ...defaultForm,
        branchId: form.branchId,
        subjectId: form.subjectId,
        year: form.year,
        questionType: form.questionType,
        marks: form.marks,
      });
      setEditingId(null);
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });
  };

  const handleEditQuestion = (q) => {
    setActiveTab('manual');
    setEditingId(q.id);
    setForm({
      ...defaultForm,
      branchId: q.subject?.branchId ? q.subject.branchId.toString() : '',
      subjectId: q.subjectId ? q.subjectId.toString() : '',
      year: q.year ? q.year.toString() : '',
      questionType: q.questionType || 'MCQ',
      marks: q.marks ? q.marks.toString() : '1',
      questionText: q.questionText || '',
      questionImageUrl: q.questionImageUrl || '',
      optionA: q.optionA || '', optionAImageUrl: q.optionAImageUrl || '',
      optionB: q.optionB || '', optionBImageUrl: q.optionBImageUrl || '',
      optionC: q.optionC || '', optionCImageUrl: q.optionCImageUrl || '',
      optionD: q.optionD || '', optionDImageUrl: q.optionDImageUrl || '',
      correctOption: q.correctOption || '',
      correctOptions: q.correctOptions ? q.correctOptions.split(',') : [],
      numericalAnswer: q.numericalAnswer != null ? q.numericalAnswer.toString() : '',
      numericalRangeLow: q.numericalRangeLow != null ? q.numericalRangeLow.toString() : '',
      numericalRangeHigh: q.numericalRangeHigh != null ? q.numericalRangeHigh.toString() : '',
      explanation: q.explanation || '',
      explanationImageUrl: q.explanationImageUrl || '',
    });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const saveQuestion = async (payloadBase, notifyFn, onSuccess) => {
    setSaving(true);
    notifyFn('', '');

    try {
      const negativeMarks = getNegativeMarks(payloadBase.questionType, payloadBase.marks);
      const payload = {
        ...payloadBase,
        negativeMarks,
        correctOptions: payloadBase.questionType === 'MSQ' ? payloadBase.correctOptions.join(',') : undefined,
      };

      const method = editingId && payloadBase === form ? 'PUT' : 'POST';
      if (editingId && payloadBase === form) payload.id = editingId;

      const res = await fetch('/api/admin/questions', {
        method,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload),
      });
      const data = await res.json();

      if (res.ok) {
        notifyFn(`✅ Question ${editingId && payloadBase === form ? 'updated' : 'added'}! (ID: ${data.question.id})`, 'success');
        fetchRecent();
        if (onSuccess) onSuccess(data.question);
      } else {
        notifyFn(`❌ ${data.error}`, 'error');
      }
    } catch (err) {
      notifyFn(`❌ Failed to ${editingId && payloadBase === form ? 'update' : 'save'} question`, 'error');
    } finally {
      setSaving(false);
    }
  };

  const deleteQuestionDb = async (id) => {
    if (!confirm('Delete this question from Database?')) return;
    const res = await fetch(`/api/admin/questions?id=${id}`, { method: 'DELETE' });
    if (res.ok) {
      setMessage({ text: '🗑️ Question deleted', type: 'success' });
      fetchRecent();
    }
  };

  const handlePdfUpload = async (e) => {
    e.preventDefault();
    if (!pdfFile) return;

    setPdfLoading(true);
    setPdfMessage({ text: '', type: '' });
    setParsedChunks([]);

    const formData = new FormData();
    formData.append('file', pdfFile);

    try {
      const res = await fetch('/api/admin/parse-pdf', {
        method: 'POST',
        body: formData,
      });

      const data = await res.json();

      if (res.ok) {
        setPdfMessage({ text: `✅ ${data.message}`, type: 'success' });
        // Map chunks to inline state
        const initializedChunks = data.chunks.map(chunk => ({
          ...chunk,
          completed: false,
          isSaving: false,
          errorMsg: '',
          successMsg: '',
          // local form state overrides global defaults if changed
          localState: {
             questionText: chunk.questionText || chunk.rawText || '',
             optionA: chunk.optionA || '',
             optionB: chunk.optionB || '',
             optionC: chunk.optionC || '',
             optionD: chunk.optionD || '',
             correctOption: '',
             correctOptions: [],
             numericalAnswer: '',
             numericalRangeLow: '',
             numericalRangeHigh: '',
             explanation: '',
          }
        }));
        setParsedChunks(initializedChunks);
      } else {
        setPdfMessage({ text: `❌ ${data.error}`, type: 'error' });
      }
    } catch (err) {
      setPdfMessage({ text: '❌ Failed to upload PDF', type: 'error' });
    } finally {
      setPdfLoading(false);
    }
  };

  const removeChunk = (id) => {
     setParsedChunks(prev => prev.filter(c => c.id !== id));
  };
  
  const updateChunkLocalState = (id, updates) => {
     setParsedChunks(prev => prev.map(c => c.id === id ? { ...c, localState: { ...c.localState, ...updates } } : c));
  };

  const toggleChunkCorrectOption = (id, opt) => {
     setParsedChunks(prev => prev.map(c => {
        if (c.id !== id) return c;
        const currentArr = c.localState.correctOptions;
        const newArr = currentArr.includes(opt) ? currentArr.filter(o => o !== opt) : [...currentArr, opt].sort();
        return { ...c, localState: { ...c.localState, correctOptions: newArr } };
     }));
  };

  const submitChunk = async (chunk) => {
     if (!bulkDefaults.branchId || !bulkDefaults.subjectId) {
         setParsedChunks(prev => prev.map(c => c.id === chunk.id ? { ...c, errorMsg: 'Branch and Subject are required' } : c));
         return;
     }

     setParsedChunks(prev => prev.map(c => c.id === chunk.id ? { ...c, isSaving: true, errorMsg: '', successMsg: '' } : c));

     await saveQuestion({
        ...bulkDefaults, // apply global marks, year, branch, subject, questionType
        ...chunk.localState // apply local text and options
     }, (msg, type) => {
        setParsedChunks(prev => prev.map(c => {
            if (c.id !== chunk.id) return c;
            return type === 'success' 
              ? { ...c, successMsg: msg, errorMsg: '', completed: true, isSaving: false }
              : { ...c, errorMsg: msg, successMsg: '', isSaving: false };
        }));
     }, () => {});
  };

  if (status === 'loading') {
    return <div className="loading-spinner"><div className="spinner"></div></div>;
  }

  if (status === 'authenticated' && !isAdmin) {
    return (
      <div className="container page-wrapper">
        <div className="card empty-state" style={{ textAlign: 'center', padding: '60px 24px' }}>
          <div className="empty-state-icon" style={{ fontSize: '3rem' }}>🔒</div>
          <h2 style={{ fontFamily: 'Outfit, sans-serif', marginBottom: '8px' }}>Access Denied</h2>
          <p style={{ color: 'var(--text-secondary)' }}>You need administrator privileges to access this page.</p>
          <button className="btn btn-primary" style={{ marginTop: '20px' }} onClick={() => router.push('/')}>Go Home</button>
        </div>
      </div>
    );
  }

  const negMarks = getNegativeMarks(form.questionType, form.marks);

  return (
    <div className="container page-wrapper">
      <div className="page-header">
        <h1 className="page-title">📝 Admin Console</h1>
        <p className="page-description">Add GATE Previous Year Questions manually or via bulk PDF upload</p>
      </div>

      {/* TABS */}
      <div style={{ display: 'flex', gap: '8px', marginBottom: '24px', borderBottom: '1px solid var(--border-color)', paddingBottom: '16px', flexWrap: 'wrap' }}>
        <button 
          onClick={() => setActiveTab('manual')} 
          className={`btn ${activeTab === 'manual' ? 'btn-primary' : 'btn-secondary'}`}
        >
          ✍️ Manual Entry
        </button>
        <button 
          onClick={() => setActiveTab('bulk')} 
          className={`btn ${activeTab === 'bulk' ? 'btn-primary' : 'btn-secondary'}`}
        >
          📄 Bulk PDF Upload
        </button>
        <button 
          onClick={() => setActiveTab('subjects')} 
          className={`btn ${activeTab === 'subjects' ? 'btn-primary' : 'btn-secondary'}`}
        >
          📚 Manage Subjects
        </button>
      </div>

      {/* MANUAL ENTRY TAB */}
      {activeTab === 'manual' && (
        <div className="fade-in">
          {message.text && (
            <div className="card" style={{
              padding: '16px', marginBottom: '24px',
              borderLeft: `4px solid ${message.type === 'success' ? 'var(--success)' : 'var(--error)'}`,
              fontSize: '0.95rem',
            }}>
              {message.text}
            </div>
          )}

          <form onSubmit={handleManualSubmit}>
            <div className="card" style={{ marginBottom: '24px' }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '20px' }}>
                 <h3 style={{ fontFamily: 'Outfit, sans-serif', fontSize: '1.2rem', margin: 0 }}>Question Details</h3>
              </div>

              <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: '16px', marginBottom: '20px' }}>
                <div className="form-group">
                  <label className="form-label">Branch</label>
                  <select className="form-select" value={form.branchId} onChange={(e) => setForm({ ...form, branchId: e.target.value, subjectId: '' })}>
                    <option value="">Select Branch</option>
                    {branches.map((b) => <option key={b.id} value={b.id}>{b.name} ({b.code})</option>)}
                  </select>
                </div>

                <div className="form-group">
                  <label className="form-label">Subject *</label>
                  <select className="form-select" value={form.subjectId} onChange={(e) => setForm({ ...form, subjectId: e.target.value })} required>
                    <option value="">Select Subject</option>
                    {subjects.map((s) => (
                      <option key={s.id} value={s.id}>{s.name}{s.isCommon ? ' ★' : ''}</option>
                    ))}
                  </select>
                </div>

                <div className="form-group">
                  <label className="form-label">Question Type *</label>
                  <select className="form-select" value={form.questionType} onChange={(e) => setForm({ ...form, questionType: e.target.value })}>
                    <option value="MCQ">MCQ (Single Correct)</option>
                    <option value="MSQ">MSQ (Multi Select)</option>
                    <option value="NAT">NAT (Numerical)</option>
                  </select>
                </div>

                <div className="form-group">
                  <label className="form-label">Year *</label>
                  <input
                    type="number"
                    className="form-input"
                    placeholder="e.g. 2023"
                    value={form.year}
                    onChange={(e) => setForm({ ...form, year: e.target.value })}
                    min="1990"
                    required
                  />
                </div>

                <div className="form-group">
                  <label className="form-label">Marks *</label>
                  <select className="form-select" value={form.marks} onChange={(e) => setForm({ ...form, marks: e.target.value })}>
                    <option value="1">1 Mark</option>
                    <option value="2">2 Marks</option>
                  </select>
                </div>
              </div>

              {/* Auto negative marking display */}
              <div style={{
                padding: '10px 16px', borderRadius: '8px', marginBottom: '16px',
                background: 'rgba(99, 102, 241, 0.05)', border: '1px solid var(--border-color)',
                fontSize: '0.85rem', color: 'var(--text-secondary)',
              }}>
                Negative Marking: <strong style={{ color: negMarks > 0 ? 'var(--error)' : 'var(--success)' }}>
                  {negMarks > 0 ? `-${negMarks}` : 'None'}
                </strong>
                {form.questionType === 'MCQ' && <span> (auto: -{form.marks === '2' ? '2/3' : '1/3'} for wrong MCQ)</span>}
                {form.questionType !== 'MCQ' && <span> (MSQ/NAT have no negative marking)</span>}
              </div>

              <div className="form-group" style={{ marginBottom: '16px' }}>
                <label className="form-label">Question Text *</label>
                <RichTextEditor
                  className="form-input"
                  rows={4}
                  placeholder="Enter the question text..."
                  value={form.questionText}
                  onChange={(e) => setForm({ ...form, questionText: e.target.value })}
                  style={{ resize: 'vertical' }}
                  required
                />
              </div>

              <div className="form-group" style={{ marginBottom: '20px' }}>
                <label className="form-label">Question Image URL (optional)</label>
                <input type="text" className="form-input" placeholder="/uploads/img.png or https://..." value={form.questionImageUrl} onChange={(e) => setForm({ ...form, questionImageUrl: e.target.value })} />
              </div>
            </div>

            {/* Options (MCQ/MSQ) */}
            {(form.questionType === 'MCQ' || form.questionType === 'MSQ') && (
              <div className="card" style={{ marginBottom: '24px' }}>
                <h3 style={{ fontFamily: 'Outfit, sans-serif', marginBottom: '20px', fontSize: '1.2rem' }}>
                  Options {form.questionType === 'MSQ' && <span style={{ fontSize: '0.85rem', color: 'var(--warning)', fontWeight: 400 }}>(select all correct)</span>}
                </h3>
                {['A', 'B', 'C', 'D'].map((opt) => (
                  <div key={opt} style={{ display: 'flex', gap: '12px', alignItems: 'flex-start', marginBottom: '16px' }}>
                    {form.questionType === 'MCQ' ? (
                      <label style={{ display: 'flex', alignItems: 'center', gap: '6px', cursor: 'pointer', minWidth: '70px', paddingTop: '8px' }}>
                        <input type="radio" name="correctOption" checked={form.correctOption === opt} onChange={() => setForm({ ...form, correctOption: opt })} style={{ accentColor: 'var(--accent-primary)' }} />
                        <span className="option-letter" style={{ margin: 0 }}>{opt}</span>
                      </label>
                    ) : (
                      <label style={{ display: 'flex', alignItems: 'center', gap: '6px', cursor: 'pointer', minWidth: '70px', paddingTop: '8px' }}>
                        <input type="checkbox" checked={form.correctOptions.includes(opt)} onChange={() => toggleCorrectOption(opt)} style={{ accentColor: 'var(--accent-primary)', width: '18px', height: '18px' }} />
                        <span className="option-letter" style={{ margin: 0 }}>{opt}</span>
                      </label>
                    )}
                    <div style={{ flex: 1, display: 'flex', flexDirection: 'column', gap: '4px' }}>
                      <RichTextEditor className="form-input" rows={2} placeholder={`Option ${opt} text`} value={form[`option${opt}`]} onChange={(e) => setForm({ ...form, [`option${opt}`]: e.target.value })} style={{ resize: 'vertical' }} />
                      <input type="text" className="form-input" placeholder={`Image URL (optional)`} value={form[`option${opt}ImageUrl`]} onChange={(e) => setForm({ ...form, [`option${opt}ImageUrl`]: e.target.value })} style={{ fontSize: '0.8rem' }} />
                    </div>
                  </div>
                ))}
              </div>
            )}

            {/* NAT */}
            {form.questionType === 'NAT' && (
              <div className="card" style={{ marginBottom: '24px' }}>
                <h3 style={{ fontFamily: 'Outfit, sans-serif', marginBottom: '20px', fontSize: '1.2rem' }}>Numerical Answer</h3>
                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: '16px' }}>
                  <div className="form-group">
                    <label className="form-label">Exact Answer *</label>
                    <input type="number" step="any" className="form-input" placeholder="e.g. 15" value={form.numericalAnswer} onChange={(e) => setForm({ ...form, numericalAnswer: e.target.value })} required />
                  </div>
                  <div className="form-group">
                    <label className="form-label">Range Low</label>
                    <input type="number" step="any" className="form-input" placeholder="Lower bound" value={form.numericalRangeLow} onChange={(e) => setForm({ ...form, numericalRangeLow: e.target.value })} />
                  </div>
                  <div className="form-group">
                    <label className="form-label">Range High</label>
                    <input type="number" step="any" className="form-input" placeholder="Upper bound" value={form.numericalRangeHigh} onChange={(e) => setForm({ ...form, numericalRangeHigh: e.target.value })} />
                  </div>
                </div>
              </div>
            )}

            {/* Explanation */}
            <div className="card" style={{ marginBottom: '24px' }}>
              <h3 style={{ fontFamily: 'Outfit, sans-serif', marginBottom: '20px', fontSize: '1.2rem' }}>Explanation (optional)</h3>
              <RichTextEditor className="form-input" rows={3} placeholder="Explain the answer..." value={form.explanation} onChange={(e) => setForm({ ...form, explanation: e.target.value })} style={{ resize: 'vertical', marginBottom: '8px' }} />
              <input type="text" className="form-input" placeholder="Explanation image URL (optional)" value={form.explanationImageUrl} onChange={(e) => setForm({ ...form, explanationImageUrl: e.target.value })} />
            </div>

            <div style={{ display: 'flex', gap: '12px', marginBottom: '40px' }}>
              <button type="submit" className="btn btn-primary" disabled={saving} style={{ minWidth: '180px' }}>
                {saving ? 'Saving...' : editingId ? '✅ Update Question' : '✅ Save Question'}
              </button>
              <button type="button" className="btn btn-secondary" onClick={() => {
                setForm({ ...defaultForm, branchId: form.branchId, year: form.year });
                setEditingId(null);
                setMessage({ text: '', type: '' });
              }}>
                Cancel / Clear
              </button>
            </div>
          </form>
        </div>
      )}

      {/* MANAGE SUBJECTS TAB */}
      {activeTab === 'subjects' && (
        <div className="fade-in">
          {subjectMsg.text && (
            <div className="card" style={{
              padding: '16px', marginBottom: '24px',
              borderLeft: `4px solid ${subjectMsg.type === 'success' ? 'var(--success)' : 'var(--error)'}`,
              fontSize: '0.95rem',
            }}>
              {subjectMsg.text}
            </div>
          )}

          <div className="card" style={{ marginBottom: '24px' }}>
            <h3 style={{ fontFamily: 'Outfit, sans-serif', fontSize: '1.2rem', marginBottom: '20px' }}>Add New Subject</h3>
            <form onSubmit={handleAddSubject}>
              <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: '16px', marginBottom: '20px' }}>
                <div className="form-group">
                  <label className="form-label">Branch (Optional if Common)</label>
                  <select className="form-select" value={subjectForm.branchId} onChange={(e) => setSubjectForm({ ...subjectForm, branchId: e.target.value })}>
                    <option value="">All Branches</option>
                    {branches.map(b => (
                      <option key={b.id} value={b.id}>{b.name} ({b.code})</option>
                    ))}
                  </select>
                </div>
                <div className="form-group">
                  <label className="form-label">Subject Name *</label>
                  <input type="text" className="form-input" placeholder="e.g. Theory of Computation" value={subjectForm.name} onChange={(e) => setSubjectForm({ ...subjectForm, name: e.target.value })} required />
                </div>
                <div className="form-group">
                  <label className="form-label">Subject Code *</label>
                  <input type="text" className="form-input" placeholder="e.g. TOC" value={subjectForm.code} onChange={(e) => setSubjectForm({ ...subjectForm, code: e.target.value })} required />
                </div>
                <div className="form-group" style={{ display: 'flex', alignItems: 'center', paddingTop: '28px' }}>
                  <label style={{ display: 'flex', alignItems: 'center', gap: '8px', cursor: 'pointer' }}>
                    <input type="checkbox" checked={subjectForm.isCommon} onChange={(e) => setSubjectForm({ ...subjectForm, isCommon: e.target.checked })} style={{ width: '18px', height: '18px', accentColor: 'var(--accent-primary)' }} />
                    Is Common (e.g. Aptitude)
                  </label>
                </div>
              </div>
              <button type="submit" className="btn btn-primary" disabled={subjectSaving}>
                {subjectSaving ? 'Adding...' : '➕ Add Subject'}
              </button>
            </form>
          </div>

          <div className="card">
            <h3 style={{ fontFamily: 'Outfit, sans-serif', fontSize: '1.2rem', marginBottom: '20px' }}>Existing Subjects {subjectForm.branchId && '(Filtered by Branch)'}</h3>
            {subjects.length === 0 ? (
              <p style={{ color: 'var(--text-secondary)' }}>No subjects found.</p>
            ) : (
              <div style={{ display: 'grid', gap: '12px' }}>
                {subjects.map(sub => (
                  <div key={sub.id} style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', padding: '12px 16px', border: '1px solid var(--border-color)', borderRadius: '8px', background: 'var(--card-bg)' }}>
                    <div>
                      <strong style={{ display: 'block', fontSize: '1.05rem', color: 'var(--text-primary)' }}>{sub.name} <span style={{ color: 'var(--text-secondary)', fontSize: '0.9rem', fontWeight: 'normal' }}>({sub.code})</span> {sub.isCommon && '★'}</strong>
                      <span style={{ fontSize: '0.85rem', color: 'var(--text-secondary)' }}>Branch: {sub.branch ? sub.branch.code : 'Common'} • Questions: {sub._count?.questions || 0}</span>
                    </div>
                    <button type="button" className="btn btn-secondary btn-sm" onClick={(e) => { e.preventDefault(); handleDeleteSubject(sub.id); }} style={{ padding: '6px 12px', color: 'var(--error)' }}>
                      🗑 Delete
                    </button>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      )}

      {/* BULK UPLOAD TAB */}
      {activeTab === 'bulk' && (
        <div className="fade-in">
          <div className="card" style={{ marginBottom: '24px' }}>
            <h3 style={{ fontFamily: 'Outfit, sans-serif', marginBottom: '16px', fontSize: '1.2rem' }}>Upload PDF</h3>
            
            <form onSubmit={handlePdfUpload} style={{ display: 'flex', gap: '12px', alignItems: 'center', flexWrap: 'wrap' }}>
              <input 
                type="file" 
                accept=".pdf,application/pdf"
                ref={fileInputRef}
                onChange={(e) => setPdfFile(e.target.files[0])}
                className="form-input"
                style={{ flex: 1, cursor: 'pointer', padding: '10px' }}
                required
              />
              <button type="submit" className="btn btn-primary" disabled={pdfLoading || !pdfFile}>
                {pdfLoading ? 'Extracting Text...' : '🚀 Extract PDF'}
              </button>
            </form>

            {pdfMessage.text && (
              <div style={{
                marginTop: '16px', padding: '12px', borderRadius: '8px',
                borderLeft: `4px solid ${pdfMessage.type === 'success' ? 'var(--success)' : 'var(--error)'}`,
                background: pdfMessage.type === 'success' ? 'var(--success-bg)' : 'var(--error-bg)',
                fontSize: '0.9rem', color: pdfMessage.type === 'success' ? 'var(--success)' : 'var(--error)'
              }}>
                {pdfMessage.text}
              </div>
            )}
          </div>

          {parsedChunks.length > 0 && (
            <div>
              {/* GLOBAL DEFAULTS BAR */}
              <div className="card" style={{ marginBottom: '24px', background: 'rgba(99, 102, 241, 0.05)', border: '1px solid var(--accent-primary)' }}>
                 <h4 style={{ margin: '0 0 16px', fontFamily: 'Outfit, sans-serif', color: 'var(--accent-primary)' }}>Global Settings for Chunks</h4>
                 <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(140px, 1fr))', gap: '12px' }}>
                    <div>
                      <label className="form-label" style={{ fontSize: '0.8rem' }}>Branch *</label>
                      <select className="form-select" style={{ padding: '6px' }} value={bulkDefaults.branchId} onChange={(e) => setBulkDefaults({ ...bulkDefaults, branchId: e.target.value, subjectId: '' })}>
                        <option value="">Select...</option>
                        {branches.map(b => <option key={b.id} value={b.id}>{b.code}</option>)}
                      </select>
                    </div>
                    <div>
                      <label className="form-label" style={{ fontSize: '0.8rem' }}>Subject *</label>
                      <select className="form-select" style={{ padding: '6px' }} value={bulkDefaults.subjectId} onChange={(e) => setBulkDefaults({ ...bulkDefaults, subjectId: e.target.value })}>
                        <option value="">Select...</option>
                        {subjects.map(s => <option key={s.id} value={s.id}>{s.name}</option>)}
                      </select>
                    </div>
                    <div>
                      <label className="form-label" style={{ fontSize: '0.8rem' }}>Year *</label>
                      <input className="form-input" style={{ padding: '6px' }} type="number" value={bulkDefaults.year} onChange={(e) => setBulkDefaults({ ...bulkDefaults, year: e.target.value })} />
                    </div>
                    <div>
                      <label className="form-label" style={{ fontSize: '0.8rem' }}>Type *</label>
                      <select className="form-select" style={{ padding: '6px' }} value={bulkDefaults.questionType} onChange={(e) => setBulkDefaults({ ...bulkDefaults, questionType: e.target.value })}>
                        <option value="MCQ">MCQ</option>
                        <option value="MSQ">MSQ</option>
                        <option value="NAT">NAT</option>
                      </select>
                    </div>
                    <div>
                      <label className="form-label" style={{ fontSize: '0.8rem' }}>Marks *</label>
                      <select className="form-select" style={{ padding: '6px' }} value={bulkDefaults.marks} onChange={(e) => setBulkDefaults({ ...bulkDefaults, marks: e.target.value })}>
                        <option value="1">1M</option>
                        <option value="2">2M</option>
                      </select>
                    </div>
                 </div>
              </div>

              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '16px' }}>
                <h3 style={{ fontFamily: 'Outfit, sans-serif', fontSize: '1.3rem', margin: 0 }}>Extracted Chunks</h3>
                <span className="badge badge-info">{parsedChunks.filter(c => c.completed).length} / {parsedChunks.length} Completed</span>
              </div>
              
              <div style={{ display: 'grid', gap: '20px' }}>
                {parsedChunks.map((chunk, index) => (
                  <div key={chunk.id} className="card" style={{
                     borderLeft: `4px solid ${chunk.completed ? 'var(--success)' : chunk.type === 'question' ? 'var(--accent-primary)' : 'var(--warning)'}`,
                     opacity: chunk.completed ? 0.6 : 1,
                     transition: 'all 0.3s'
                  }}>
                    <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '12px' }}>
                       <div style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
                           <span className="question-number">Chunk #{index + 1}</span>
                           <span className={`badge ${chunk.type === 'question' ? 'badge-info' : 'badge-warning'}`}>{chunk.type === 'question' ? 'Question' : 'Raw Text'}</span>
                           {chunk.completed && <span className="badge badge-success">✓ Saved</span>}
                       </div>
                       <button onClick={() => removeChunk(chunk.id)} className="btn btn-secondary btn-sm" style={{ padding: '4px 8px', color: 'var(--error)' }} title="Discard Chunk">
                         🗑 Delete
                       </button>
                    </div>

                    {chunk.errorMsg && <div style={{ color: 'var(--error)', fontSize: '0.85rem', marginBottom: '8px' }}>{chunk.errorMsg}</div>}
                    {chunk.successMsg && <div style={{ color: 'var(--success)', fontSize: '0.85rem', marginBottom: '8px' }}>{chunk.successMsg}</div>}

                    {/* INLINE FORM BODY */}
                    {!chunk.completed && (
                       <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
                          <RichTextEditor 
                             className="form-input" 
                             rows={4} 
                             value={chunk.localState.questionText}
                             onChange={(e) => updateChunkLocalState(chunk.id, { questionText: e.target.value })}
                             placeholder="Text..."
                             style={{ resize: 'vertical' }}
                          />

                          {/* OPTION RENDERER (if type is question) */}
                          {chunk.type === 'question' && (
                             <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '12px' }}>
                                {['A', 'B', 'C', 'D'].map(opt => (
                                   <div key={opt} style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
                                      {bulkDefaults.questionType === 'MCQ' ? (
                                         <input 
                                            type="radio" 
                                            checked={chunk.localState.correctOption === opt} 
                                            onChange={() => updateChunkLocalState(chunk.id, { correctOption: opt })} 
                                            style={{ width: '16px', height: '16px' }}
                                         />
                                      ) : bulkDefaults.questionType === 'MSQ' ? (
                                         <input 
                                            type="checkbox" 
                                            checked={chunk.localState.correctOptions.includes(opt)} 
                                            onChange={() => toggleChunkCorrectOption(chunk.id, opt)} 
                                            style={{ width: '16px', height: '16px' }}
                                         />
                                      ) : (
                                        <span style={{ width: '16px' }} /> // spacer for NAT
                                      )}
                                      <label className="option-letter" style={{ margin: 0 }}>{opt}</label>
                                      <RichTextEditor 
                                         className="form-input" 
                                         rows={2}
                                         style={{ resize: 'vertical' }}
                                         placeholder={`Option ${opt}`}
                                         value={chunk.localState[`option${opt}`]}
                                         onChange={(e) => updateChunkLocalState(chunk.id, { [`option${opt}`]: e.target.value })}
                                      />
                                   </div>
                                ))}
                             </div>
                          )}
                          
                          {chunk.type === 'question' && bulkDefaults.questionType === 'NAT' && (
                             <div style={{ display: 'flex', gap: '12px' }}>
                                <input type="number" step="any" className="form-input" placeholder="Exact Answer" value={chunk.localState.numericalAnswer} onChange={(e) => updateChunkLocalState(chunk.id, { numericalAnswer: e.target.value })} />
                                <input type="number" step="any" className="form-input" placeholder="Min Range" value={chunk.localState.numericalRangeLow} onChange={(e) => updateChunkLocalState(chunk.id, { numericalRangeLow: e.target.value })} />
                                <input type="number" step="any" className="form-input" placeholder="Max Range" value={chunk.localState.numericalRangeHigh} onChange={(e) => updateChunkLocalState(chunk.id, { numericalRangeHigh: e.target.value })} />
                             </div>
                          )}

                          <button onClick={() => submitChunk(chunk)} className="btn btn-primary" style={{ alignSelf: 'flex-start', marginTop: '8px' }} disabled={chunk.isSaving}>
                             {chunk.isSaving ? 'Saving...' : '✅ Save Chunk to Database'}
                          </button>
                       </div>
                    )}
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      )}

      {/* RECENTLY ADDED SECTION (Visible across tabs) */}
      <div className="page-header" style={{ marginTop: '40px' }}>
        <h2 className="page-title" style={{ fontSize: '1.3rem' }}>Recently Added</h2>
      </div>
      {recentQuestions.length === 0 ? (
        <div className="card empty-state"><p>No questions in the database yet</p></div>
      ) : (
        recentQuestions.map((q) => (
          <div key={q.id} className="card question-card">
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '8px', flexWrap: 'wrap', gap: '8px' }}>
              <div style={{ display: 'flex', gap: '6px', alignItems: 'center' }}>
                <span className="question-number">Q#{q.id}</span>
                <span className={`badge ${q.questionType === 'MCQ' ? 'badge-info' : q.questionType === 'MSQ' ? 'badge-warning' : 'badge-success'}`}>{q.questionType || 'MCQ'}</span>
                <span className="badge badge-info">{q.marks || 1}M</span>
              </div>
              <div style={{ display: 'flex', gap: '8px' }}>
                <button className="btn btn-primary btn-sm" onClick={() => handleEditQuestion(q)} style={{ fontSize: '0.75rem', padding: '4px 10px' }}>✏️ Edit</button>
                <button className="btn btn-secondary btn-sm" onClick={() => deleteQuestionDb(q.id)} style={{ fontSize: '0.75rem', padding: '4px 10px', color: 'var(--error)' }}>🗑 Delete</button>
              </div>
            </div>
            <div className="question-meta">
              <span className="question-tag">{q.subject?.name}</span>
              {q.subject?.branch && <span className="question-tag">{q.subject.branch.code}</span>}
              <span className="question-tag">GATE {q.year}</span>
            </div>
            <div className="question-text" style={{ fontSize: '0.9rem' }}>
              {q.questionText.replace(/<\/?(sub|sup)>/gi, '').substring(0, 150)}{q.questionText.length > 150 ? '...' : ''}
            </div>
          </div>
        ))
      )}
    </div>
  );
}

import Link from 'next/link';

export default function Home() {
  return (
    <div className="home-page">

      {/* ── HERO ─────────────────────────────────────── */}
      <section className="home-hero">
        {/* Decorative blobs */}
        <div className="hero-blob hero-blob-1" />
        <div className="hero-blob hero-blob-2" />
        <div className="hero-blob hero-blob-3" />

        <div className="hero-inner">
          <div className="hero-badge-wrap">
            <span className="hero-badge">
              <span className="hero-badge-dot" />
              GATE Previous Year Questions
            </span>
          </div>

          <h1 className="hero-title">
            Ace GATE with <span className="gradient-text">Astra</span>
          </h1>

          <p className="hero-subtitle">
            Thousands of PYQs. Instant shareable tests. Real-time competition.
            Everything you need — completely free.
          </p>

          <div className="hero-cta">
            <Link href="/questions" className="btn btn-primary btn-xl">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
                <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
              </svg>
              Browse Questions
            </Link>
            <Link href="/test/create" className="btn btn-glass btn-xl">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
                <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/>
              </svg>
              Create a Test
            </Link>
          </div>

          {/* Floating stat pills */}
          <div className="hero-pills">
            <div className="hero-pill">
              <span className="pill-value">1000+</span>
              <span className="pill-label">Questions</span>
            </div>
            <div className="hero-pill">
              <span className="pill-value">10+</span>
              <span className="pill-label">Subjects</span>
            </div>
            <div className="hero-pill">
              <span className="pill-value">∞</span>
              <span className="pill-label">Tests</span>
            </div>
            <div className="hero-pill">
              <span className="pill-value">Free</span>
              <span className="pill-label">Forever</span>
            </div>
          </div>
        </div>
      </section>

      {/* ── FEATURES ─────────────────────────────────── */}
      <section className="home-features">
        <div className="section-label">What you get</div>
        <h2 className="section-title">Built for <span className="gradient-text">serious</span> GATE prep</h2>
        <p className="section-subtitle">Every tool you need, perfectly tuned for competitive exam preparation.</p>

        <div className="features-grid-home">
          {[
            {
              icon: (
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                  <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
                </svg>
              ),
              title: 'Complete PYQ Bank',
              desc: 'All GATE previous year questions organized by subject and year. Filter, browse, and study at your own pace.',
              color: '#6366f1',
            },
            {
              icon: (
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                  <polyline points="16 3 21 3 21 8"/><line x1="4" y1="20" x2="21" y2="3"/><polyline points="21 16 21 21 16 21"/><line x1="15" y1="15" x2="21" y2="21"/>
                </svg>
              ),
              title: 'Random Test Generator',
              desc: 'Generate tests with random questions from any subject. Get a unique shareable link in seconds.',
              color: '#8b5cf6',
            },
            {
              icon: (
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                  <path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"/><path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"/>
                </svg>
              ),
              title: 'Shareable Live Links',
              desc: 'Share test links with anyone. Multiple people can sit the same test simultaneously with independent scoring.',
              color: '#a78bfa',
            },
            {
              icon: (
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                  <line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/>
                </svg>
              ),
              title: 'Detailed Results',
              desc: 'Instant results with score breakdown. Review every question, your response, and the correct answer side-by-side.',
              color: '#6366f1',
            },
            {
              icon: (
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                  <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
                </svg>
              ),
              title: 'Timed Exam Mode',
              desc: 'Practice under real exam pressure with countdown timers. Auto-submit when time runs out, just like the real test.',
              color: '#8b5cf6',
            },
            {
              icon: (
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
                  <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                </svg>
              ),
              title: 'Progress Tracking',
              desc: 'View your test history, scores, and performance trends on your personal profile dashboard.',
              color: '#a78bfa',
            },
          ].map((f, i) => (
            <div className="feat-card" key={i} style={{ '--feat-color': f.color }}>
              <div className="feat-icon">{f.icon}</div>
              <h3 className="feat-title">{f.title}</h3>
              <p className="feat-desc">{f.desc}</p>
              <div className="feat-glow" />
            </div>
          ))}
        </div>
      </section>

      {/* ── HOW IT WORKS ─────────────────────────────── */}
      <section className="home-how">
        <div className="section-label">Workflow</div>
        <h2 className="section-title">Start in <span className="gradient-text">3 steps</span></h2>

        <div className="steps-row">
          {[
            { num: '01', title: 'Browse & Filter', desc: 'Explore the question bank by subject, year, or question type.' },
            { num: '02', title: 'Generate a Test', desc: 'Pick your subjects and duration. We create a unique shareable link instantly.' },
            { num: '03', title: 'Compete & Improve', desc: 'Share the link with friends, take the test, and analyze your results.' },
          ].map((s, i) => (
            <div className="step-card" key={i}>
              <div className="step-num">{s.num}</div>
              <h3 className="step-title">{s.title}</h3>
              <p className="step-desc">{s.desc}</p>
              {i < 2 && <div className="step-connector" />}
            </div>
          ))}
        </div>
      </section>

      {/* ── CTA BANNER ───────────────────────────────── */}
      <section className="home-cta">
        <div className="cta-blob" />
        <div className="cta-inner">
          <h2 className="cta-title">Ready to start your prep?</h2>
          <p className="cta-subtitle">Join thousands of GATE aspirants already using Astra.</p>
          <div className="cta-buttons">
            <Link href="/questions" className="btn btn-primary btn-xl">
              Explore Questions
            </Link>
            <Link href="/test/create" className="btn btn-glass btn-xl">
              Create Test Now
            </Link>
          </div>
        </div>
      </section>

    </div>
  );
}

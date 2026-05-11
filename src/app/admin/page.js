'use client';

import { useState, useEffect, useCallback } from 'react';
import { useSession } from 'next-auth/react';
import { useRouter } from 'next/navigation';
import Link from 'next/link';

// ── Helpers ────────────────────────────────────────────────────────────────
function formatDate(d) {
  if (!d) return '—';
  return new Date(d).toLocaleDateString('en-IN', {
    day: '2-digit', month: 'short', year: 'numeric',
  });
}

function RoleBadge({ role }) {
  return (
    <span className={`role-badge role-badge--${role.toLowerCase()}`}>
      {role === 'ADMIN' ? '⚡ Admin' : '👤 User'}
    </span>
  );
}

function StatCard({ icon, label, value, color }) {
  return (
    <div className="admin-stat-card" style={{ '--accent': color }}>
      <div className="admin-stat-icon">{icon}</div>
      <div>
        <p className="admin-stat-value">{value}</p>
        <p className="admin-stat-label">{label}</p>
      </div>
    </div>
  );
}

// ── User Detail Modal ──────────────────────────────────────────────────────
function UserDetailModal({ userId, onClose, onRoleChange }) {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [roleChanging, setRoleChanging] = useState(false);

  useEffect(() => {
    async function fetchUser() {
      try {
        const res = await fetch(`/api/admin/users/${userId}`);
        const data = await res.json();
        if (!res.ok) throw new Error(data.error || 'Failed to load');
        setUser(data.user);
      } catch (e) {
        setError(e.message);
      } finally {
        setLoading(false);
      }
    }
    fetchUser();
  }, [userId]);

  async function handleRoleToggle() {
    if (!user) return;
    setRoleChanging(true);
    const newRole = user.role === 'ADMIN' ? 'USER' : 'ADMIN';
    try {
      const res = await fetch(`/api/admin/users/${userId}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ role: newRole }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed');
      setUser({ ...user, role: newRole });
      onRoleChange(userId, newRole);
    } catch (e) {
      setError(e.message);
    } finally {
      setRoleChanging(false);
    }
  }

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal-box" onClick={(e) => e.stopPropagation()}>
        <div className="modal-header">
          <h2 className="modal-title">User Details</h2>
          <button className="modal-close" onClick={onClose}>✕</button>
        </div>

        {loading && <div className="modal-loading"><span className="spinner" /> Loading…</div>}
        {error && <div className="modal-error">{error}</div>}

        {user && (
          <div className="modal-body">
            {/* Profile */}
            <div className="user-profile-header">
              <div className="user-avatar-lg">
                {user.name?.charAt(0).toUpperCase() || '?'}
              </div>
              <div>
                <h3 className="user-detail-name">{user.name}</h3>
                <p className="user-detail-email">{user.email}</p>
                <div style={{ marginTop: 8 }}>
                  <RoleBadge role={user.role} />
                </div>
              </div>
            </div>

            {/* Meta info */}
            <div className="user-meta-grid">
              <div className="user-meta-item">
                <span className="user-meta-label">Joined</span>
                <span className="user-meta-value">{formatDate(user.createdAt)}</span>
              </div>
              <div className="user-meta-item">
                <span className="user-meta-label">Auth Method</span>
                <span className="user-meta-value">
                  {user.firebaseUid ? '🔵 Google' : '📧 Email'}
                </span>
              </div>
              <div className="user-meta-item">
                <span className="user-meta-label">Tests Created</span>
                <span className="user-meta-value">{user.tests?.length ?? 0}</span>
              </div>
              <div className="user-meta-item">
                <span className="user-meta-label">Tests Attempted</span>
                <span className="user-meta-value">{user.attempts?.length ?? 0}</span>
              </div>
            </div>

            {/* Role toggle */}
            <div className="user-role-action">
              <button
                className={`btn ${user.role === 'ADMIN' ? 'btn-danger' : 'btn-primary'} btn-sm`}
                onClick={handleRoleToggle}
                disabled={roleChanging}
              >
                {roleChanging
                  ? 'Updating…'
                  : user.role === 'ADMIN'
                  ? '⬇ Demote to User'
                  : '⬆ Promote to Admin'}
              </button>
            </div>

            {/* Recent attempts */}
            {user.attempts?.length > 0 && (
              <div className="modal-section">
                <h4 className="modal-section-title">Recent Test Attempts</h4>
                <table className="data-table">
                  <thead>
                    <tr>
                      <th>Test</th>
                      <th>Score</th>
                      <th>Date</th>
                    </tr>
                  </thead>
                  <tbody>
                    {user.attempts.slice(0, 5).map((a) => (
                      <tr key={a.id}>
                        <td>{a.test?.title || '—'}</td>
                        <td>
                          {a.score != null
                            ? `${a.score.toFixed(1)} / ${a.totalMarks?.toFixed(1) ?? '?'}`
                            : 'In Progress'}
                        </td>
                        <td>{formatDate(a.startedAt)}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}

            {/* Tests created */}
            {user.tests?.length > 0 && (
              <div className="modal-section">
                <h4 className="modal-section-title">Tests Created</h4>
                <table className="data-table">
                  <thead>
                    <tr>
                      <th>Title</th>
                      <th>Code</th>
                      <th>Attempts</th>
                      <th>Created</th>
                    </tr>
                  </thead>
                  <tbody>
                    {user.tests.slice(0, 5).map((t) => (
                      <tr key={t.id}>
                        <td>{t.title}</td>
                        <td><code style={{ fontSize: '0.8rem' }}>{t.joinCode || '—'}</code></td>
                        <td>{t._count?.attempts ?? 0}</td>
                        <td>{formatDate(t.createdAt)}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </div>
        )}
      </div>
    </div>
  );
}

// ── Admin Dashboard Page ───────────────────────────────────────────────────
export default function AdminDashboard() {
  const { data: session, status } = useSession();
  const router = useRouter();

  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [search, setSearch] = useState('');
  const [filterRole, setFilterRole] = useState('ALL');
  const [selectedUserId, setSelectedUserId] = useState(null);
  const [deleteConfirm, setDeleteConfirm] = useState(null); // userId to delete
  const [deleting, setDeleting] = useState(false);
  const [toast, setToast] = useState('');

  // Auth guard
  useEffect(() => {
    if (status === 'unauthenticated') router.push('/login');
    else if (status === 'authenticated' && session?.user?.role !== 'ADMIN') router.push('/');
  }, [status, session, router]);

  const fetchUsers = useCallback(async () => {
    try {
      setLoading(true);
      const res = await fetch('/api/admin/users');
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed');
      setUsers(data.users);
    } catch (e) {
      setError(e.message);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    if (status === 'authenticated' && session?.user?.role === 'ADMIN') fetchUsers();
  }, [status, session, fetchUsers]);

  function showToast(msg) {
    setToast(msg);
    setTimeout(() => setToast(''), 3000);
  }

  function handleRoleChange(userId, newRole) {
    setUsers((prev) =>
      prev.map((u) => (u.id === userId ? { ...u, role: newRole } : u))
    );
    showToast(`Role updated to ${newRole}`);
  }

  async function handleInlineRoleToggle(userId, currentRole) {
    const newRole = currentRole === 'ADMIN' ? 'USER' : 'ADMIN';
    try {
      const res = await fetch(`/api/admin/users/${userId}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ role: newRole }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed');
      handleRoleChange(userId, newRole);
    } catch (e) {
      showToast(`❌ ${e.message}`);
    }
  }

  async function handleDelete(userId) {
    setDeleting(true);
    try {
      const res = await fetch(`/api/admin/users/${userId}`, { method: 'DELETE' });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed');
      setUsers((prev) => prev.filter((u) => u.id !== userId));
      showToast('User deleted');
    } catch (e) {
      showToast(`❌ ${e.message}`);
    } finally {
      setDeleting(false);
      setDeleteConfirm(null);
    }
  }

  // Filter
  const filtered = users.filter((u) => {
    const matchesSearch =
      u.name.toLowerCase().includes(search.toLowerCase()) ||
      u.email.toLowerCase().includes(search.toLowerCase());
    const matchesRole = filterRole === 'ALL' || u.role === filterRole;
    return matchesSearch && matchesRole;
  });

  const totalAdmins = users.filter((u) => u.role === 'ADMIN').length;
  const totalUsers = users.filter((u) => u.role === 'USER').length;
  const googleUsers = users.filter((u) => u.firebaseUid).length;

  if (status === 'loading') return <div className="admin-loading">Loading…</div>;
  if (status === 'authenticated' && session?.user?.role !== 'ADMIN') return null;

  return (
    <div className="admin-dashboard">
      {/* Toast */}
      {toast && <div className="admin-toast">{toast}</div>}

      {/* Header */}
      <div className="admin-dash-header">
        <div>
          <h1 className="admin-dash-title">
            <span>⚙️</span> Admin Dashboard
          </h1>
          <p className="admin-dash-subtitle">Manage users, roles, and platform activity</p>
        </div>
        <div className="admin-dash-links">
          <Link href="/admin/questions" className="btn btn-secondary btn-sm">
            📝 Question Manager
          </Link>
        </div>
      </div>

      {/* Stats row */}
      <div className="admin-stats-row">
        <StatCard icon="👥" label="Total Users" value={users.length} color="#6366f1" />
        <StatCard icon="⚡" label="Admins" value={totalAdmins} color="#f59e0b" />
        <StatCard icon="👤" label="Regular Users" value={totalUsers} color="#10b981" />
        <StatCard icon="🔵" label="Google Sign-in" value={googleUsers} color="#4285F4" />
      </div>

      {/* Controls */}
      <div className="admin-controls">
        <div className="admin-search-wrap">
          <span className="admin-search-icon">🔍</span>
          <input
            type="text"
            className="admin-search-input"
            placeholder="Search by name or email…"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
          />
        </div>
        <div className="admin-filter-tabs">
          {['ALL', 'USER', 'ADMIN'].map((r) => (
            <button
              key={r}
              className={`admin-filter-tab ${filterRole === r ? 'active' : ''}`}
              onClick={() => setFilterRole(r)}
            >
              {r === 'ALL' ? 'All' : r === 'ADMIN' ? '⚡ Admins' : '👤 Users'}
            </button>
          ))}
        </div>
      </div>

      {/* Error */}
      {error && <div className="admin-error">{error}</div>}

      {/* Table */}
      {loading ? (
        <div className="admin-table-loading">
          <span className="spinner" /> Loading users…
        </div>
      ) : (
        <div className="admin-table-wrap">
          <table className="admin-user-table">
            <thead>
              <tr>
                <th>User</th>
                <th>Email</th>
                <th>Role</th>
                <th>Auth</th>
                <th>Tests</th>
                <th>Attempts</th>
                <th>Joined</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              {filtered.length === 0 && (
                <tr>
                  <td colSpan={8} style={{ textAlign: 'center', padding: '40px', color: 'var(--text-muted)' }}>
                    No users found
                  </td>
                </tr>
              )}
              {filtered.map((user) => (
                <tr key={user.id} className="admin-user-row">
                  <td>
                    <div className="user-cell">
                      <div className="user-avatar-sm">
                        {user.name?.charAt(0).toUpperCase() || '?'}
                      </div>
                      <span className="user-cell-name">{user.name}</span>
                    </div>
                  </td>
                  <td className="user-email-cell">{user.email}</td>
                  <td><RoleBadge role={user.role} /></td>
                  <td>
                    <span className="auth-method-badge">
                      {user.firebaseUid ? '🔵 Google' : '📧 Email'}
                    </span>
                  </td>
                  <td className="text-center">{user._count?.tests ?? 0}</td>
                  <td className="text-center">{user._count?.attempts ?? 0}</td>
                  <td>{formatDate(user.createdAt)}</td>
                  <td>
                    <div className="user-actions">
                      <button
                        className="btn btn-secondary btn-sm"
                        onClick={() => setSelectedUserId(user.id)}
                        title="View details"
                      >
                        👁 View
                      </button>
                      <button
                        className={`btn btn-sm ${user.role === 'ADMIN' ? 'btn-warning' : 'btn-success'}`}
                        onClick={() => handleInlineRoleToggle(user.id, user.role)}
                        title={user.role === 'ADMIN' ? 'Demote to User' : 'Promote to Admin'}
                        disabled={user.id === session?.user?.id}
                      >
                        {user.role === 'ADMIN' ? '⬇️' : '⬆️'}
                      </button>
                      <button
                        className="btn btn-danger btn-sm"
                        onClick={() => setDeleteConfirm(user.id)}
                        disabled={user.id === session?.user?.id}
                        title="Delete user"
                      >
                        🗑
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          <p className="admin-table-count">
            Showing {filtered.length} of {users.length} users
          </p>
        </div>
      )}

      {/* User detail modal */}
      {selectedUserId && (
        <UserDetailModal
          userId={selectedUserId}
          onClose={() => setSelectedUserId(null)}
          onRoleChange={handleRoleChange}
        />
      )}

      {/* Delete confirmation modal */}
      {deleteConfirm && (
        <div className="modal-overlay" onClick={() => setDeleteConfirm(null)}>
          <div className="modal-box modal-box--sm" onClick={(e) => e.stopPropagation()}>
            <h3 className="modal-title" style={{ color: 'var(--error)' }}>⚠️ Delete User</h3>
            <p style={{ margin: '16px 0', color: 'var(--text-secondary)' }}>
              This will permanently delete the user and all their data. This cannot be undone.
            </p>
            <div style={{ display: 'flex', gap: 12, justifyContent: 'flex-end' }}>
              <button className="btn btn-secondary btn-sm" onClick={() => setDeleteConfirm(null)}>
                Cancel
              </button>
              <button
                className="btn btn-danger btn-sm"
                onClick={() => handleDelete(deleteConfirm)}
                disabled={deleting}
              >
                {deleting ? 'Deleting…' : 'Delete'}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

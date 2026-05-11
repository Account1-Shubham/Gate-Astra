# Gate Astra — GATE PYQ Preparation Platform

A full-stack Next.js platform for GATE exam preparation with previous year questions, shareable live tests, an admin console for content management, and a leaderboard system.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Next.js 14 (App Router) |
| Database | PostgreSQL (via Prisma ORM) |
| Auth | NextAuth.js v4 (JWT, bcrypt) |
| Styling | Vanilla CSS (dark glassmorphism) |
| PDF Parsing | pdf2json |
| Container | Docker + Docker Compose |

---

## Roles

| Role | Capabilities |
|---|---|
| `USER` | Browse questions, create / take tests, view results & profile |
| `ADMIN` | Everything above + Add/delete questions, manage subjects, bulk PDF upload |

> Set a user as admin by updating their `role` field to `ADMIN` in the database, or use the seed admin account below.

---

## Quick Start (Development)

### Prerequisites
- Node.js 20+
- PostgreSQL **or** use SQLite for local dev (change `DATABASE_URL` in `.env`)

```bash
# 1. Clone and install
cd Gate_Astra
npm install

# 2. Configure environment
cp .env.example .env
# Edit .env — set DATABASE_URL, NEXTAUTH_SECRET, NEXTAUTH_URL

# 3. Apply schema and seed
npx prisma db push        # or: npm run db:migrate
npm run db:seed

# 4. Start dev server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000)

### Default Accounts (after seed)

| Account | Email | Password | Role |
|---|---|---|---|
| Admin | `admin@gateastra.com` | `admin123` | ADMIN |
| Demo | `demo@gateastra.com` | `password123` | USER |

> **Change these passwords before deploying to production.**

---

## Docker (Production)

```bash
# 1. Copy and configure environment
cp .env.example .env
# Set NEXTAUTH_SECRET (generate: openssl rand -base64 32)
# Set NEXTAUTH_URL to your public domain

# 2. Start all services (app + postgres)
docker compose up -d --build

# 3. Run migrations and seed inside container
docker compose exec app npx prisma migrate deploy
docker compose exec app node prisma/seed.js

# 4. View logs
docker compose logs -f app
```

Services:
- **App**: `http://localhost:3000`
- **PostgreSQL**: `localhost:5432`
- **Health Check**: `http://localhost:3000/api/health`

---

## Environment Variables

| Variable | Required | Description |
|---|---|---|
| `DATABASE_URL` | ✅ | PostgreSQL connection string |
| `NEXTAUTH_SECRET` | ✅ | JWT signing secret (min 32 chars) |
| `NEXTAUTH_URL` | ✅ | Public URL of the app |

See `.env.example` for full template.

---

## Project Structure

```
Gate_Astra/
├── prisma/
│   ├── schema.prisma       # Database schema (PostgreSQL)
│   └── seed.js             # Branch/subject/question seed + admin user
├── src/
│   ├── app/
│   │   ├── admin/          # Admin-only pages (role-gated)
│   │   ├── api/
│   │   │   ├── admin/      # Admin API (ADMIN role required)
│   │   │   ├── auth/       # NextAuth + signup
│   │   │   ├── health/     # Health check endpoint
│   │   │   ├── test/       # Test CRUD, attempt, submit, results, rankings
│   │   │   ├── questions/  # Public question browser
│   │   │   ├── subjects/   # GET public, POST/DELETE admin-only
│   │   │   ├── branches/   # Public branch list
│   │   │   ├── feedback/   # Authenticated feedback submission
│   │   │   ├── profile/    # Authenticated profile data
│   │   │   └── imageProxy/ # Google Drive image proxy
│   │   ├── questions/      # Public question browser
│   │   ├── test/           # Test create, take, results, leaderboard
│   │   ├── profile/        # User profile & test history
│   │   ├── login/          # Auth pages
│   │   └── signup/
│   ├── components/
│   │   ├── Navbar.js       # Role-aware navigation
│   │   ├── AuthProvider.js
│   │   ├── FormattedText.js # Renders <sup>/<sub> safely
│   │   └── RichTextEditor.js # Superscript/subscript textarea
│   └── lib/
│       ├── auth.js         # NextAuth config (role in JWT)
│       ├── adminCheck.js   # requireAdmin() helper
│       ├── prisma.js       # Singleton Prisma client
│       └── imageUtils.js   # Google Drive URL parser
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .env.example
└── next.config.mjs
```

---

## API Reference

| Method | Endpoint | Auth | Description |
|---|---|---|---|
| GET | `/api/health` | Public | Health + DB check |
| GET | `/api/branches` | Public | All branches with subjects |
| GET | `/api/subjects` | Public | Subjects (filterable by branch) |
| POST | `/api/subjects` | ADMIN | Create subject |
| DELETE | `/api/subjects?id=` | ADMIN | Delete subject |
| GET | `/api/questions` | Public | Paginated question browser |
| POST | `/api/admin/questions` | ADMIN | Create question |
| DELETE | `/api/admin/questions?id=` | ADMIN | Delete question |
| POST | `/api/admin/parse-pdf` | ADMIN | Extract chunks from PDF |
| POST | `/api/test/create` | User | Generate test |
| GET | `/api/test/[id]` | Public | Fetch test & questions |
| POST | `/api/test/[id]/attempt` | User | Start/resume attempt |
| POST | `/api/test/[id]/submit` | User | Submit test & calculate score |
| GET | `/api/test/[id]/results` | User | View own results |
| GET | `/api/test/[id]/rankings` | User | Leaderboard |
| GET | `/api/profile` | User | Profile + test history |
| POST | `/api/feedback` | User | Submit feedback |
| GET | `/api/imageProxy?id=` | Public | Google Drive image proxy |

---

## GATE Marking Scheme (Implemented)

| Type | Correct | Incorrect | Unanswered |
|---|---|---|---|
| MCQ 1-mark | +1 | −1/3 | 0 |
| MCQ 2-mark | +2 | −2/3 | 0 |
| MSQ any | +marks (all correct only) | 0 | 0 |
| NAT any | +marks (if in range) | 0 | 0 |

# Contributing to SecureFlow

Thank you for your interest in contributing to SecureFlow! This guide covers local development setup, database migrations, and verification steps.

## Prerequisites

- **Node.js** 20+ and **npm**
- **Docker** (required by the Supabase CLI for local Postgres & Storage)
- **Supabase CLI** (`npx supabase` or global install via `npm install -g supabase`)
- **Rust & Stellar CLI** (optional, only needed when modifying Soroban contracts in `contracts/`)

## Local Setup

### 1. Clone and install dependencies

```bash
git clone https://github.com/Secureflow-protocol/secureflow.git
cd secureflow

# Frontend dependencies
npm install

# Backend dependencies
cd backend && npm install && cd ..
```

### 2. Start local Supabase and apply migrations + seed data

All database migrations live in `supabase/migrations/` (covering `notifications`, `messages`, and the `milestone-attachments` storage bucket + RLS policies), and sample development data lives in `supabase/seed.sql`.

From the repository root:

```bash
# Start local Supabase services (Postgres, PostgREST, Storage, Studio)
npx supabase start

# Reset the database, apply all migrations in supabase/migrations/, and run supabase/seed.sql
npx supabase db reset
```

When `supabase start` finishes, it prints your local `API URL` (default `http://127.0.0.1:54321`) and `service_role key`.

### 3. Configure environment variables

Create `.env` in the repository root for the frontend:

```env
VITE_STELLAR_NETWORK=testnet
VITE_API_URL=http://localhost:3001
```

Create `backend/.env` for the API server using the keys printed by `supabase status`:

```env
PORT=3001
SUPABASE_URL=http://127.0.0.1:54321
SUPABASE_SERVICE_ROLE_KEY=<your-local-service-role-key>
API_SECRET=dev-secret
```

### 4. Run the development servers

```bash
# Terminal 1: Backend API
cd backend && npm run dev

# Terminal 2: Frontend
npm run dev
```

## Verification Before Opening a PR

Run the following checks locally before pushing:

```bash
# Frontend lint and typecheck/build
npm run lint
npm run build

# Backend typecheck/build
cd backend && npm run build

# Re-verify clean database reset (if you modified migrations or seed.sql)
npx supabase db reset
```

# 09 — Supabase Setup Guide

Follow these steps to connect PaintTrack to your own private Supabase project.

## 1. Create a Supabase Project
1. Go to [supabase.com](https://supabase.com) and sign in.
2. Click **New Project**.
3. Pick a project name (e.g., `painttrack-prod`), strong database password, and nearest region (e.g., **South Asia / Mumbai `ap-south-1`**).
4. Wait ~1–2 minutes until the database is ready.

## 2. Apply SQL Migrations
Open **SQL Editor → New Query** in the Supabase Dashboard and run these 3 files **in order**:

1. [supabase/migrations/202612200001_initial_schema.sql](../supabase/migrations/202612200001_initial_schema.sql)
2. [supabase/migrations/202612200002_rls_policies.sql](../supabase/migrations/202612200002_rls_policies.sql)
3. [supabase/migrations/202612200003_settlement_rpc.sql](../supabase/migrations/202612200003_settlement_rpc.sql)
4. [supabase/migrations/202612200004_security_hardening_and_grants.sql](../supabase/migrations/202612200004_security_hardening_and_grants.sql)

*(Optional: if you use the Supabase CLI later, run `supabase db push` instead.)*

## 3. Verify Row Level Security (RLS)
Run [test/sql/rls_isolation_test.sql](../test/sql/rls_isolation_test.sql) in the SQL Editor.
- It runs inside `BEGIN ... ROLLBACK`, so it leaves **zero** test rows behind.
- Expected results:
  - `contractor_a_sees_own_worker` = `1`
  - `contractor_b_sees_a_worker_MUST_BE_0` = `0`
  - Notice: `PASS: Cross-tenant insert blocked by RLS`
  - `worker_still_exists_MUST_BE_1` = `1`
  - `anon_sees_workers_MUST_BE_0` = `0`

## 4. Configure App Environment (`.env.json`)
1. Copy `.env.example.json` to `.env.json` (already in `.gitignore` — **never commit `.env.json`**).
2. In Supabase Dashboard → **Project Settings → API**, copy:
   - **Project URL** → `SUPABASE_URL`
   - **anon public** key → `SUPABASE_ANON_KEY`
3. **NEVER** copy or place the `service_role` secret key in the Flutter app.

```json
{
  "SUPABASE_URL": "https://YOUR_PROJECT_REF.supabase.co",
  "SUPABASE_ANON_KEY": "eyJhbGciOi..."
}
```

Run or build Flutter with:
```bash
flutter run --dart-define-from-file=.env.json
flutter build apk --release --dart-define-from-file=.env.json
```

## 5. Optional Privacy Hardening (Single-Owner Mode)
After creating your father's contractor account inside the app:
- Go to Supabase Dashboard → **Authentication → Providers → Email**.
- Toggle **Enable Email Signup** to **OFF** if you don't want strangers creating their own accounts on your Supabase project. (Even when ON, RLS completely isolates every account from seeing another contractor's data.)
- On Supabase Free Tier, projects pause after 7 days of inactivity — daily attendance usage naturally keeps it active.

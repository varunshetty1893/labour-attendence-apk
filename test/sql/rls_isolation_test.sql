-- ============================================================================
-- PaintTrack RLS Multi-Account Isolation Verification Script
-- Run in Supabase SQL Editor against a STAGING / TEST database only.
-- Wrapped in BEGIN ... ROLLBACK so no test records are left behind.
-- ============================================================================

BEGIN;

-- Create two fake auth users for testing (requires postgres/service role in SQL editor)
INSERT INTO auth.users (id, email)
VALUES
  ('11111111-1111-1111-1111-111111111111', 'contractor_a@test.local'),
  ('22222222-2222-2222-2222-222222222222', 'contractor_b@test.local')
ON CONFLICT (id) DO NOTHING;

-- 1. Acting as Contractor A: insert a worker
SET LOCAL ROLE authenticated;
SELECT set_config('request.jwt.claims', '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}', true);

INSERT INTO public.workers (
  id, contractor_id, worker_code, full_name, worker_type,
  customer_rate_paise, worker_rate_paise, joined_date
)
VALUES (
  'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
  '11111111-1111-1111-1111-111111111111',
  'PT-001', 'Ramesh Test', 'painter', 95000, 85000, '2026-12-20'
);

-- Verify A can see their own worker (expect 1)
SELECT count(*) AS contractor_a_sees_own_worker FROM public.workers;

-- 2. Acting as Contractor B: must see 0 rows from Contractor A
SELECT set_config('request.jwt.claims', '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}', true);
SELECT count(*) AS contractor_b_sees_a_worker_MUST_BE_0 FROM public.workers
WHERE id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';

-- 3. Acting as Contractor B: inserting with Contractor A's contractor_id MUST FAIL
DO $$
BEGIN
  INSERT INTO public.workers (
    id, contractor_id, worker_code, full_name, worker_type,
    customer_rate_paise, worker_rate_paise, joined_date
  )
  VALUES (
    'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
    '11111111-1111-1111-1111-111111111111',
    'PT-999', 'Spoof Attempt', 'helper', 60000, 50000, '2026-12-20'
  );
  RAISE EXCEPTION 'RLS FAILURE: Contractor B inserted into Contractor A tenant!';
EXCEPTION WHEN insufficient_privilege OR check_violation THEN
  RAISE NOTICE 'PASS: Cross-tenant insert blocked by RLS';
END;
$$;

-- 4. Acting as Contractor A: hard DELETE on workers MUST affect 0 rows (no DELETE policy)
SELECT set_config('request.jwt.claims', '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}', true);
DELETE FROM public.workers WHERE id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
SELECT count(*) AS worker_still_exists_MUST_BE_1 FROM public.workers
WHERE id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';

-- 5. Acting as anon: must see 0 rows
SET LOCAL ROLE anon;
SELECT set_config('request.jwt.claims', '{}', true);
SELECT count(*) AS anon_sees_workers_MUST_BE_0 FROM public.workers;

ROLLBACK;

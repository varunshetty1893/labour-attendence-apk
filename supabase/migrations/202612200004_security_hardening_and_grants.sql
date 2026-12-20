-- ============================================================================
-- PaintTrack Security Hardening & Role Grants (Migration 004)
-- 1. Grant explicit table privileges to `authenticated` (RLS enforces ownership)
-- 2. Revoke direct RPC execution of trigger function `handle_new_user`
-- 3. Pin `SET search_path = public` on all functions
-- ============================================================================

-- Allow authenticated users to query/insert/update (RLS restricts to own rows)
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT SELECT, INSERT, UPDATE ON
  public.profiles,
  public.workers,
  public.customers,
  public.work_sites,
  public.site_assignments,
  public.attendance_records,
  public.attendance_allocations,
  public.weekly_settlements
TO authenticated;

GRANT SELECT, INSERT ON
  public.worker_rate_history,
  public.worker_advances,
  public.worker_payments,
  public.payment_allocations,
  public.audit_logs
TO authenticated;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM anon;

-- Trigger function should only be invoked by Postgres trigger, never via REST RPC
REVOKE ALL ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;

-- Pin search_path on all functions
ALTER FUNCTION public.set_updated_at() SET search_path = public;
ALTER FUNCTION public.check_assignment_fraction_cap() SET search_path = public;
ALTER FUNCTION public.record_worker_payment(
  UUID, UUID, UUID, UUID, BIGINT, DATE, TEXT, TEXT, TEXT
) SET search_path = public;

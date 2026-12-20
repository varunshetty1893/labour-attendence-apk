-- ============================================================================
-- PaintTrack Migration 006: Site Owner Payments / Advances Received
-- Tracks how much payment or advance was cleared by the house/site owner,
-- on which date/day, and via which method (Cash / UPI / Other).
-- Run in Supabase SQL Editor:
--   https://supabase.com/dashboard/project/vmrmfrwxvdzjrpmhzwld/sql/new
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.site_owner_payments (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  work_site_id UUID NOT NULL REFERENCES public.work_sites(id) ON DELETE RESTRICT,
  client_request_id UUID NOT NULL UNIQUE,
  amount_paise BIGINT NOT NULL CHECK (amount_paise <> 0),
  payment_date DATE NOT NULL,
  payment_method TEXT NOT NULL CHECK (payment_method IN ('cash', 'upi', 'other')),
  note TEXT,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_site_owner_payments_site_date
  ON public.site_owner_payments (contractor_id, work_site_id, payment_date DESC);

ALTER TABLE public.site_owner_payments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "site_owner_payments_select_own" ON public.site_owner_payments
  FOR SELECT TO authenticated USING (contractor_id = auth.uid());

CREATE POLICY "site_owner_payments_insert_own" ON public.site_owner_payments
  FOR INSERT TO authenticated WITH CHECK (contractor_id = auth.uid());

GRANT SELECT, INSERT ON public.site_owner_payments TO authenticated;
REVOKE ALL ON public.site_owner_payments FROM anon;

-- ============================================================================
-- PaintTrack Initial PostgreSQL Schema (Migration 001)
-- Conventions:
--   - UUID primary keys (client-generated v4 for offline-first creation)
--   - contractor_id REFERENCES auth.users(id) on every user-owned table
--   - All money stored as BIGINT integer paise (₹1 = 100 paise)
--   - Calendar dates stored as DATE (YYYY-MM-DD, local IST date)
--   - Audit/sync timestamps stored as TIMESTAMPTZ in UTC
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Shared trigger: keep updated_at current on UPDATE
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at := timezone('utc', now());
  RETURN NEW;
END;
$$;

-- 1. profiles (one row per contractor account)
CREATE TABLE public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE RESTRICT,
  contractor_id UUID NOT NULL CHECK (contractor_id = id),
  owner_name TEXT NOT NULL DEFAULT '',
  business_name TEXT NOT NULL DEFAULT 'PaintTrack',
  phone TEXT,
  language_code TEXT NOT NULL DEFAULT 'en' CHECK (language_code IN ('en', 'kn')),
  currency_code TEXT NOT NULL DEFAULT 'INR',
  half_day_method TEXT NOT NULL DEFAULT 'percent' CHECK (half_day_method IN ('percent', 'fixed_amount')),
  half_day_percent SMALLINT NOT NULL DEFAULT 50 CHECK (half_day_percent BETWEEN 1 AND 100),
  half_day_fixed_paise BIGINT CHECK (half_day_fixed_paise IS NULL OR half_day_fixed_paise >= 0),
  rounding_unit_paise INT NOT NULL DEFAULT 100 CHECK (rounding_unit_paise IN (1, 100, 500)),
  settlement_day SMALLINT NOT NULL DEFAULT 7 CHECK (settlement_day BETWEEN 1 AND 7),
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE TRIGGER trg_profiles_updated_at
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Auto-create profile row when a new Supabase auth user signs up
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO public.profiles (id, contractor_id, owner_name, business_name, language_code)
  VALUES (
    NEW.id,
    NEW.id,
    COALESCE(NEW.raw_user_meta_data ->> 'owner_name', ''),
    COALESCE(NULLIF(NEW.raw_user_meta_data ->> 'business_name', ''), 'PaintTrack'),
    CASE
      WHEN NEW.raw_user_meta_data ->> 'language_code' IN ('en', 'kn')
        THEN NEW.raw_user_meta_data ->> 'language_code'
      ELSE 'en'
    END
  )
  ON CONFLICT (id) DO NOTHING;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- 2. workers
CREATE TABLE public.workers (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  worker_code TEXT NOT NULL,
  full_name TEXT NOT NULL CHECK (char_length(trim(full_name)) >= 1),
  phone TEXT,
  worker_type TEXT NOT NULL CHECK (worker_type IN ('painter', 'helper')),
  customer_rate_paise BIGINT NOT NULL CHECK (customer_rate_paise >= 0),
  worker_rate_paise BIGINT NOT NULL CHECK (worker_rate_paise >= 0),
  commission_rate_paise BIGINT GENERATED ALWAYS AS (customer_rate_paise - worker_rate_paise) STORED,
  joined_date DATE NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT true,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  CONSTRAINT workers_commission_non_negative CHECK (customer_rate_paise >= worker_rate_paise),
  CONSTRAINT workers_code_unique UNIQUE (contractor_id, worker_code)
);

CREATE INDEX idx_workers_contractor_active ON public.workers (contractor_id, is_active);
CREATE INDEX idx_workers_contractor_name ON public.workers (contractor_id, full_name);
CREATE TRIGGER trg_workers_updated_at
  BEFORE UPDATE ON public.workers
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 3. worker_rate_history (append-only)
CREATE TABLE public.worker_rate_history (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  customer_rate_paise BIGINT NOT NULL CHECK (customer_rate_paise >= 0),
  worker_rate_paise BIGINT NOT NULL CHECK (worker_rate_paise >= 0),
  commission_rate_paise BIGINT NOT NULL CHECK (commission_rate_paise = customer_rate_paise - worker_rate_paise),
  effective_from DATE NOT NULL,
  reason TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX idx_worker_rate_history_lookup
  ON public.worker_rate_history (contractor_id, worker_id, effective_from DESC);

-- 4. customers
CREATE TABLE public.customers (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  full_name TEXT NOT NULL CHECK (char_length(trim(full_name)) >= 1),
  phone TEXT,
  address TEXT,
  notes TEXT,
  is_active BOOLEAN NOT NULL DEFAULT true,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX idx_customers_contractor_active ON public.customers (contractor_id, is_active, full_name);
CREATE TRIGGER trg_customers_updated_at
  BEFORE UPDATE ON public.customers
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 5. work_sites
CREATE TABLE public.work_sites (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  customer_id UUID NOT NULL REFERENCES public.customers(id) ON DELETE RESTRICT,
  site_name TEXT NOT NULL CHECK (char_length(trim(site_name)) >= 1),
  address TEXT,
  start_date DATE NOT NULL,
  end_date DATE CHECK (end_date IS NULL OR end_date >= start_date),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'completed')),
  override_customer_rate_paise BIGINT CHECK (override_customer_rate_paise IS NULL OR override_customer_rate_paise >= 0),
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX idx_work_sites_contractor_status ON public.work_sites (contractor_id, status);
CREATE INDEX idx_work_sites_contractor_customer ON public.work_sites (contractor_id, customer_id);
CREATE TRIGGER trg_work_sites_updated_at
  BEFORE UPDATE ON public.work_sites
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 6. site_assignments
CREATE TABLE public.site_assignments (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  work_site_id UUID NOT NULL REFERENCES public.work_sites(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  assignment_date DATE NOT NULL,
  shift_slot TEXT NOT NULL CHECK (shift_slot IN ('full_day', 'morning', 'afternoon')),
  planned_fraction NUMERIC(3,2) NOT NULL CHECK (planned_fraction IN (0.50, 1.00)),
  override_customer_rate_paise BIGINT CHECK (override_customer_rate_paise IS NULL OR override_customer_rate_paise >= 0),
  override_worker_rate_paise BIGINT CHECK (override_worker_rate_paise IS NULL OR override_worker_rate_paise >= 0),
  is_active BOOLEAN NOT NULL DEFAULT true,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE UNIQUE INDEX uq_site_assignments_active_slot
  ON public.site_assignments (contractor_id, worker_id, assignment_date, shift_slot)
  WHERE is_active = true;

CREATE INDEX idx_site_assignments_date_site
  ON public.site_assignments (contractor_id, assignment_date, work_site_id);

CREATE TRIGGER trg_site_assignments_updated_at
  BEFORE UPDATE ON public.site_assignments
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Guard: prevent total active planned_fraction > 1.00 per worker per date
CREATE OR REPLACE FUNCTION public.check_assignment_fraction_cap()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
  v_total NUMERIC(4,2);
BEGIN
  IF NEW.is_active = false THEN
    RETURN NEW;
  END IF;

  SELECT COALESCE(SUM(planned_fraction), 0)
  INTO v_total
  FROM public.site_assignments
  WHERE contractor_id = NEW.contractor_id
    AND worker_id = NEW.worker_id
    AND assignment_date = NEW.assignment_date
    AND is_active = true
    AND id <> NEW.id;

  IF (v_total + NEW.planned_fraction) > 1.00 THEN
    RAISE EXCEPTION 'Total daily assignment fraction for worker % on % cannot exceed 1.00',
      NEW.worker_id, NEW.assignment_date;
  END IF;

  RETURN NEW;
END;
$$;

CREATE TRIGGER trg_check_assignment_fraction_cap
  BEFORE INSERT OR UPDATE ON public.site_assignments
  FOR EACH ROW EXECUTE FUNCTION public.check_assignment_fraction_cap();

-- 7. attendance_records (Central Attendance Register: 1 row per worker per day)
CREATE TABLE public.attendance_records (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  work_date DATE NOT NULL,
  day_status TEXT NOT NULL CHECK (day_status IN ('present', 'half_day', 'absent')),
  total_fraction NUMERIC(3,2) NOT NULL CHECK (total_fraction IN (0.00, 0.50, 1.00)),
  total_customer_charge_paise BIGINT NOT NULL DEFAULT 0 CHECK (total_customer_charge_paise >= 0),
  total_worker_earning_paise BIGINT NOT NULL DEFAULT 0 CHECK (total_worker_earning_paise >= 0),
  total_commission_paise BIGINT NOT NULL DEFAULT 0
    CHECK (total_commission_paise = total_customer_charge_paise - total_worker_earning_paise),
  notes TEXT,
  is_locked_by_settlement BOOLEAN NOT NULL DEFAULT false,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  CONSTRAINT uq_attendance_worker_date UNIQUE (contractor_id, worker_id, work_date)
);

CREATE INDEX idx_attendance_records_date ON public.attendance_records (contractor_id, work_date);
CREATE INDEX idx_attendance_records_worker_date ON public.attendance_records (contractor_id, worker_id, work_date DESC);
CREATE TRIGGER trg_attendance_records_updated_at
  BEFORE UPDATE ON public.attendance_records
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 8. attendance_allocations (site-wise & split-shift breakdown with rate snapshots)
CREATE TABLE public.attendance_allocations (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  attendance_record_id UUID NOT NULL REFERENCES public.attendance_records(id) ON DELETE RESTRICT,
  work_site_id UUID NOT NULL REFERENCES public.work_sites(id) ON DELETE RESTRICT,
  site_assignment_id UUID REFERENCES public.site_assignments(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  work_date DATE NOT NULL,
  shift_slot TEXT NOT NULL CHECK (shift_slot IN ('full_day', 'morning', 'afternoon')),
  status TEXT NOT NULL CHECK (status IN ('present', 'half_day', 'absent')),
  work_fraction NUMERIC(3,2) NOT NULL CHECK (work_fraction IN (0.00, 0.50, 1.00)),
  customer_rate_paise BIGINT NOT NULL CHECK (customer_rate_paise >= 0),
  worker_rate_paise BIGINT NOT NULL CHECK (worker_rate_paise >= 0),
  commission_rate_paise BIGINT NOT NULL,
  half_day_method_snapshot TEXT NOT NULL,
  customer_charge_paise BIGINT NOT NULL CHECK (customer_charge_paise >= 0),
  worker_earning_paise BIGINT NOT NULL CHECK (worker_earning_paise >= 0),
  commission_paise BIGINT NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT true,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE UNIQUE INDEX uq_attendance_allocations_active_slot
  ON public.attendance_allocations (contractor_id, worker_id, work_date, shift_slot)
  WHERE is_active = true;

CREATE INDEX idx_attendance_allocations_date_site
  ON public.attendance_allocations (contractor_id, work_date, work_site_id);
CREATE INDEX idx_attendance_allocations_record
  ON public.attendance_allocations (attendance_record_id);

CREATE TRIGGER trg_attendance_allocations_updated_at
  BEFORE UPDATE ON public.attendance_allocations
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 9. worker_advances (append-only ledger)
CREATE TABLE public.worker_advances (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  client_request_id UUID NOT NULL UNIQUE,
  amount_paise BIGINT NOT NULL CHECK (amount_paise <> 0),
  advance_date DATE NOT NULL,
  payment_method TEXT NOT NULL CHECK (payment_method IN ('cash', 'upi', 'other')),
  note TEXT,
  is_reversal BOOLEAN NOT NULL DEFAULT false,
  reverses_id UUID REFERENCES public.worker_advances(id) ON DELETE RESTRICT,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX idx_worker_advances_worker_date
  ON public.worker_advances (contractor_id, worker_id, advance_date DESC);

-- 10. weekly_settlements
CREATE TABLE public.weekly_settlements (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  week_start_date DATE NOT NULL,
  week_end_date DATE NOT NULL CHECK (week_end_date >= week_start_date),
  full_days_count INT NOT NULL DEFAULT 0 CHECK (full_days_count >= 0),
  half_days_count INT NOT NULL DEFAULT 0 CHECK (half_days_count >= 0),
  absent_days_count INT NOT NULL DEFAULT 0 CHECK (absent_days_count >= 0),
  gross_earnings_paise BIGINT NOT NULL DEFAULT 0 CHECK (gross_earnings_paise >= 0),
  advances_applied_paise BIGINT NOT NULL DEFAULT 0 CHECK (advances_applied_paise >= 0),
  previous_payments_paise BIGINT NOT NULL DEFAULT 0 CHECK (previous_payments_paise >= 0),
  paid_amount_paise BIGINT NOT NULL DEFAULT 0 CHECK (paid_amount_paise >= 0),
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'partially_paid', 'paid')),
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  CONSTRAINT uq_weekly_settlement_worker_week
    UNIQUE (contractor_id, worker_id, week_start_date, week_end_date)
);

CREATE INDEX idx_weekly_settlements_week_status
  ON public.weekly_settlements (contractor_id, week_start_date, status);
CREATE TRIGGER trg_weekly_settlements_updated_at
  BEFORE UPDATE ON public.weekly_settlements
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 11. worker_payments (append-only ledger)
CREATE TABLE public.worker_payments (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  worker_id UUID NOT NULL REFERENCES public.workers(id) ON DELETE RESTRICT,
  settlement_id UUID REFERENCES public.weekly_settlements(id) ON DELETE RESTRICT,
  client_request_id UUID NOT NULL UNIQUE,
  receipt_number TEXT NOT NULL,
  amount_paise BIGINT NOT NULL CHECK (amount_paise <> 0),
  payment_date DATE NOT NULL,
  payment_method TEXT NOT NULL CHECK (payment_method IN ('cash', 'upi', 'other')),
  note TEXT,
  is_reversal BOOLEAN NOT NULL DEFAULT false,
  reverses_id UUID REFERENCES public.worker_payments(id) ON DELETE RESTRICT,
  version INT NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX idx_worker_payments_worker_date
  ON public.worker_payments (contractor_id, worker_id, payment_date DESC);
CREATE INDEX idx_worker_payments_settlement
  ON public.worker_payments (contractor_id, settlement_id);

-- 12. payment_allocations (append-only)
CREATE TABLE public.payment_allocations (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  settlement_id UUID NOT NULL REFERENCES public.weekly_settlements(id) ON DELETE RESTRICT,
  payment_id UUID REFERENCES public.worker_payments(id) ON DELETE RESTRICT,
  advance_id UUID REFERENCES public.worker_advances(id) ON DELETE RESTRICT,
  allocation_type TEXT NOT NULL CHECK (allocation_type IN ('advance_deduction', 'payment_applied')),
  amount_paise BIGINT NOT NULL CHECK (amount_paise <> 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
  CONSTRAINT chk_payment_allocation_ref CHECK (
    (allocation_type = 'advance_deduction' AND advance_id IS NOT NULL AND payment_id IS NULL)
    OR
    (allocation_type = 'payment_applied' AND payment_id IS NOT NULL AND advance_id IS NULL)
  )
);

CREATE INDEX idx_payment_allocations_settlement ON public.payment_allocations (contractor_id, settlement_id);
CREATE INDEX idx_payment_allocations_advance ON public.payment_allocations (contractor_id, advance_id);
CREATE INDEX idx_payment_allocations_payment ON public.payment_allocations (contractor_id, payment_id);

-- 13. audit_logs (append-only)
CREATE TABLE public.audit_logs (
  id UUID PRIMARY KEY,
  contractor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  entity_type TEXT NOT NULL,
  entity_id UUID NOT NULL,
  action TEXT NOT NULL CHECK (action IN ('create', 'update', 'reverse', 'archive', 'conflict_resolved')),
  before_data JSONB,
  after_data JSONB,
  reason TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX idx_audit_logs_entity
  ON public.audit_logs (contractor_id, entity_type, entity_id, created_at DESC);

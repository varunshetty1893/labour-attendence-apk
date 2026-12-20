-- ============================================================================
-- PaintTrack Row Level Security (Migration 002)
-- Every user-owned table restricts access strictly to authenticated owners
-- matching contractor_id = auth.uid().
-- NO anonymous access. NO hard-DELETE policies. NO UPDATE on append-only ledgers.
-- ============================================================================

-- Helper list: Enable RLS on ALL 13 tables
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.workers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.worker_rate_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.work_sites ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.site_assignments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.attendance_records ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.attendance_allocations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.worker_advances ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.weekly_settlements ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.worker_payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.payment_allocations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;

-- Mutable tables (SELECT / INSERT / UPDATE own rows only; NO DELETE)
DO $$
DECLARE
  tbl TEXT;
BEGIN
  FOREACH tbl IN ARRAY ARRAY[
    'profiles',
    'workers',
    'customers',
    'work_sites',
    'site_assignments',
    'attendance_records',
    'attendance_allocations',
    'weekly_settlements'
  ]
  LOOP
    EXECUTE format('CREATE POLICY %I ON public.%I FOR SELECT TO authenticated USING (contractor_id = auth.uid());', tbl || '_select_own', tbl);
    EXECUTE format('CREATE POLICY %I ON public.%I FOR INSERT TO authenticated WITH CHECK (contractor_id = auth.uid());', tbl || '_insert_own', tbl);
    EXECUTE format('CREATE POLICY %I ON public.%I FOR UPDATE TO authenticated USING (contractor_id = auth.uid()) WITH CHECK (contractor_id = auth.uid());', tbl || '_update_own', tbl);
  END LOOP;
END;
$$;

-- Append-only ledger & audit tables (SELECT / INSERT own rows only; NO UPDATE, NO DELETE)
DO $$
DECLARE
  tbl TEXT;
BEGIN
  FOREACH tbl IN ARRAY ARRAY[
    'worker_rate_history',
    'worker_advances',
    'worker_payments',
    'payment_allocations',
    'audit_logs'
  ]
  LOOP
    EXECUTE format('CREATE POLICY %I ON public.%I FOR SELECT TO authenticated USING (contractor_id = auth.uid());', tbl || '_select_own', tbl);
    EXECUTE format('CREATE POLICY %I ON public.%I FOR INSERT TO authenticated WITH CHECK (contractor_id = auth.uid());', tbl || '_insert_own', tbl);
  END LOOP;
END;
$$;

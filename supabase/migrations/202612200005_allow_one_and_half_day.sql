-- ============================================================================
-- PaintTrack Migration 005: Allow 1.5 Day (one_and_half) Attendance
-- Run in Supabase SQL Editor if using 1.5 Day overtime marking:
--   https://supabase.com/dashboard/project/vmrmfrwxvdzjrpmhzwld/sql/new
-- ============================================================================

ALTER TABLE public.attendance_records
  DROP CONSTRAINT IF EXISTS attendance_records_day_status_check,
  DROP CONSTRAINT IF EXISTS attendance_records_total_fraction_check;

ALTER TABLE public.attendance_records
  ADD CONSTRAINT attendance_records_day_status_check
    CHECK (day_status IN ('present', 'half_day', 'one_and_half', 'absent')),
  ADD CONSTRAINT attendance_records_total_fraction_check
    CHECK (total_fraction IN (0.00, 0.50, 1.00, 1.50));

ALTER TABLE public.attendance_allocations
  DROP CONSTRAINT IF EXISTS attendance_allocations_status_check,
  DROP CONSTRAINT IF EXISTS attendance_allocations_work_fraction_check;

ALTER TABLE public.attendance_allocations
  ADD CONSTRAINT attendance_allocations_status_check
    CHECK (status IN ('present', 'half_day', 'one_and_half', 'absent')),
  ADD CONSTRAINT attendance_allocations_work_fraction_check
    CHECK (work_fraction IN (0.00, 0.50, 1.00, 1.50));

-- ============================================================================
-- PaintTrack Atomic Settlement Payment RPC (Migration 003)
-- Runs inside a single PostgreSQL transaction with idempotency via
-- client_request_id so double-taps or network retries never duplicate payments.
-- ============================================================================

CREATE OR REPLACE FUNCTION public.record_worker_payment(
  p_payment_id UUID,
  p_client_request_id UUID,
  p_settlement_id UUID,
  p_worker_id UUID,
  p_amount_paise BIGINT,
  p_payment_date DATE,
  p_payment_method TEXT,
  p_receipt_number TEXT,
  p_note TEXT DEFAULT NULL
)
RETURNS public.worker_payments
LANGUAGE plpgsql
SECURITY INVOKER
AS $$
DECLARE
  v_contractor_id UUID := auth.uid();
  v_existing public.worker_payments;
  v_settlement public.weekly_settlements;
  v_new_payment public.worker_payments;
  v_total_paid BIGINT;
  v_net_due BIGINT;
  v_new_status TEXT;
BEGIN
  IF v_contractor_id IS NULL THEN
    RAISE EXCEPTION 'Authentication required';
  END IF;

  IF p_amount_paise <= 0 THEN
    RAISE EXCEPTION 'Payment amount must be greater than zero';
  END IF;

  -- Idempotency check: return existing row if client_request_id already committed
  SELECT * INTO v_existing
  FROM public.worker_payments
  WHERE contractor_id = v_contractor_id
    AND client_request_id = p_client_request_id;

  IF FOUND THEN
    RETURN v_existing;
  END IF;

  -- Lock settlement row for update (prevents concurrent overpayment races)
  SELECT * INTO v_settlement
  FROM public.weekly_settlements
  WHERE id = p_settlement_id
    AND contractor_id = v_contractor_id
    AND worker_id = p_worker_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Settlement record not found for this contractor and worker';
  END IF;

  v_net_due := GREATEST(
    0,
    v_settlement.gross_earnings_paise
      - v_settlement.advances_applied_paise
      - v_settlement.previous_payments_paise
      - v_settlement.paid_amount_paise
  );

  IF p_amount_paise > v_net_due THEN
    RAISE EXCEPTION 'Payment (%) exceeds remaining payable (%)', p_amount_paise, v_net_due;
  END IF;

  INSERT INTO public.worker_payments (
    id, contractor_id, worker_id, settlement_id, client_request_id,
    receipt_number, amount_paise, payment_date, payment_method, note
  )
  VALUES (
    p_payment_id, v_contractor_id, p_worker_id, p_settlement_id, p_client_request_id,
    p_receipt_number, p_amount_paise, p_payment_date, p_payment_method, p_note
  )
  RETURNING * INTO v_new_payment;

  INSERT INTO public.payment_allocations (
    id, contractor_id, settlement_id, payment_id, allocation_type, amount_paise
  )
  VALUES (
    gen_random_uuid(), v_contractor_id, p_settlement_id, p_payment_id, 'payment_applied', p_amount_paise
  );

  v_total_paid := v_settlement.paid_amount_paise + p_amount_paise;
  IF (v_settlement.gross_earnings_paise
        - v_settlement.advances_applied_paise
        - v_settlement.previous_payments_paise
        - v_total_paid) <= 0 THEN
    v_new_status := 'paid';
  ELSIF v_total_paid > 0 THEN
    v_new_status := 'partially_paid';
  ELSE
    v_new_status := 'pending';
  END IF;

  UPDATE public.weekly_settlements
  SET paid_amount_paise = v_total_paid,
      status = v_new_status,
      version = version + 1
  WHERE id = p_settlement_id;

  INSERT INTO public.audit_logs (
    id, contractor_id, entity_type, entity_id, action, after_data, reason
  )
  VALUES (
    gen_random_uuid(),
    v_contractor_id,
    'worker_payment',
    p_payment_id,
    'create',
    jsonb_build_object(
      'settlement_id', p_settlement_id,
      'worker_id', p_worker_id,
      'amount_paise', p_amount_paise,
      'payment_method', p_payment_method,
      'new_settlement_status', v_new_status
    ),
    COALESCE(p_note, 'Weekly settlement payment recorded')
  );

  RETURN v_new_payment;
END;
$$;

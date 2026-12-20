# 03 — Business Rules & Worked Examples

All money calculations internally use **integer paise** (`₹1 = 100 paise`) to prevent floating-point rounding bugs. Display values are formatted in Indian Rupees (e.g., `₹3,825`).

> **Golden Principle:** Customer/project labour charge, worker wage, and contractor commission are ALWAYS tracked separately. Contractor commission is the contractor's calculated margin—**never** mixed with worker salary and **never** treated as cash already collected from the customer.

---

## 1. Daily Wage & Contractor Commission

### Formula
```text
commission_rate = customer_rate - worker_rate
```
- **Present (`work_fraction = 1.0`):**
  - `customer_charge = customer_rate`
  - `worker_earning  = worker_rate`
  - `commission      = customer_charge - worker_earning`
- **Absent (`work_fraction = 0.0`):**
  - `customer_charge = ₹0`
  - `worker_earning  = ₹0`
  - `commission      = ₹0`

**Validation:** `customer_rate >= worker_rate >= 0` (see Assumption A4 in [08-risks-and-assumptions.md](08-risks-and-assumptions.md) — negative commission is blocked in MVP to avoid data-entry mistakes).

### Worked Examples
| Example | Worker | Customer Rate | Worker Rate | Status | Customer Charge | Worker Earning | Commission |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **1. Standard Painter** | Ramesh | ₹950 | ₹850 | Present | ₹950 | ₹850 | ₹100 |
| **2. Helper** | Raju | ₹650 | ₹550 | Present | ₹650 | ₹550 | ₹100 |
| **3. Absent Day** | Mahesh | ₹950 | ₹850 | Absent | ₹0 | ₹0 | ₹0 |

---

## 2. Half-Day Calculation (Configurable in Settings)

Configurable in `profiles`:
1. **`percent` (Default = `50%`):** Applies `half_day_percent` to both `customer_rate` and `worker_rate`, rounded to `rounding_unit_paise` (default nearest `₹1`, optional exact paisa or nearest `₹5`).
2. **`fixed_amount`:** Uses a contractor-configured fixed half-day worker wage override (e.g., `₹450`) and proportional/matching rule for customer charge *(Assumption A3: default UI shows simple `50%` / `60%` / `Custom %` and optional fixed deduction to avoid confusion)*.

Formula (Default `percent` mode):
```text
half_worker_earning  = round((worker_rate   * half_day_percent) / 100, rounding_unit)
half_customer_charge = round((customer_rate * half_day_percent) / 100, rounding_unit)
half_commission      = half_customer_charge - half_worker_earning
```

### Worked Examples
1. **Default 50% (Exact even amount):** Ramesh (`₹950` customer / `₹850` worker), Half-day at 50%:
   - Customer charge = `₹475`
   - Worker earning = `₹425`
   - Commission = `₹475 - ₹425 = ₹50`
2. **Default 50% (Odd rupee amount):** Suresh (`₹951` customer / `₹851` worker), Half-day at 50%:
   - With `rounding_unit = ₹0.01` (exact paisa): Customer = `₹475.50`, Worker = `₹425.50`, Commission = `₹50.00`.
   - With `rounding_unit = ₹1` (standard half-up): Customer = `₹476`, Worker = `₹426`, Commission = `₹50`.
3. **Custom 60% setting:** Shiva (`₹1,000` customer / `₹800` worker), Half-day at 60%:
   - Customer charge = `₹600`
   - Worker earning = `₹480`
   - Commission = `₹600 - ₹480 = ₹120`

---

## 3. Rate Precedence (Project-Specific & Worker Rates)

When marking attendance for a worker at a site on a given date, the effective daily rate is resolved in this order:
1. **`site_assignments` override** (if set on that specific assignment)
2. **`work_sites.override_customer_rate_paise`** (for customer rate only, if set on that house/project)
3. **`workers` default rate** (`customer_rate_paise` / `worker_rate_paise`)

### Worked Examples
1. **No override:** Ramesh default `₹950 / ₹850` at Ali's House (no site override) → uses `₹950 / ₹850` (commission `₹100`).
2. **Project customer rate override:** Mohammed's House has `override_customer_rate = ₹1,000`. Ramesh works there → Customer = `₹1,000`, Worker = `₹850`, Commission = `₹150`.
3. **Special assignment override:** For a difficult ceiling job, Ramesh has assignment override `₹1,050 / ₹900` → Customer = `₹1,050`, Worker = `₹900`, Commission = `₹150`.

---

## 4. Historical Rate Preservation

Whenever attendance is saved, PaintTrack copies (`snapshots`) `customer_rate`, `worker_rate`, `commission_rate`, and `half_day_method_snapshot` directly into `attendance_allocations`.

**Rule:** Changing a worker's rate today MUST add a row in `worker_rate_history` and update `workers` only. Past `attendance_records` and `attendance_allocations` are **never** recalculated with the new rate.

### Worked Examples
1. **Mid-week raise:**
   - Mon–Wed (old rate `₹950 / ₹850`): 3 full days = `₹2,550` worker, `₹300` commission.
   - Thu morning: Contractor raises Ramesh to `₹1,000 / ₹900`.
   - Thu–Sat (new rate `₹1,000 / ₹900`): 3 full days = `₹2,700` worker, `₹300` commission.
   - Weekly total = `₹2,550 + ₹2,700 = ₹5,250` (NOT `6 × ₹900 = ₹5,400`).
2. **Old report check:** Viewing last month's report after raising rates today still shows last month at `₹850/day`.

---

## 5. Multiple Work Sites & Assignment Rules

One worker profile is reused across all sites and dates—never duplicated.

**Conflict Rule:**
- A worker **cannot** be assigned to two active sites for the same `shift_slot` (`full_day` vs `full_day`, or `morning` vs `morning`).
- Active `SUM(planned_fraction)` for a worker on a single `assignment_date` cannot exceed `1.00`.

### Worked Examples
1. **Standard split of 6 workers (20-12-2026):**
   - Ali's House (`full_day`): Ramesh, Suresh, Mahesh (`3` workers).
   - Mohammed's House (`full_day`): Raju, Shiva, Kumar (`3` workers).
   - Total unique workers assigned = `6`.
2. **Accidental double assignment (Blocked):**
   - Contractor tries to assign Ramesh (`full_day`) to Mohammed's House when Ramesh is already `full_day` at Ali's House on `20-12-2026`.
   - App blocks it and shows: *"Ramesh is already assigned to Ali's House on 20-12-2026. Choose Split Shift to move afternoon work."*
3. **Different dates (Allowed):**
   - Ramesh works at Ali's House on `20-12-2026` and Mohammed's House on `21-12-2026` using the same worker record.

---

## 6. Split-Shift Attendance (Anti Double-Counting)

When a worker visits two sites on the same day:
- Create two `site_assignments` (`morning` = `0.50`, `afternoon` = `0.50`).
- Both map to **one** `attendance_records` header for `(worker_id, work_date)`.
- Total `work_fraction` for the day = `SUM(allocations.work_fraction)` (`<= 1.00`).
- Day status:
  - `total_fraction = 1.00` → `present`
  - `total_fraction = 0.50` → `half_day`
  - `total_fraction = 0.00` → `absent`

### Worked Examples
1. **Morning + Afternoon at two sites (different customer rates):**
   - Worker: Ramesh (`worker_rate = ₹850`).
   - Morning: Ali's House (`customer_rate = ₹950`), Present (`0.50`) → Worker `₹425`, Customer `₹475`, Commission `₹50`.
   - Afternoon: Mohammed's House (`customer_rate = ₹1,000`), Present (`0.50`) → Worker `₹425`, Customer `₹500`, Commission `₹75`.
   - **Central Register (1 row for Ramesh):** `Present (1.0)`, Worker **`₹850`** (not ₹1,700!), Customer `₹975`, Commission `₹125`.
2. **Morning Present, Afternoon Absent:**
   - Morning: Ali's House (`0.50`) → Worker `₹425`, Customer `₹475`, Commission `₹50`.
   - Afternoon: Mohammed's House (`0.00` Absent) → Worker `₹0`, Customer `₹0`, Commission `₹0`.
   - **Central Register:** `Half-day (0.5)`, Worker `₹425`, Commission `₹50`.
3. **Both shifts Absent:**
   - Total = `0.00` → `Absent`, Worker `₹0`, Commission `₹0`.

---

## 7. Advance Management

- Every advance is stored as an independent row in `worker_advances` with payment method (`cash`, `upi`, `other`), date, optional note, and unique `client_request_id`.
- **Available unapplied advance** for a worker up to `week_end_date`:
  ```text
  unapplied_advance = SUM(advances where advance_date <= week_end_date)
                    - SUM(payment_allocations where type = 'advance_deduction')
  ```
- **Correction rule:** Advances are never deleted. Fixing a mistake creates a reversal row (`is_reversal = true`, negative `amount_paise`) + audit log, and optionally a new correct entry.

### Worked Examples
1. **Single advance:** Ramesh takes `₹500` cash on Tuesday. Unapplied advance = `₹500`.
2. **Wrong amount corrected:** Contractor entered `₹800` instead of `₹500`. Reverses `₹800` (`-₹800` row + audit log reason *"Entered wrong amount"*), records new `+₹500` advance. Net balance = `₹500`.
3. **Advance exceeds weekly earnings (Carry-forward):** Ramesh earns `₹1,700` this week but took `₹2,000` advance.
   - Deducted this week = `₹1,700` (payable = `₹0`, status = `PAID`).
   - Remaining advance carried forward to next week = **`₹300`**.

---

## 8. Weekly Salary Settlement

Aggregates a worker's `attendance_records` across **ALL work sites** for `[week_start_date .. week_end_date]`.

### Formula
```text
gross_earnings     = SUM(attendance_records.total_worker_earning_paise)
advance_deductible = MIN(gross_earnings - previous_payments, unapplied_advances)
net_payable        = MAX(0, gross_earnings - advance_deductible - previous_payments)
```

### Status Rules
- `paid_total == 0` AND `net_payable > 0` → **`PENDING`**
- `paid_total > 0` AND `net_payable > 0` → **`PARTIALLY PAID`**
- `net_payable == 0` (and settled) → **`PAID`**

### Worked Examples

#### Example A: Spec Standard Example (Ramesh)
- Mon–Tue: Full (`₹850 × 2 = ₹1,700`)
- Wed: Half-day (`₹425`)
- Thu–Fri: Full (`₹850 × 2 = ₹1,700`)
- Sat: Absent (`₹0`)
- Counts: `4` full days, `1` half-day, `1` absent day.
- Gross earnings = **`₹3,825`**
- Advance already given = **`₹500`**
- Previous payment = **`₹0`**
- **Final payable = `₹3,825 - ₹500 = ₹3,325`** → Status: `PENDING` until paid.

#### Example B: Multiple Partial Payments in Same Week
- Continuing Example A (`₹3,325` payable):
  - Saturday evening: Contractor pays `₹2,000` (Cash). Remaining = **`₹1,325`**. Status = **`PARTIALLY PAID`**.
  - Sunday morning: Contractor pays `₹1,325` (UPI). Remaining = **`₹0`**. Status = **`PAID`**.
  - Both payments appear separately in Payment History with unique receipt numbers.

#### Example C: Multi-Site Week (No Double-Pay)
- Suresh (`₹800/day`) works Mon–Wed at Ali's House (`3 × ₹800 = ₹2,400`), Thu split-shift Morning Ali's + Afternoon Mohammed's (`₹400 + ₹400 = ₹800`), Fri–Sat at Mohammed's House (`2 × ₹800 = ₹1,600`).
- Weekly Settlement calculates **`6` days = `₹4,800`** (NOT separated per house with duplicated rows).

---

## 9. Contractor Commission Report

Calculated strictly from `attendance_allocations` (which excludes absent days automatically).

```text
total_project_labour_charges = SUM(customer_charge_paise)
total_worker_payments        = SUM(worker_earning_paise)
contractor_commission        = total_project_labour_charges - total_worker_payments
```

### Worked Example (Monthly / Site Summary)
| Description | Amount |
| --- | --- |
| Total project labour charges | ₹28,500 |
| Total painter/helper payments | ₹25,500 |
| **Contractor commission (calculated margin)** | **₹3,000** |

> **Display Rule:** Always include a clear note on the Commission Report: *"Calculated margin from attendance — not cash collected from customers."*

---

## 10. Corrections & Audit Rules

| Action | Allowed? | Behavior |
| --- | --- | --- |
| Edit attendance for an **unsettled** day | Yes (with confirmation) | Recomputes `attendance_records` totals, increments `version`, writes `audit_logs` (`before_data`, `after_data`, `reason`). |
| Edit attendance for an **already-settled** week | Yes (with strong warning) | Logs to `audit_logs`, shows adjustment delta on worker's pending balance rather than modifying past payment receipts. |
| Change worker's daily rate | Yes | Inserts `worker_rate_history`, updates `workers` default rate only. Past records untouched. |
| Fix wrong advance or payment | Yes (reversal) | Creates reversal entry (`is_reversal = true`) + audit log. Never deletes original transaction. |
| Double-tap "Save Payment" | Prevented | UI button disabled while loading + unique `client_request_id` rejected silently as duplicate on DB. |
| Delete worker with attendance history | Blocked | Offer **"Mark Inactive"** instead. |

---

## 11. Validation Summary Table

| Field / Rule | Validation |
| --- | --- |
| Worker full name | Required, trimmed, min 2 characters |
| Worker mobile | Optional; if entered, 10 digits (Indian mobile) |
| Customer & worker rates | Required, numeric, `>= 0`, `customer_rate >= worker_rate` |
| Assignment duplicate | No active overlap for same `(worker, date, shift_slot)`; daily total fraction `<= 1.00` |
| Work site dates | `end_date` (if set) `>= start_date` |
| Advance amount | Required, `> 0` |
| Payment amount | Required, `> 0`, warn/block if `> pending_amount` (prevent accidental overpayment) |
| Payment method | Must be `cash`, `upi`, or `other` |

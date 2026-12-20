# 02 — Database Design (Supabase PostgreSQL + Drift SQLite)

## 1. Core Database Conventions

| Convention | Rule | Why |
| --- | --- | --- |
| **Primary Keys** | `UUID` (`uuid` v4, client-generated) | Offline creation never collides with cloud IDs. |
| **Tenant Ownership** | `contractor_id UUID NOT NULL REFERENCES auth.users(id)` on every user-owned table | Clean, fast, unambiguous RLS policy (`contractor_id = auth.uid()`). |
| **Money Representation** | **`BIGINT` integer paise** (e.g., `₹850.00 = 85000`, `₹425.50 = 42550`) | Zero floating-point rounding bugs in Dart, SQLite, or PostgreSQL. *(Flagged as Assumption A2 in [08-risks-and-assumptions.md](08-risks-and-assumptions.md)).* |
| **Dates & Timestamps** | Calendar work dates use `DATE` (`YYYY-MM-DD`, contractor's local IST date). Audit/sync timestamps use `TIMESTAMPTZ` in UTC. | Prevents midnight timezone shifts between UTC servers and IST (`+05:30`). |
| **No Silent Deletes** | Use `is_active BOOLEAN` for master data and `is_voided`/`deleted_at` or reversal entries for transactions. | Preserves years of notebook history and audit integrity. |
| **Conflict & Sync Fields** | Every synced table has `created_at`, `updated_at`, `version INT NOT NULL DEFAULT 1`. | Enables optimistic concurrency check and incremental pull sync. |
| **Idempotency** | Financial & mutation records carry `client_request_id UUID UNIQUE`. | Prevents duplicate payments/advances on retries or double-taps. |

---

## 2. Entity-Relationship Diagram (All 13 Tables)

```mermaid
erDiagram
    profiles {
        uuid id PK
        text business_name
        text owner_name
        text phone
        text language_code
        text currency_code
        text half_day_method
        smallint half_day_percent
        smallint settlement_day
    }
    workers {
        uuid id PK
        uuid contractor_id FK
        text worker_code
        text full_name
        text phone
        text worker_type
        bigint customer_rate_paise
        bigint worker_rate_paise
        date joined_date
        boolean is_active
        int version
    }
    worker_rate_history {
        uuid id PK
        uuid contractor_id FK
        uuid worker_id FK
        bigint customer_rate_paise
        bigint worker_rate_paise
        date effective_from
        text reason
    }
    customers {
        uuid id PK
        uuid contractor_id FK
        text full_name
        text phone
        text notes
        boolean is_active
    }
    work_sites {
        uuid id PK
        uuid contractor_id FK
        uuid customer_id FK
        text site_name
        text address
        date start_date
        date end_date
        text status
        bigint override_customer_rate_paise
    }
    site_assignments {
        uuid id PK
        uuid contractor_id FK
        uuid work_site_id FK
        uuid worker_id FK
        date assignment_date
        text shift_slot
        numeric planned_fraction
        bigint override_customer_rate_paise
        bigint override_worker_rate_paise
    }
    attendance_records {
        uuid id PK
        uuid contractor_id FK
        uuid worker_id FK
        date work_date
        text day_status
        numeric total_fraction
        bigint total_customer_charge_paise
        bigint total_worker_earning_paise
        bigint total_commission_paise
        int version
    }
    attendance_allocations {
        uuid id PK
        uuid contractor_id FK
        uuid attendance_record_id FK
        uuid work_site_id FK
        uuid site_assignment_id FK
        date work_date
        text shift_slot
        text status
        numeric work_fraction
        bigint customer_rate_paise
        bigint worker_rate_paise
        bigint customer_charge_paise
        bigint worker_earning_paise
        bigint commission_paise
    }
    worker_advances {
        uuid id PK
        uuid contractor_id FK
        uuid worker_id FK
        uuid client_request_id
        bigint amount_paise
        date advance_date
        text payment_method
        text note
        boolean is_reversal
        uuid reverses_id FK
    }
    weekly_settlements {
        uuid id PK
        uuid contractor_id FK
        uuid worker_id FK
        date week_start_date
        date week_end_date
        bigint gross_earnings_paise
        bigint advances_applied_paise
        bigint previous_payments_paise
        bigint paid_amount_paise
        text status
    }
    worker_payments {
        uuid id PK
        uuid contractor_id FK
        uuid worker_id FK
        uuid settlement_id FK
        uuid client_request_id
        bigint amount_paise
        date payment_date
        text payment_method
        text note
        boolean is_reversal
        uuid reverses_id FK
    }
    payment_allocations {
        uuid id PK
        uuid contractor_id FK
        uuid payment_id FK
        uuid settlement_id FK
        uuid advance_id FK
        text allocation_type
        bigint amount_paise
    }
    audit_logs {
        uuid id PK
        uuid contractor_id FK
        text entity_type
        uuid entity_id
        text action
        jsonb before_data
        jsonb after_data
        text reason
        timestamptz created_at
    }

    workers ||--o{ worker_rate_history : "has rate history"
    customers ||--o{ work_sites : "owns"
    work_sites ||--o{ site_assignments : "has"
    workers ||--o{ site_assignments : "assigned to"
    workers ||--o{ attendance_records : "daily register"
    attendance_records ||--|{ attendance_allocations : "split across sites"
    work_sites ||--o{ attendance_allocations : "records"
    site_assignments o|--o{ attendance_allocations : "links"
    workers ||--o{ worker_advances : "receives"
    worker_advances o|--o| worker_advances : "reverses"
    workers ||--o{ weekly_settlements : "settled for"
    workers ||--o{ worker_payments : "paid via"
    worker_payments o|--o| worker_payments : "reverses"
    weekly_settlements ||--o{ worker_payments : "receives"
    worker_payments ||--o{ payment_allocations : "allocates"
    weekly_settlements ||--o{ payment_allocations : "applies to"
    worker_advances o|--o{ payment_allocations : "deducted by"
```

---

## 3. Supabase PostgreSQL Table Specifications

### 3.1 `profiles`
One row per contractor account (`id = auth.users.id`). Auto-created via DB trigger on `auth.users` insert (or on first setup upsert).

| Column | Type | Constraints | Default |
| --- | --- | --- | --- |
| `id` | `UUID` | PK, FK → `auth.users(id)` | — |
| `contractor_id` | `UUID` | NOT NULL, CHECK (`contractor_id = id`) | `id` |
| `owner_name` | `TEXT` | NOT NULL | `''` |
| `business_name` | `TEXT` | NOT NULL | `'PaintTrack'` |
| `phone` | `TEXT` | NULL | — |
| `language_code` | `TEXT` | NOT NULL, CHECK (`language_code IN ('en','kn')`) | `'en'` |
| `currency_code` | `TEXT` | NOT NULL | `'INR'` |
| `half_day_method` | `TEXT` | NOT NULL, CHECK (`half_day_method IN ('percent','fixed_amount')`) | `'percent'` |
| `half_day_percent` | `SMALLINT` | NOT NULL, CHECK (`half_day_percent BETWEEN 1 AND 100`) | `50` |
| `half_day_fixed_paise` | `BIGINT` | NULL, CHECK (`half_day_fixed_paise >= 0`) | — |
| `rounding_unit_paise` | `INT` | NOT NULL, CHECK (`rounding_unit_paise IN (1, 100, 500)`) | `100` (₹1) |
| `settlement_day` | `SMALLINT` | NOT NULL, CHECK (`settlement_day BETWEEN 1 AND 7`) | `7` (Sunday, ISO 1=Mon..7=Sun) |
| `version` | `INT` | NOT NULL | `1` |
| `created_at` | `TIMESTAMPTZ` | NOT NULL | `now()` |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL | `now()` |

### 3.2 `workers`
| Column | Type | Constraints | Notes |
| --- | --- | --- | --- |
| `id` | `UUID` | PK | Client-generated UUID v4 |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` | Tenant key |
| `worker_code` | `TEXT` | NOT NULL, UNIQUE(`contractor_id`,`worker_code`) | Auto-generated (e.g., `PT-001`) |
| `full_name` | `TEXT` | NOT NULL | Required |
| `phone` | `TEXT` | NULL | Optional |
| `worker_type` | `TEXT` | NOT NULL, CHECK (`worker_type IN ('painter','helper')`) | Painter or Helper |
| `customer_rate_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) | Default daily rate billed to customer |
| `worker_rate_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) | Default daily payable to worker |
| `commission_rate_paise` | `BIGINT` | GENERATED/CHECK (`customer_rate_paise - worker_rate_paise`) | Must be `>= 0` (see Assumption A4) |
| `joined_date` | `DATE` | NOT NULL | Date added |
| `is_active` | `BOOLEAN` | NOT NULL DEFAULT `true` | Soft archive; never delete workers with history |
| `version` | `INT` | NOT NULL DEFAULT `1` | Conflict detection |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL | UTC |

**Indexes:** `(contractor_id, is_active)`, `(contractor_id, full_name)`.

### 3.3 `worker_rate_history`
Immutable log created whenever a worker is added or their default rate changes.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `customer_rate_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) |
| `worker_rate_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) |
| `commission_rate_paise` | `BIGINT` | NOT NULL, CHECK (`= customer_rate_paise - worker_rate_paise`) |
| `effective_from` | `DATE` | NOT NULL |
| `reason` | `TEXT` | NULL |
| `created_at` | `TIMESTAMPTZ` | NOT NULL DEFAULT `now()` |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL DEFAULT `now()` |

**Index:** `(contractor_id, worker_id, effective_from DESC)`.

### 3.4 `customers`
| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `full_name` | `TEXT` | NOT NULL |
| `phone` | `TEXT` | NULL |
| `address` | `TEXT` | NULL |
| `notes` | `TEXT` | NULL |
| `is_active` | `BOOLEAN` | NOT NULL DEFAULT `true` |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Index:** `(contractor_id, is_active, full_name)`.

### 3.5 `work_sites`
| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `customer_id` | `UUID` | NOT NULL, FK → `customers(id)` |
| `site_name` | `TEXT` | NOT NULL (e.g., `"Ali's House"`) |
| `address` | `TEXT` | NULL |
| `start_date` | `DATE` | NOT NULL |
| `end_date` | `DATE` | NULL, CHECK (`end_date IS NULL OR end_date >= start_date`) |
| `status` | `TEXT` | NOT NULL, CHECK (`status IN ('active','completed')`) |
| `override_customer_rate_paise` | `BIGINT` | NULL, CHECK (`override_customer_rate_paise IS NULL OR >= 0`) |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Indexes:** `(contractor_id, status)`, `(contractor_id, customer_id)`.

> **Note:** Project-specific rate overrides are optional. If `override_customer_rate_paise` is set on `work_sites`, it overrides the worker's default `customer_rate_paise` for that house (unless further overridden on `site_assignments`).

### 3.6 `site_assignments`
Assigns an existing worker to a work site for a specific date and shift slot. Reusable across sites on different dates without duplicating worker profiles.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `work_site_id` | `UUID` | NOT NULL, FK → `work_sites(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `assignment_date` | `DATE` | NOT NULL |
| `shift_slot` | `TEXT` | NOT NULL, CHECK (`shift_slot IN ('full_day','morning','afternoon')`) |
| `planned_fraction` | `NUMERIC(3,2)` | NOT NULL, CHECK (`planned_fraction IN (0.50, 1.00)`) |
| `override_customer_rate_paise` | `BIGINT` | NULL |
| `override_worker_rate_paise` | `BIGINT` | NULL |
| `is_active` | `BOOLEAN` | NOT NULL DEFAULT `true` |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Unique Constraints & Indexes:**
- Partial unique index: `(contractor_id, worker_id, assignment_date, shift_slot)` WHERE `is_active = true` (prevents assigning the same worker to two sites for the same shift!).
- App/DB trigger check: Active `SUM(planned_fraction)` for `(contractor_id, worker_id, assignment_date)` cannot exceed `1.00`.
- Index: `(contractor_id, assignment_date, work_site_id)`.

### 3.7 `attendance_records` (Central Attendance Register Header)
**One row per worker per day** — guarantees no duplicate daily attendance or double-counting across multiple work sites.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `work_date` | `DATE` | NOT NULL |
| `day_status` | `TEXT` | NOT NULL, CHECK (`day_status IN ('present','half_day','absent')`) |
| `total_fraction` | `NUMERIC(3,2)` | NOT NULL, CHECK (`total_fraction IN (0.00, 0.50, 1.00)`) |
| `total_customer_charge_paise` | `BIGINT` | NOT NULL DEFAULT `0`, CHECK (`>= 0`) |
| `total_worker_earning_paise` | `BIGINT` | NOT NULL DEFAULT `0`, CHECK (`>= 0`) |
| `total_commission_paise` | `BIGINT` | NOT NULL DEFAULT `0`, CHECK (`= total_customer_charge_paise - total_worker_earning_paise`) |
| `notes` | `TEXT` | NULL |
| `is_locked_by_settlement` | `BOOLEAN` | NOT NULL DEFAULT `false` |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Unique Constraint:** `UNIQUE (contractor_id, worker_id, work_date)`.
**Indexes:** `(contractor_id, work_date)`, `(contractor_id, worker_id, work_date DESC)`.

> **Why store `total_*_paise` here?** To keep Central Register & Dashboard queries fast offline while guaranteeing consistency: these totals are always recomputed inside the same local/DB transaction from `attendance_allocations`.

### 3.8 `attendance_allocations` (Site-Wise & Split-Shift Breakdown + Rate Snapshot)
Stores each site entry for a worker's day. Normal single-site day = 1 row. Split-shift (Morning Ali's House + Afternoon Mohammed's House) = 2 rows.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `attendance_record_id` | `UUID` | NOT NULL, FK → `attendance_records(id)` |
| `work_site_id` | `UUID` | NOT NULL, FK → `work_sites(id)` |
| `site_assignment_id` | `UUID` | NULL, FK → `site_assignments(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `work_date` | `DATE` | NOT NULL |
| `shift_slot` | `TEXT` | NOT NULL, CHECK (`shift_slot IN ('full_day','morning','afternoon')`) |
| `status` | `TEXT` | NOT NULL, CHECK (`status IN ('present','half_day','absent')`) |
| `work_fraction` | `NUMERIC(3,2)` | NOT NULL, CHECK (`work_fraction IN (0.00, 0.50, 1.00)`) |
| `customer_rate_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) — **snapshot** |
| `worker_rate_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) — **snapshot** |
| `commission_rate_paise` | `BIGINT` | NOT NULL — **snapshot** |
| `half_day_method_snapshot` | `TEXT` | NOT NULL — **snapshot of setting used** |
| `customer_charge_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) |
| `worker_earning_paise` | `BIGINT` | NOT NULL, CHECK (`>= 0`) |
| `commission_paise` | `BIGINT` | NOT NULL |
| `is_active` | `BOOLEAN` | NOT NULL DEFAULT `true` |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Unique Constraint:** Partial unique `(contractor_id, worker_id, work_date, shift_slot)` WHERE `is_active = true`.
**Indexes:** `(contractor_id, work_date, work_site_id)`, `(attendance_record_id)`.

### 3.9 `worker_advances`
Append-only ledger of advances given to workers. Corrections insert a reversal row (`is_reversal = true`, negative `amount_paise`, `reverses_id` pointing to original) + audit log.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `client_request_id` | `UUID` | NOT NULL, UNIQUE (idempotency) |
| `amount_paise` | `BIGINT` | NOT NULL, CHECK (`amount_paise <> 0`) |
| `advance_date` | `DATE` | NOT NULL |
| `payment_method` | `TEXT` | NOT NULL, CHECK (`payment_method IN ('cash','upi','other')`) |
| `note` | `TEXT` | NULL |
| `is_reversal` | `BOOLEAN` | NOT NULL DEFAULT `false` |
| `reverses_id` | `UUID` | NULL, FK → `worker_advances(id)` |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Index:** `(contractor_id, worker_id, advance_date DESC)`.

### 3.10 `weekly_settlements`
Represents a worker's settlement snapshot for a specific week period.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `week_start_date` | `DATE` | NOT NULL |
| `week_end_date` | `DATE` | NOT NULL, CHECK (`week_end_date >= week_start_date`) |
| `full_days_count` | `INT` | NOT NULL DEFAULT `0` |
| `half_days_count` | `INT` | NOT NULL DEFAULT `0` |
| `absent_days_count` | `INT` | NOT NULL DEFAULT `0` |
| `gross_earnings_paise` | `BIGINT` | NOT NULL DEFAULT `0` |
| `advances_applied_paise` | `BIGINT` | NOT NULL DEFAULT `0` |
| `previous_payments_paise` | `BIGINT` | NOT NULL DEFAULT `0` |
| `paid_amount_paise` | `BIGINT` | NOT NULL DEFAULT `0` |
| `status` | `TEXT` | NOT NULL, CHECK (`status IN ('pending','partially_paid','paid')`) |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Unique Constraint:** `UNIQUE (contractor_id, worker_id, week_start_date, week_end_date)`.
**Index:** `(contractor_id, week_start_date, status)`.

### 3.11 `worker_payments`
Append-only payment transactions (supports multiple partial payments per week and duplicate-tap protection).

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `worker_id` | `UUID` | NOT NULL, FK → `workers(id)` |
| `settlement_id` | `UUID` | NULL, FK → `weekly_settlements(id)` |
| `client_request_id` | `UUID` | NOT NULL, UNIQUE (idempotency) |
| `receipt_number` | `TEXT` | NOT NULL |
| `amount_paise` | `BIGINT` | NOT NULL, CHECK (`amount_paise <> 0`) |
| `payment_date` | `DATE` | NOT NULL |
| `payment_method` | `TEXT` | NOT NULL, CHECK (`payment_method IN ('cash','upi','other')`) |
| `note` | `TEXT` | NULL |
| `is_reversal` | `BOOLEAN` | NOT NULL DEFAULT `false` |
| `reverses_id` | `UUID` | NULL, FK → `worker_payments(id)` |
| `version` | `INT` | NOT NULL DEFAULT `1` |
| `created_at` / `updated_at` | `TIMESTAMPTZ` | NOT NULL |

**Indexes:** `(contractor_id, worker_id, payment_date DESC)`, `(contractor_id, settlement_id)`.

### 3.12 `payment_allocations`
Links exact amounts of payments and advances to a `weekly_settlement` so advances are **never deducted twice** and partial payments reconcile cleanly.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `settlement_id` | `UUID` | NOT NULL, FK → `weekly_settlements(id)` |
| `payment_id` | `UUID` | NULL, FK → `worker_payments(id)` |
| `advance_id` | `UUID` | NULL, FK → `worker_advances(id)` |
| `allocation_type` | `TEXT` | NOT NULL, CHECK (`allocation_type IN ('advance_deduction','payment_applied')`) |
| `amount_paise` | `BIGINT` | NOT NULL, CHECK (`amount_paise <> 0`) |
| `created_at` | `TIMESTAMPTZ` | NOT NULL DEFAULT `now()` |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL DEFAULT `now()` |

**Check Constraint:** Exactly one of `payment_id` or `advance_id` is NOT NULL matching `allocation_type`.
**Indexes:** `(contractor_id, settlement_id)`, `(contractor_id, advance_id)`, `(contractor_id, payment_id)`.

### 3.13 `audit_logs`
Append-only trail for rate changes, attendance edits, advance/payment corrections, and conflict resolutions.

| Column | Type | Constraints |
| --- | --- | --- |
| `id` | `UUID` | PK |
| `contractor_id` | `UUID` | NOT NULL, FK → `auth.users(id)` |
| `entity_type` | `TEXT` | NOT NULL (e.g., `'attendance_record'`, `'worker'`, `'advance'`, `'payment'`) |
| `entity_id` | `UUID` | NOT NULL |
| `action` | `TEXT` | NOT NULL (`'create'`, `'update'`, `'reverse'`, `'archive'`, `'conflict_resolved'`) |
| `before_data` | `JSONB` | NULL |
| `after_data` | `JSONB` | NULL |
| `reason` | `TEXT` | NULL |
| `created_at` | `TIMESTAMPTZ` | NOT NULL DEFAULT `now()` |

**Index:** `(contractor_id, entity_type, entity_id, created_at DESC)`.

---

## 4. Row Level Security (RLS) Policies

RLS is **enabled on ALL 13 tables**. No anonymous (`anon`) access is allowed on any table.

Standard policy template for user-owned tables:
```sql
ALTER TABLE <table> ENABLE ROW LEVEL SECURITY;

CREATE POLICY "<table>_select_own" ON <table>
  FOR SELECT TO authenticated
  USING (contractor_id = auth.uid());

CREATE POLICY "<table>_insert_own" ON <table>
  FOR INSERT TO authenticated
  WITH CHECK (contractor_id = auth.uid());

CREATE POLICY "<table>_update_own" ON <table>
  FOR UPDATE TO authenticated
  USING (contractor_id = auth.uid())
  WITH CHECK (contractor_id = auth.uid());
```

**Strict immutability rules (NO DELETE policies):**
- `workers`, `customers`, `work_sites`, `site_assignments`, `attendance_records`, `attendance_allocations`, `weekly_settlements`, `worker_advances`, `worker_payments`, `payment_allocations`, `worker_rate_history`, `audit_logs` have **NO `DELETE` policy** (hard deletes blocked at DB level).
- Append-only tables (`worker_rate_history`, `worker_advances`, `worker_payments`, `payment_allocations`, `audit_logs`) have **NO `UPDATE` policy** either — corrections must be new reversal/adjustment rows!

---

## 5. Drift (SQLite) Local Schema Mapping

Drift mirrors all 13 Supabase tables so the entire app works offline with full relational integrity (`PRAGMA foreign_keys = ON`).

### Type Mapping
| PostgreSQL | Drift / SQLite | Notes |
| --- | --- | --- |
| `UUID` | `TEXT` | Lowercase UUID v4 string |
| `BIGINT` (paise) | `INTEGER` | SQLite integers are 64-bit signed (plenty for INR paise) |
| `NUMERIC(3,2)` | `REAL` (or `INTEGER` basis units: `0, 50, 100`) | We will store `fraction_bp` (`0, 50, 100`) in Drift to avoid any float comparison bug! |
| `BOOLEAN` | `INTEGER` (`0`/`1`) | Drift `BoolColumn` |
| `DATE` | `TEXT` (`YYYY-MM-DD`) | Sortable & timezone-safe |
| `TIMESTAMPTZ` | `TEXT` (ISO-8601 UTC) | Consistent ordering & parsing |
| `JSONB` | `TEXT` (JSON string) | Serialized/deserialized in Dart |

### Extra Local-Only Columns (on all 13 mirrored tables)
| Column | Type | Purpose |
| --- | --- | --- |
| `sync_status` | `TEXT` | `'synced'`, `'pending'`, `'conflict'`, `'failed'` |
| `server_version` | `INTEGER` | Last known remote `version` (`NULL` if never uploaded) |
| `last_synced_at` | `TEXT` | UTC ISO-8601 timestamp |
| `last_sync_error` | `TEXT` | Human-readable error message if push failed |

### Local-Only Tables (NOT pushed to Supabase)
1. **`sync_queue`**: `id`, `client_mutation_id`, `table_name`, `entity_id`, `operation` (`upsert`/`insert`), `payload_json`, `attempts`, `next_retry_at`, `status` (`queued`/`in_flight`/`failed`/`conflict`), `last_error`, `created_at`.
2. **`sync_metadata`**: `table_name` (PK), `last_pulled_at`, `last_push_success_at`.
3. **`app_preferences`**: `key` (PK), `value` (caches theme/language/active contractor ID prior to login).

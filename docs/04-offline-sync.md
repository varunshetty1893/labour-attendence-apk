# 04 — Offline Storage & Cloud Synchronization

## 1. Core Offline-First Principles

Painting sites often have **zero or unstable mobile data**. PaintTrack treats the local **Drift (SQLite)** database as the primary working store:
1. Every daily action (add worker, create site, assign workers, mark attendance, record advance, settle payment) **commits locally to SQLite immediately**.
2. The UI updates instantly from local Drift streams — **never blocks on internet**.
3. Cloud sync with **Supabase** runs automatically when internet returns (and in the background via Workmanager where supported), plus via a manual **SYNC NOW** button.
4. **Honesty Rule:** Never display `"Synced"` if `pending_sync_count > 0`, if any item failed, or if a conflict needs review.

---

## 2. Sync Architecture Flow

```mermaid
flowchart LR
    ACT["User Action\n(Offline or Online)"] --> TX["Drift Local TX\nWrite Row (pending) +\nAudit Log + sync_queue"]
    TX --> UI["UI Shows:\n'Saved on phone'"]
    TRIG["Trigger:\n1. Immediate (if online)\n2. Reconnect event\n3. Workmanager (15m)\n4. Manual SYNC NOW"] --> ENGINE["SyncEngine\n(single mutex lock)"]
    ENGINE --> PUSH["Phase A: Push Outbox\n(Strict FK Order)"]
    PUSH --> PULL["Phase B: Incremental Pull\n(updated_at > cursor - 5s)"]
    PULL --> MERGE["Safe Merge into Drift\n(Version Conflict Check)"]
    MERGE --> STATE["Update Sync Status Banner"]
```

---

## 3. UUIDs & Idempotency

| Mechanism | How It Prevents Duplicates |
| --- | --- |
| **Client-Generated UUID v4** | Every row gets its permanent PK on the phone before reaching Supabase. Retrying an upload sends the exact same `id`. |
| **`ON CONFLICT (id)` Upserts** | Supabase accepts repeated pushes of the same row cleanly without creating duplicates. |
| **`client_request_id` (UNIQUE)** | Mandatory on `worker_advances` and `worker_payments`. Even if a network timeout hides a successful server commit and the app retries with a new request, Postgres rejects any duplicate transaction with the same `client_request_id` (treated by client as success/already-synced). |
| **Single Sync Mutex** | Only one `SyncEngine` run executes at a time (prevents foreground sync and Workmanager from racing). |
| **UI Double-Tap Lock** | Riverpod `AsyncNotifier` disables submit buttons while writing locally. |

---

## 4. Push & Pull Ordering

### Phase A: Outbox Push (Strict Parent-First FK Order)
1. `profiles`
2. `customers`
3. `workers`
4. `worker_rate_history`
5. `work_sites`
6. `site_assignments`
7. `attendance_records`
8. `attendance_allocations`
9. `worker_advances`
10. `weekly_settlements`
11. `worker_payments`
12. `payment_allocations`
13. `audit_logs`

Each mutation runs with the user's Supabase JWT so **Row Level Security** is enforced on every single write.

### Phase B: Incremental Pull
For each table in the same FK order:
- Query Supabase: `WHERE contractor_id = auth.uid() AND updated_at >= (last_pulled_at - INTERVAL '5 seconds') ORDER BY updated_at ASC LIMIT 200` (paginated loop).
- The 5-second overlap window handles slight clock skew / in-flight commits without missing records.
- Because merges are idempotent by UUID + `version`, re-reading a row from the 5s overlap is harmless.
- Advance `sync_metadata.last_pulled_at` **only after** the page commits cleanly into Drift.

---

## 5. Conflict Detection & Resolution Rules

A **conflict** happens when:
- Local row has `sync_status = 'pending'` (modified offline on this phone) **AND**
- Cloud row has `server.version > local.server_version` (modified on another device or web session since this phone last synced).

We **never silently overwrite newer data**.

| Table Group | Resolution Policy | Why |
| --- | --- | --- |
| **Financial ledgers** (`worker_advances`, `worker_payments`, `payment_allocations`, `worker_rate_history`, `audit_logs`) | **Append-only** — never conflict on update! Duplicates ignored via `id` / `client_request_id`. | Financial transactions are immutable. Corrections are separate reversal rows. |
| **Attendance** (`attendance_records`, `attendance_allocations`, `weekly_settlements`) | **Manual Conflict Review** — keep local row intact, store remote snapshot in `last_sync_error` / conflict table, mark `sync_status = 'conflict'`, alert contractor to pick *"Keep My Entry"* or *"Use Cloud Entry"*. | Wrong attendance directly alters worker salaries. |
| **Master records** (`profiles`, `customers`, `workers`, `work_sites`, `site_assignments`) | **Detect & Prompt** (or safe field merge for non-rate fields; rate conflicts always prompt!). Logs resolution to `audit_logs`. | Prevents losing rate edits or site assignments. |

---

## 6. Retry & Exponential Backoff

| Attempt | Wait Before Retry | Notes |
| --- | --- | --- |
| 1 | Immediate | Right after local save (if online) |
| 2 | 5 seconds | Quick blip recovery |
| 3 | 15 seconds | Weak site signal |
| 4 | 45 seconds | Temporary outage |
| 5 | 2 minutes | Extended weak signal |
| 6 | 5 minutes | — |
| 7+ | 15 minutes (cap) | Stops spamming battery; wakes on reconnect or manual `SYNC NOW` |

### Error Classification
- **Transient (retry):** No internet, DNS failure, timeout, HTTP `408`, `429`, `5xx`.
- **Auth expired (`401`):** Attempt silent token refresh once; if revoked, prompt contractor to sign in again (**without deleting any pending local data!**).
- **Permanent validation / RLS error (`400`, `403`, `23xxx` constraint):** Stop retrying, mark item `status = 'failed'`, store readable message in `last_sync_error`, show alert in Settings → Backup & Sync.

---

## 7. Background Sync (Workmanager)

| Platform | Behavior | Caveat |
| --- | --- | --- |
| **Android** | `PeriodicWorkRequest` every 15 minutes (OS minimum) with `NetworkType.connected` constraint + one-time expedited sync task when connectivity returns. | Some OEM phones (Xiaomi/Vivo/Oppo) throttle background apps; app also syncs automatically on every app open/resume! |
| **iOS** | Registers `BGAppRefreshTask` via `workmanager` best-effort schedule. | iOS decides when to wake background tasks; primary reliability comes from immediate sync while open + connectivity listener + resume sync. |

---

## 8. Sync Status States (UI Contract)

```mermaid
stateDiagram-v2
    [*] --> Offline: No internet
    [*] --> OnlineSynced: Online & pending = 0
    OnlineSynced --> PendingChanges: Local write saved
    Offline --> PendingChanges: Local write saved
    PendingChanges --> Syncing: Internet available / SYNC NOW
    Offline --> Syncing: Reconnect detected
    Syncing --> OnlineSynced: All pushed & pulled (pending = 0)
    Syncing --> PendingChanges: Transient error (retry scheduled)
    Syncing --> SyncError: Permanent push failure
    Syncing --> ConflictReview: Version conflict detected
    ConflictReview --> Syncing: User resolves conflict
    SyncError --> Syncing: User taps SYNC NOW / fixes issue
```

| State | Badge Color | Icon | English Label | Kannada Label |
| --- | --- | --- | --- | --- |
| `ONLINE_SYNCED` | Green | `cloud_done` | All synced | ಎಲ್ಲಾ ಸಿಂಕ್ ಆಗಿದೆ |
| `OFFLINE` | Grey/Amber | `cloud_off` | Offline (saved on phone) | ಆಫ್‌ಲೈನ್ (ಫೋನ್‌ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ) |
| `SYNCING` | Blue | `sync` | Syncing… | ಸಿಂಕ್ ಆಗುತ್ತಿದೆ… |
| `PENDING_CHANGES` | Orange | `cloud_upload` | `N` waiting to sync | `N` ಸಿಂಕ್ ಬಾಕಿ ಇದೆ |
| `SYNC_ERROR` | Red | `error_outline` | Sync failed — tap to retry | ಸಿಂಕ್ ವಿಫಲ — ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ |
| `CONFLICT_NEEDS_REVIEW` | Red/Orange | `warning_amber` | Needs review (`N`) | ಪರಿಶೀಲನೆ ಅಗತ್ಯ (`N`) |

### Logout Safety Guard
If the contractor taps **Logout** while `pending_sync_count > 0`, show a clear warning:
- Option 1: **Sync Now First** (recommended)
- Option 2: **Keep Data & Stay Logged In**
- Option 3: **Logout Anyway** (requires explicit double confirmation; local DB rows are scoped by `contractor_id` and NOT wiped so the same account can recover them on next login).

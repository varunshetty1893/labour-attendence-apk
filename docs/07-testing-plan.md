# 07 — Testing Plan

## 1. Testing Pyramid

| Layer | Tooling | Goal |
| --- | --- | --- |
| **Unit Tests** | `flutter_test` | Verify 100% of wage, commission, half-day, split-shift, advance, settlement, and sync-backoff rules in pure Dart. |
| **Widget Tests** | `flutter_test` | Verify English & Kannada rendering, no overflow on 360dp phones, large font scaling, `>= 48dp` buttons, form validation. |
| **Integration Tests (Local DB + Sync)** | `flutter_test` + in-memory Drift SQLite + mock Supabase client | Verify SQLite FK constraints, atomic transactions, offline writes, queue retry, idempotency, conflict flagging. |
| **Backend / RLS Security Tests** | SQL script against Supabase (test project) | Verify strict two-account contractor isolation and no anonymous/hard-delete access. |
| **Manual QA** | Physical Android phone + iPhone (via macOS/Xcode) | Real airplane mode, OEM background sync, PDF printing with Kannada fonts, contractor usability check. |

---

## 2. Unit Test Matrix (Maps Directly to Spec Section 21)

| Test ID | Scenario | Input | Expected Result |
| --- | --- | --- | --- |
| `U-01` | Full-day wage & commission | `₹950` customer / `₹850` worker, Present | Worker `₹850`, Customer `₹950`, Commission `₹100` |
| `U-02` | Half-day 50% (even) | `₹950 / ₹850`, Half-day, `50%` | Worker `₹425`, Customer `₹475`, Commission `₹50` |
| `U-03` | Half-day 50% (odd rupee) | `₹951 / ₹851`, Half-day, rounding `₹1` vs `₹0.01` | `₹426 / ₹476 / ₹50` (nearest ₹1) or `₹425.50 / ₹475.50 / ₹50.00` (exact) |
| `U-04` | Half-day custom percentage | `₹1,000 / ₹800`, Half-day, `60%` | Worker `₹480`, Customer `₹600`, Commission `₹120` |
| `U-05` | Absent day | `₹950 / ₹850`, Absent | Worker `₹0`, Customer `₹0`, Commission `₹0` |
| `U-06` | Negative commission guard | `₹800` customer / `₹850` worker | Rejected with validation error |
| `U-07` | Different worker rates | Painter `₹950/₹850` + Helper `₹650/₹550` | Summed separately & accurately |
| `U-08` | Project-specific rate override | Worker `₹950/₹850`, site override `₹1,000` | Customer `₹1,000`, Worker `₹850`, Commission `₹150` |
| `U-09` | Multiple work sites on one date | 3 workers Ali's House + 3 Mohammed's House | 6 unique attendance rows, exact site-wise & central totals |
| `U-10` | Duplicate assignment block | Assign Ramesh full-day to 2 sites on same date | Blocked with overlap error |
| `U-11` | Split-shift attendance (full day) | Morning Ali's (`₹950/₹850`, 0.5) + Afternoon Mohammed's (`₹1,000/₹850`, 0.5) | 1 register row `Present (1.0)`, Worker `₹850`, Customer `₹975`, Commission `₹125` |
| `U-12` | Split-shift (half + absent) | Morning Present (`0.5`) + Afternoon Absent (`0.0`) | 1 register row `Half-day (0.5)`, Worker `₹425`, Commission `₹50` |
| `U-13` | Duplicate attendance prevention | Save same worker/date/slot twice | Single record updated, never duplicated |
| `U-14` | Weekly salary (Ramesh example) | 4 full + 1 half + 1 absent at `₹850` | Gross `₹3,825`; minus `₹500` advance = **`₹3,325` payable** |
| `U-15` | Advance carry-forward | Gross `₹1,700`, Advance `₹2,000` | Deduct `₹1,700`, Payable `₹0`, Carry-forward `₹300` |
| `U-16` | Advance reversal correction | `+₹800` then reverse `-₹800` then `+₹500` | Net advance `₹500`, audit log created |
| `U-17` | Multiple partial payments | Payable `₹3,325`: pay `₹2,000`, then `₹1,325` | After 1st: `PARTIALLY PAID` (`₹1,325` left). After 2nd: `PAID` (`₹0` left) |
| `U-18` | Overpayment guard | Pending `₹1,325`, attempt pay `₹1,500` | Blocked with clear message |
| `U-19` | Double-tap payment idempotency | Same `client_request_id` submitted twice | Only 1 payment row recorded |
| `U-20` | Historical rate preservation | Mon–Wed `₹850`, Thu raise to `₹900`, Thu–Sat `₹900` | Weekly total `₹5,250` (old days unchanged) |
| `U-21` | Commission report excludes absent | 10 full (`₹100` comm) + 3 absent | Total commission = `₹1,000` (not `₹1,300`) |
| `U-22` | Weekly settlement across multiple sites | Same worker at Site A, Site B, & split-shift | Calculated once across all sites (zero double pay) |

---

## 3. Offline & Sync Integration Tests

| Test ID | Scenario | Expected Result |
| --- | --- | --- |
| `S-01` | Create worker, site, attendance, advance, payment offline | All saved immediately in Drift with `sync_status = 'pending'`; `pending_count` matches exact row count. |
| `S-02` | Sync push FK order | Parent rows (`customers`, `workers`, `work_sites`) push before children (`attendance_allocations`, `payment_allocations`). |
| `S-03` | Retry with exponential backoff | Transient 500/timeout keeps row `pending`, increases attempt count & schedules delay (`5s, 15s, ...`). |
| `S-04` | Duplicate sync prevention | Re-sending already-committed mutation with same `id` / `client_request_id` creates 0 duplicate rows. |
| `S-05` | Version conflict detection | Remote `version > local.server_version` while local row is `pending` flags `sync_status = 'conflict'` without overwriting. |
| `S-06` | Pull cursor overlap (5s) | Row updated right at boundary is pulled cleanly with no gaps and no duplicates. |
| `S-07` | Permanent 4xx / RLS error | Marks item `failed` with readable error message; does not spin-loop retry. |
| `S-08` | Logout warning when pending > 0 | Shows warning dialog; choosing Stay keeps all unsynced data. |
| `S-09` | Honest status badge | Never shows `All synced` when `pending > 0`, `failed > 0`, or `conflict > 0`. |

---

## 4. Security / RLS Multi-Account Isolation Tests

Run SQL verification with two test accounts (`Contractor A` and `Contractor B`) plus `anon`:
- `anon` SELECT/INSERT/UPDATE/DELETE on all 13 tables → **Denied (0 rows / error)**.
- `Contractor A` inserts workers, sites, attendance, advances, payments.
- `Contractor B` runs SELECT on all 13 tables → **0 rows returned from A**.
- `Contractor B` attempts UPDATE/INSERT referencing A's `contractor_id` → **Rejected by RLS `WITH CHECK`**.
- Attempt hard `DELETE` on `worker_payments`, `worker_advances`, `attendance_records`, `audit_logs` → **Blocked (no DELETE policy)**.

---

## 5. Widget & Accessibility Tests

- Render core screens at `360 × 640` (compact Android) and `390 × 844` (standard iPhone).
- Render in both `en` and `kn` locales — verify zero `RenderFlex overflowed` exceptions.
- Test with `textScaleFactor = 1.3` (common for older users!).
- Verify primary buttons and attendance toggles have height `>= 48dp` (target `52dp+`).
- Verify Report PDF generator embeds `NotoSansKannada` and produces non-empty valid PDF bytes for both English and Kannada.

---

## 6. Manual Test Checklist (Android + iOS)

### Android (Physical Phone)
- [ ] Install APK cleanly from file manager (no developer PC needed).
- [ ] Sign in, kill app, enable Airplane Mode, reopen app → stays logged in on Home.
- [ ] Create customer, site, 6 workers, split 3+3, mark attendance offline.
- [ ] Change 1 worker's rate; verify yesterday's attendance & salary did NOT change.
- [ ] Record advance `₹500` Cash, run Weekly Settlement, pay partial Cash + remainder UPI.
- [ ] Disable Airplane Mode → wait for auto-sync (or tap `SYNC NOW`) → verify banner turns green and Supabase shows exact matching counts.
- [ ] Toggle language English ↔ Kannada across all 5 tabs and Settings; check readability & button spacing.
- [ ] Export Weekly Salary PDF & Commission Excel in Kannada → open on phone & share/print. Check **zero missing box glyphs**.
- [ ] Logout warning appears when pending records exist.

### iOS (macOS + Xcode Simulator / iPhone)
- [ ] Open `ios/Runner.xcworkspace` in Xcode, run `pod install`, build & run.
- [ ] Verify safe-area insets (notch / Dynamic Island / bottom home indicator).
- [ ] Repeat offline attendance → reconnect sync → language switch → PDF/Excel share sheet flow.
- [ ] Confirm `BGAppRefreshTask` registration does not log runtime errors.
- [ ] Confirm Keychain keeps user logged in across app restarts.

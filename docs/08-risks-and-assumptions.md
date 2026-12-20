# 08 — Risks, Assumptions & Environment Limitations

## 1. Environment Limitations (Observed on Current Machine)

During Phase 1 inspection of `d:\git projects\labour-attendence-apk`:
1. **Operating System:** Windows.
2. **SDKs / CLI Not Found on Default Paths:**
   - `flutter` and `dart` were **not** found on `PATH` or in `C:\flutter`, `C:\src\flutter`, or `%USERPROFILE%\flutter`.
   - Android SDK was **not** found at `%LOCALAPPDATA%\Android\Sdk`.
   - `git`, `java`, and `supabase` CLI were not found on `PATH` (only `node.exe` was detected).
   - *Action needed before Phase 2/6:* Confirm whether Flutter/Android SDK are installed in a custom directory, or install Flutter SDK + Android Studio / command-line tools + Java JDK.
3. **iOS Build Limitation (Windows):**
   - Compiling `.ipa` / Xcode builds requires **macOS + Xcode** (and an Apple Developer account for physical iPhone installation).
   - On Windows, we will produce the complete `ios/` Flutter configuration (`Info.plist`, `Podfile`, permissions, `BGAppRefreshTask` config) and step-by-step macOS/Xcode build instructions (or optional GitHub Actions / Codemagic macOS CI guide).
4. **Supabase Cloud Setup:**
   - Requires a Supabase project created by the user to supply `SUPABASE_URL` and `SUPABASE_ANON_KEY` (never committed to git).
5. **Physical Device / Printer Testing:**
   - Real APK installation, OEM battery-killer behavior on background sync, and physical paper printing cannot be executed automatically inside this environment without a connected device/emulator.

---

## 2. Unclear Spec Points & Assumptions (Please Review & Confirm)

| ID | Spec Area | Ambiguity / Tension | Assumption Chosen | Needs Confirmation? |
| --- | --- | --- | --- | --- |
| **A1** | Registration vs. Private Account | Spec asks for *"account registration or owner account creation"* AND *"do not create a public registration system that allows strangers to view another contractor's data"*. | Enable Supabase email/password signup where **RLS strictly isolates every contractor account** (a stranger can NEVER view another account's rows). Optionally document how to toggle *"Disable new signups"* in Supabase Dashboard after the owner creates their account. | **Yes** |
| **A2** | Money Storage Type | Spec doesn't prescribe `numeric` vs integer paise. | Store all amounts as **integer paise** (`BIGINT` in Postgres, `INTEGER` in SQLite; `₹850 = 85000`). Prevents floating-point rounding bugs. | No (best practice) |
| **A3** | Half-Day Calculation Options | Spec says *"allow configuring the half-day calculation method in Settings"* without naming the options. | Default **`50%` of daily rate** with nearest `₹1` rounding; Settings lets user change percentage (e.g., `50%`, `60%`, `75%`) or rounding (`₹0.01`, `₹1`, `₹5`), plus optional fixed amount mode. | **Yes** |
| **A4** | Customer Rate < Worker Rate | Not mentioned if negative commission should be allowed. | Block `customer_rate < worker_rate` in validation (with clear message). `₹0` commission is allowed (with a gentle visual note). | **Yes** |
| **A5** | Advance Deduction Window | Should settlement deduct only advances dated *inside* the selected week, or *all unapplied* advances? | Deduct **all unapplied advances dated on or before `week_end_date`**, capped at net earnings (remainder carries forward automatically to next week). | **Yes** |
| **A6** | Week Start / End Day | Spec example shows Mon–Sat; Settings asks for *"default weekly settlement day"*. | Default settlement day = **Sunday** (week = Mon–Sun, inclusive). User can change settlement day in Settings (e.g., Saturday). | **Yes** |
| **A7** | Split-Shift Total > 1.0 | Spec allows split shift (morning + afternoon) and warns not to double-count. | Cap total daily `work_fraction` at **`1.00`** per worker per day (overtime `> 1.0` is outside MVP). | No (matches spec) |
| **A8** | Editing Already-Settled Attendance | Spec says allow corrections with confirmation, never delete history. | Warn strongly if date belongs to an already-settled week; save change + `audit_logs`, keep past payment receipts intact, and surface the delta as an adjustment balance. | No (safest rule) |
| **A9** | Unassigned Worker Quick-Mark | What if contractor opens a site on a day with no pre-created assignments? | Include a fast **"+ Add / Assign Worker"** button right inside the Site-Wise Attendance screen so father isn't stuck jumping back and forth. | No (UX improvement) |
| **A10** | Kannada PDF Font Rendering | Standard PDF Helvetica renders Kannada as blank boxes/tofu. | Bundle `NotoSansKannada` TTF fonts inside `assets/fonts/` so Kannada PDFs render crisply offline. | No (mandatory) |
| **A11** | Auth While Offline | Forgot password / change password / initial login require Supabase server. | Require internet for auth actions with a friendly offline message; once signed in, cached secure session grants full offline access until logout. | No (standard) |
| **A12** | Hard Deletes | Spec mentions *"never silently delete historical records"*. | Block hard deletes on workers with history, attendance, advances, payments, and audit logs. Use `is_active = false` and reversal rows instead. | No (matches spec) |
| **A13** | Morning Present + Afternoon Absent | Edge case of partial split-shift day. | Day status becomes `half_day (0.5)`; pays `50%` of morning site's rate + `₹0` for afternoon site. | No (consistent math) |
| **A14** | Currency Setting | Spec lists *"Currency (default INR)"* in Settings. | MVP displays and formats `INR (₹)` by default; keeps `currency_code` column ready for future currencies without adding FX complexity. | No (KISS) |

---

## 3. Technical Risks & Mitigations

| Risk | Severity | Likelihood | Mitigation |
| --- | --- | --- | --- |
| **OEM Android battery optimization kills Workmanager** | High | High | Sync immediately on every write (when online), on connectivity change, on app foreground/resume, and offer clear 1-tap `SYNC NOW` button. |
| **iOS throttles background refresh tasks** | Medium | High | Treat iOS Workmanager as best-effort; foreground/resume/connectivity listeners guarantee reliable sync whenever contractor opens the app. |
| **Kannada text overflow / clipping on small phones** | High | Medium | Kannada words are often wider than English. Use flexible wrapping layouts, generous padding, test at `360dp` width & `1.3x` font scale. |
| **Duplicate payment on flaky mobile network** | High | Medium | Disable button while saving + client UUID + Postgres UNIQUE `client_request_id` constraint. |
| **Clock skew on cheap phones missing pulled rows** | Medium | Medium | Pull with `5-second` overlap window behind `last_pulled_at`; idempotent merge by UUID + `version`. |
| **Supabase free-tier project pauses after 7 days inactive** | Medium | Medium | Document this in README; daily contractor usage naturally keeps project active; offline mode protects data even if cloud is temporarily paused. |
| **Large PDF / Excel export memory spikes** | Low | Low | Paginate queries when building multi-year reports; default date range to current month/week. |
| **Drift schema migration breaking offline users** | High | Low | Version Drift schema explicitly (`schemaVersion`), test migrations in CI/unit tests against older DB snapshots before release. |
| **Contractor logs out with unsynced records** | High | Low | Block accidental logout with clear pending-count warning; keep local DB rows scoped by `contractor_id` instead of wiping on logout. |

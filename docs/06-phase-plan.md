# 06 — Phase-by-Phase Delivery Plan

Development strictly follows Phases 1 through 6. **No phase may be skipped.** At the end of each phase: run all relevant tests, share results, update docs if anything changed, and wait for user approval before moving forward.

```mermaid
flowchart LR
    P1["Phase 1\nPlanning & Docs"] --> P2["Phase 2\nUI Shell & i18n"]
    P2 --> P3["Phase 3\nSupabase, Auth & RLS"]
    P3 --> P4["Phase 4\nDrift Offline & Sync"]
    P4 --> P5["Phase 5\nBusiness Logic & Reports"]
    P5 --> P6["Phase 6\nTesting, APK & iOS Config"]
```

---

## Phase 1: Planning & Documentation *(Approved ✅)*

- **Objective:** Align on architecture, database schemas, exact wage/commission/settlement rules, offline sync design, all 28 screens, bilingual labels, testing plan, and risks before writing any code.
- **Tasks:**
  - Inspect workspace & local toolchain.
  - Create `/docs/00-overview.md` through `/docs/08-risks-and-assumptions.md`.
- **Deliverables:** All 9 markdown docs in `/docs/`.
- **Dependencies:** None.
- **Acceptance Criteria:**
  - All 13 Supabase tables + Drift local schema documented.
  - Every calculation rule includes 2–3 numerical worked examples.
  - All 28 screens + EN/KN labels documented.
  - Unclear spec points flagged as assumptions.
- **Tests:** Documentation consistency review (user approval gate).

---

## Phase 2: Project Setup, UI System & Localization *(Code Complete — Awaiting SDK Verification & User Approval)*

- **Objective:** Scaffold the shared Android + iOS Flutter project, design system, GoRouter navigation, Kannada/English ARB localization, and reusable UI widgets + screen layouts (ready to bind directly to real repositories — no permanent dummy data).
- **Tasks:**
  - Verify/install Flutter & Dart SDK on dev machine.
  - Create Flutter project (`paint_track`) supporting Android and iOS.
  - Configure `pubspec.yaml` with stable non-deprecated packages.
  - Bundle `NotoSansKannada` Regular/Bold fonts + app logo/launcher icons.
  - Implement Material 3 light theme, large touch targets, green/orange/red status tokens.
  - Set up `app_en.arb` & `app_kn.arb` + `intl` localization generation.
  - Build GoRouter (5-tab shell + auth guard + secondary routes).
  - Build reusable widgets (`BigButton`, `AttendanceToggleRow`, `SyncStatusBanner`, `SummaryCard`, `ConfirmDialog`, `EmptyState`).
  - Build layout scaffolding for all 28 screens driven by Riverpod provider contracts (showing clean empty/loading states until wired in Phases 3–5).
- **Deliverables:** Compilable Flutter project (Android + iOS folders), theme, i18n, router, 28 screen shells.
- **Dependencies:** Phase 1 approval + Flutter SDK available.
- **Acceptance Criteria:**
  - `flutter analyze` has zero errors.
  - App compiles and navigates cleanly between all 5 tabs and secondary screens in both English and Kannada.
  - No hardcoded UI strings outside ARB files.
- **Tests Required:** Widget tests for Kannada/English toggle, 360dp small-screen layout overflow checks, and touch-target size verification (`>= 48dp`).

---

## Phase 3: Backend (Supabase, Auth, SQL Migrations & RLS) *(Code Complete — Awaiting SDK/DB Verification & User Approval)*

- **Objective:** Build the production PostgreSQL schema, RLS policies, auth flows, and environment configuration.
- **Tasks:**
  - Create `.env.example.json` and `EnvConfig` (`--dart-define-from-file`).
  - Write versioned SQL migrations in `supabase/migrations/` for all 13 tables, constraints, indexes, `updated_at` triggers, and `auth.users` → `profiles` trigger.
  - Enable RLS on all 13 tables with strict owner-only policies (`contractor_id = auth.uid()`) and no hard-delete policies on financial/attendance/audit tables.
  - Implement Supabase Auth repository & screens: Splash, Login, Register/Owner Setup, Forgot Password, Change Password, Logout confirmation (with `flutter_secure_storage` session persistence).
- **Deliverables:** SQL migrations, RLS policies, working auth module, `.env.example.json`, Supabase setup guide.
- **Dependencies:** Phase 2 approval + user-provided Supabase project credentials (or local Supabase CLI for testing).
- **Acceptance Criteria:**
  - Zero `service_role` keys anywhere in repo.
  - User A cannot read/write User B's rows on any of the 13 tables.
  - Anonymous requests are rejected on all tables.
  - Login persists across app restart (even offline).
- **Tests Required:** SQL RLS isolation script (two contractor accounts) + auth repository unit tests.

---

## Phase 4: Offline Database (Drift) & Sync Engine *(Code Complete — Awaiting SDK/BuildRunner Verification & User Approval)*

- **Objective:** Deliver full offline-first storage and reliable, idempotent, conflict-safe Supabase synchronization.
- **Tasks:**
  - Define all 13 mirrored Drift tables + `sync_queue`, `sync_metadata`, `app_preferences` with `PRAGMA foreign_keys = ON`.
  - Write Drift DAOs & schema migration baseline.
  - Implement `SyncEngine`: strict FK-order push, incremental `updated_at` pull with 5s overlap, UUID idempotency, version conflict detection, exponential backoff retry, mutex lock.
  - Integrate `connectivity_plus` reconnect trigger and `workmanager` background sync (Android 15m periodic + iOS BGAppRefreshTask config).
  - Build live `SyncStatusBanner`, Settings → Backup & Sync screen, manual `SYNC NOW` button, and Conflict Review dialog.
  - Add pending-sync warning on Logout.
- **Deliverables:** Complete Drift database, sync engine, background worker, sync status UI.
- **Dependencies:** Phase 3 approval.
- **Acceptance Criteria:**
  - Creating/editing records offline works instantly and marks `pending`.
  - App kill & reopen preserves all unsynced data.
  - Turning internet back on syncs once without duplicates.
  - Conflicts never silently overwrite newer cloud data.
- **Tests Required:** Drift in-memory integration tests, offline creation tests, retry/backoff tests, duplicate-sync idempotency tests, version conflict detection tests.

---

## Phase 5: Business Logic, Reports & Full Integration *(Code Complete — Awaiting SDK Verification & User Approval)*

- **Objective:** Connect all 28 screens end-to-end to real Drift + Supabase repositories and implement all business rules, settlements, and PDF/Excel exports.
- **Tasks:**
  - **Domain Calculators (pure Dart):** wage, commission, half-day methods, rounding, rate precedence, split-shift anti-double-count, weekly settlement, advance carry-forward.
  - **Workers & Rate History:** CRUD, auto `PT-001` ID, search, active/inactive, profile stats, rate change logs.
  - **Customers & Work Sites:** CRUD, worker assignments, overlap block, split-shift (`morning`/`afternoon`).
  - **Attendance:** date selector, site-wise marking, `MARK ALL PRESENT`, central register with filters, daily summary, edit with confirmation + `audit_logs`.
  - **Advances & Weekly Settlements:** record/reverse advance, aggregate across all sites, multiple partial payments, receipt generation, duplicate-tap guard.
  - **Reports & Export:** all 10 reports + Commission Report (with disclaimer) + bilingual **PDF** (`NotoSansKannada` embedded) and **Excel** generation + share/print.
  - **Settings:** language, half-day method, settlement day, contractor profile, sync, password change.
- **Deliverables:** Fully functional offline-first PaintTrack app with zero dummy data and zero dead buttons.
- **Dependencies:** Phase 4 approval.
- **Acceptance Criteria:**
  - Every single screen and button executes real DB operations.
  - All Ramesh/Suresh worked examples from [03-business-rules.md](03-business-rules.md) match to the exact paisa.
  - Kannada PDFs render crisp readable text (no missing glyph boxes).
- **Tests Required:** Full unit test suite covering every item in spec Section 21 + end-to-end Drift workflow tests.

---

## Phase 6: QA, Hardening, Android APK & iOS Build Configuration *(Docs & Config Complete — Awaiting Flutter SDK to Compile & Run Tests)*

- **Objective:** Verify quality across Android & iOS layouts, fix all warnings/bugs, produce installable Android APK, finalize iOS Xcode config, and deliver complete documentation.
- **Tasks:**
  - Run `flutter analyze`, full unit/widget/integration test suite, and fix every failure.
  - Test offline/airplane-mode full daily + weekly flows.
  - Verify Android permissions, signing/debug-or-release APK build (`flutter build apk --release --dart-define-from-file=...`).
  - Verify iOS `Info.plist`, `Podfile`, bundle ID, permissions, BGTaskScheduler identifiers, and write step-by-step macOS/Xcode build guide.
  - Write comprehensive `README.md` (install, Supabase setup, `.env` config, Android APK, iOS Xcode guide, test results summary).
- **Deliverables:** Source code, installable Android APK (if Flutter/Android SDK present in environment), iOS build config, `README.md`, test report.
- **Dependencies:** Phase 5 approval + Flutter/Android SDK installed.
- **Acceptance Criteria:**
  - All automated tests pass.
  - Zero compilation errors.
  - Android APK installs cleanly on physical Android phone.
  - iOS project config ready for `flutter build ios` on macOS/Xcode.

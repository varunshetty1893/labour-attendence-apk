# 00 — Project Overview (PaintTrack)

## 1. Project Goal

**PaintTrack** is a cross-platform mobile application (Android and iOS from one shared Flutter codebase) designed to completely replace a physical paper attendance and payment notebook used by a small painting contractor in India.

Today, the contractor tracks everything by hand in a notebook:
- Date and day of work
- Which customer / house workers visited
- Present, half-day, and absent counts
- Daily painter/helper wages vs. customer/project labour rates
- Contractor commission (margin)
- Advances given before the weekend
- Weekly salary settlements and pending balances

PaintTrack turns that notebook into a fast, simple, **offline-first** digital system that works reliably at painting sites with weak or no internet, calculates every rupee accurately, and keeps years of records safe in the cloud via Supabase.

---

## 2. Target Users & Context

| User Type | Description | Key Needs |
| --- | --- | --- |
| **Primary User: Contractor (Owner)** | Small painting contractor managing ~5–6 painters and helpers (scalable to 20–50+). Low technical comfort; prefers simple Kannada or English labels. | Huge buttons, fast daily attendance, automatic wage/commission/advance math, works offline, printable PDF/Excel records. |
| **Future User: Other Contractors** | Independent contractor accounts using the same app/backend. | Strict data isolation via Supabase Row Level Security (RLS); zero visibility into another contractor's records. |

> **Non-Goal:** Workers do **not** log into the app in the MVP. The contractor enters and manages all records.

---

## 3. Core Design Principles

1. **Simplicity First:** Designed for daily use by an ordinary painting contractor without technical training.
2. **Bilingual (Kannada + English):** Proper Kannada (`kn`) and English (`en`) translations across every screen, button, report, confirmation, and error message. Switchable in Settings.
3. **High Readability & Large Targets:** Light theme, white/light-grey background, dark high-contrast text, minimum `48dp`–`56dp` tap targets, large readable typography, minimal typing.
4. **Clear Color Semantics:**
   - **Present:** Green (`#16A34A`)
   - **Half-Day:** Orange (`#EA580C`)
   - **Absent:** Red (`#DC2626`)
5. **No Accounting Jargon:** Familiar terms like *Present*, *Half-day*, *Absent*, *Advance*, *Pending*, *Commission*, *Weekly Payment*.
6. **Offline Reliability:** Every daily action saves immediately to local SQLite (Drift). Cloud sync runs safely when internet returns. Never fake cloud sync status.
7. **Financial Accuracy & History Safety:** Never silently delete or overwrite historical attendance, rate, advance, or payment records. Always store rate snapshots and keep an audit log.
8. **Zero Hardcoded Secrets:** Supabase `service_role` key is never placed inside the mobile app. Only public `SUPABASE_URL` and `SUPABASE_ANON_KEY` (protected by RLS) are configured via environment build flags.

---

## 4. Platform Scope

| Platform | Scope | Notes |
| --- | --- | --- |
| **Android** | Full app + installable APK for testing | Built from shared Flutter codebase (`lib/`). |
| **iOS** | Full app configuration (`ios/`) ready for Xcode | Built from the same Flutter codebase and backend. Compiling `.ipa` requires macOS + Xcode (see [08-risks-and-assumptions.md](08-risks-and-assumptions.md)). |

---

## 5. MVP Scope vs. Later Features

| Area | Included in MVP (v1.0) | Later / Post-MVP (v1.1+) |
| --- | --- | --- |
| **Authentication** | Email/password login, owner account setup/registration, forgot password, change password, logout confirmation, persistent offline session, strict RLS isolation | Phone OTP login, biometric app lock (fingerprint/Face ID), multi-supervisor staff accounts |
| **Dashboard** | Date/day, sync status badge, 8 summary cards, 2 primary CTAs, quick shortcuts | Configurable dashboard cards |
| **Workers** | Add/edit/search/profile, auto worker ID, Painter/Helper type, customer rate, worker rate, auto commission, active/inactive status, historical rate preservation | Worker photos, Aadhaar/ID notes, emergency contacts |
| **Customers & Work Sites** | Multiple customers, multiple active sites per day, start/end dates, active/completed status, assign/reassign workers, split-shift support (morning/afternoon), site-wise totals | Site photos, paint material/expense tracking, customer billing & invoices |
| **Attendance** | Date selector, site-wise attendance, 1-tap Present/Half-day/Absent, Mark All Present, daily summary, central attendance register with filters, edit with confirmation + audit log | Overtime hours/fraction > 1.0, QR/selfie check-in |
| **Wages & Commission** | Automatic wage & commission separation, configurable half-day method, project-specific rates, daily/weekly/monthly/site-wise/worker-wise commission reports | Customer payment collection tracking & profit/loss |
| **Advances & Settlements** | Record advances (Cash/UPI/Other), weekly settlement across ALL sites, partial/multiple payments, status (`PAID`/`PARTIALLY PAID`/`PENDING`), receipt view, payment history, duplicate-tap guard | Direct WhatsApp/SMS receipt sharing, UPI deep links |
| **Reports & Export** | All 10 reports with date ranges, PDF and Excel export in Kannada and English | Automated weekly PDF backup to email/cloud storage |
| **Offline & Sync** | Drift SQLite local storage, Workmanager background sync, connectivity monitoring, manual `SYNC NOW`, pending/error/conflict visibility | Real-time multi-device live updates |
| **Settings** | Language (`en`/`kn`), change password, contractor profile, currency (default INR), half-day rule, default weekly settlement day, sync controls, app info, logout | Cloud theme/custom branding, multi-currency FX |

---

## 6. Daily & Weekly Target Workflow

### Daily Workflow (2 minutes)
1. Open **PaintTrack**.
2. Tap **Mark Today's Attendance** (defaults to today).
3. See all active work sites (e.g., *Ali's House — 3 workers*, *Mohammed's House — 3 workers*).
4. Open a site, tap **Mark All Present**, then adjust any half-day or absent worker with one tap.
5. Tap **Save Attendance** → immediately saved offline with confirmation.
6. View daily total wages, commission, and customer labour charges.

### Weekly Settlement Workflow (5 minutes)
1. Open **Payments → Weekly Settlement**.
2. Select the week (default: current week ending on configured settlement day).
3. Review each worker's combined attendance across **all** sites, earnings, advances, and previous payments.
4. Tap **Settle Payment**, enter amount paid, choose Cash / UPI / Other, and save.
5. View/export payment receipt. Partial payments keep status **PARTIALLY PAID**.

---

## 7. Key Decisions & Cross-References

- Architecture & folder layout: [01-architecture.md](01-architecture.md)
- Supabase PostgreSQL, RLS & Drift schemas: [02-database.md](02-database.md)
- Exact calculation formulas & worked examples: [03-business-rules.md](03-business-rules.md)
- Offline queue, conflict handling & retry rules: [04-offline-sync.md](04-offline-sync.md)
- All 28 screens, routes & Kannada/English i18n keys: [05-screens-navigation.md](05-screens-navigation.md)
- 6-phase delivery plan & acceptance criteria: [06-phase-plan.md](06-phase-plan.md)
- Testing strategy & manual checklists: [07-testing-plan.md](07-testing-plan.md)
- Open questions, assumptions & environment limits: [08-risks-and-assumptions.md](08-risks-and-assumptions.md)

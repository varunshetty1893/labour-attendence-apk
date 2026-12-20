# PaintTrack (`labour-attendence-apk`)

Offline-first **painting labour attendance, commission, and weekly payment management** mobile application built with **Flutter (Android & iOS)**, **Drift (SQLite)**, and **Supabase (PostgreSQL + Auth + RLS)**.

Designed for a small painting contractor in India managing ~5–6 painters and helpers, with simple **Kannada (`kn`)** and **English (`en`)** interfaces.

## Project Status

- **Phase 1 — Planning & Documentation:** ✅ Complete (`/docs/00-overview.md` to `/docs/08-risks-and-assumptions.md`)
- **Phase 2 — Project Setup, UI System & Localization:** ✅ Code complete (52 files, 177 EN / 177 KN keys verified, 28 screens scaffolded)
- **Phase 3 — Backend (Supabase, Auth, SQL Migrations & RLS):** Pending approval
- **Phase 4 — Offline Database (Drift) & Sync Engine:** Pending
- **Phase 5 — Business Logic, Reports (PDF/Excel) & Integration:** Pending
- **Phase 6 — Testing, Hardening, Android APK & iOS Config:** Pending

## Documentation

| Document | Contents |
| --- | --- |
| [docs/00-overview.md](docs/00-overview.md) | Goal, users, design principles, MVP vs later scope |
| [docs/01-architecture.md](docs/01-architecture.md) | Feature-based Clean Architecture, Riverpod, GoRouter, data flow |
| [docs/02-database.md](docs/02-database.md) | All 13 Supabase PostgreSQL tables, RLS policies, ER diagram, Drift schema |
| [docs/03-business-rules.md](docs/03-business-rules.md) | Wage, commission, half-day, split-shift, advances & weekly settlement rules with worked examples |
| [docs/04-offline-sync.md](docs/04-offline-sync.md) | Offline-first sync, UUID idempotency, conflict rules, retry backoff, status states |
| [docs/05-screens-navigation.md](docs/05-screens-navigation.md) | All 28 screens, routes, and EN/KN i18n dictionary |
| [docs/06-phase-plan.md](docs/06-phase-plan.md) | 6-phase delivery plan & approval gates |
| [docs/07-testing-plan.md](docs/07-testing-plan.md) | Unit, widget, offline/sync, RLS, and manual Android/iOS checklists |
| [docs/08-risks-and-assumptions.md](docs/08-risks-and-assumptions.md) | Environment limits, flagged assumptions (A1–A14), risks & mitigations |

## Next Steps (Local Setup)

Once **Flutter SDK** is installed on your machine:

```bash
flutter create --platforms=android,ios .
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
```

Copy `.env.example.json` to `.env.json` and fill in your Supabase project URL and **anon** key (never commit `.env.json` or any `service_role` key).

# PaintTrack (`labour-attendence-apk`)

Offline-first **painting labour attendance, commission, and weekly payment management** mobile application built with **Flutter (Android & iOS)**, **Drift (SQLite)**, and **Supabase (PostgreSQL + Auth + RLS)**.

Designed for a small painting contractor in India managing ~5–6 painters and helpers, with simple **Kannada (`kn`)** and **English (`en`)** interfaces, large readable text, high-contrast sunlight-friendly light theme, and offline reliability.

## Project Status

| Phase | Scope | Status |
| --- | --- | --- |
| **Phase 1** | Planning & Documentation (`/docs/00`–`08`) | ✅ Complete & Approved |
| **Phase 2** | Flutter UI System, Material 3 Theme, GoRouter, EN/KN ARB (177/177 keys), 28 Screens | ✅ Code Complete |
| **Phase 3** | Supabase SQL Migrations (13 tables), RLS Policies, Atomic Settlement RPC, Secure Auth | ✅ Code Complete |
| **Phase 4** | Drift Offline SQLite Schema (13 mirrored + 3 local), SyncEngine, Workmanager, Honest Sync Banner | ✅ Code Complete |
| **Phase 5** | Pure-Dart Calculators (Wages, Commission, Split-Shift, Settlements), PDF/Excel Exporters, 22-Case Tests | ✅ Code Complete |
| **Phase 6** | Build & Deployment Guide (Android APK & iOS Xcode), Final README & Static Verification | ✅ Complete (awaiting local Flutter SDK to compile & test) |

## Documentation Index

| Document | Contents |
| --- | --- |
| [docs/00-overview.md](docs/00-overview.md) | Goal, users, design principles, MVP vs later scope |
| [docs/01-architecture.md](docs/01-architecture.md) | Feature-based Clean Architecture, Riverpod, GoRouter, data flow |
| [docs/02-database.md](docs/02-database.md) | All 13 Supabase PostgreSQL tables, RLS policies, ER diagram, Drift schema |
| [docs/03-business-rules.md](docs/03-business-rules.md) | Wage, commission, half-day, split-shift, advances & weekly settlement rules with worked examples |
| [docs/04-offline-sync.md](docs/04-offline-sync.md) | Offline-first sync, UUID idempotency, conflict rules, retry backoff, status states |
| [docs/05-screens-navigation.md](docs/05-screens-navigation.md) | All 28 screens, routes, and EN/KN i18n dictionary |
| [docs/06-phase-plan.md](docs/06-phase-plan.md) | 6-phase delivery plan & status |
| [docs/07-testing-plan.md](docs/07-testing-plan.md) | Unit, widget, offline/sync, RLS, and manual Android/iOS checklists |
| [docs/08-risks-and-assumptions.md](docs/08-risks-and-assumptions.md) | Environment limits, flagged assumptions (A1–A14), risks & mitigations |
| [docs/09-supabase-setup.md](docs/09-supabase-setup.md) | Step-by-step Supabase project, migrations, RLS & `.env.json` setup |
| [docs/10-build-and-deployment.md](docs/10-build-and-deployment.md) | Flutter setup, Android APK build, iOS Xcode build & pre-release checklist |

## Quick Start (After Installing Flutter SDK)

```bash
flutter create --platforms=android,ios --org com.painttrack.app .
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
copy .env.example.json .env.json   # Add your SUPABASE_URL & SUPABASE_ANON_KEY
flutter analyze
flutter test
flutter build apk --release --dart-define-from-file=.env.json
```

See [docs/10-build-and-deployment.md](docs/10-build-and-deployment.md) for full Android & iOS (macOS/Xcode) build instructions.

## Security Notes

- Never commit `.env.json`, `android/key.properties`, or any keystore files (protected by `.gitignore`).
- Never place a Supabase `service_role` key inside the mobile app.
- Every user-owned PostgreSQL table enforces Row Level Security (`contractor_id = auth.uid()`).

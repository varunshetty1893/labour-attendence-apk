# 01 — Architecture

## 1. Technology Stack

| Layer | Technology | Purpose |
| --- | --- | --- |
| **UI Framework** | Flutter (stable) + Dart + Material 3 | Single codebase for Android and iOS |
| **State Management** | Riverpod (`flutter_riverpod`) | Reactive providers, dependency injection, easy test overrides |
| **Navigation** | GoRouter (`go_router`) | Declarative routing, auth redirect guards, 5-tab `StatefulShellRoute` |
| **Models & Serialization** | Freezed + `json_serializable` | Immutable domain models, copyWith, equality, JSON mapping |
| **Local Offline DB** | Drift (`drift` + `sqlite3_flutter_libs`) | Type-safe SQLite storage, reactive streams, local transactions |
| **Cloud Backend** | Supabase (PostgreSQL + Auth + RLS) | Multi-tenant cloud DB, email/password auth, Row Level Security |
| **Background Sync** | `workmanager` | Periodic & constraint-based background sync (Android full, iOS best-effort) |
| **Connectivity** | `connectivity_plus` | Detect network changes to trigger sync and update status banner |
| **Secure Storage** | `flutter_secure_storage` | Encrypted storage for auth tokens and sensitive session metadata |
| **Localization & Formatting** | `flutter_localizations` + `intl` (ARB files) | Kannada (`kn`) & English (`en`), INR formatting (`₹`), date/day names |
| **PDF & Excel Export** | `pdf`, `printing`, `excel`, `share_plus`, `path_provider` | Printable/shareable bilingual reports (bundled `NotoSansKannada` TTF) |
| **Utilities** | `uuid` | Client-side UUID v4 generation for offline-safe primary keys |

> **Package version policy:** Exact compatible stable versions will be locked in `pubspec.yaml` and `pubspec.lock` during Phase 2 when the Flutter SDK is active. Deprecated packages will be avoided.

---

## 2. Clean Architecture Style

PaintTrack uses **Feature-Based Clean Architecture**:
- **`domain/`** — Pure Dart entities, value objects, calculation services (wage, commission, settlement, split-shift), and repository interfaces. Zero Flutter/Supabase/Drift imports so business rules are 100% unit-testable.
- **`data/`** — Drift DAOs, Supabase remote data sources, DTOs/mappers, repository implementations, and sync adapters.
- **`presentation/`** — Screens, reusable widgets, Riverpod controllers/notifiers, and form validators.

```mermaid
flowchart TD
    UI["Presentation Layer\n(Screens & Widgets)"]
    PROV["Riverpod Providers\n(Controllers / StreamProviders)"]
    DOM["Domain Layer\n(Entities, Use Cases, Calculators, Repo Interfaces)"]
    REPO["Data Layer: Repository Impl\n(Coordinates Local-First Reads/Writes)"]
    DRIFT["Drift Local DB\n(SQLite + Sync Queue)"]
    SYNC["Sync Engine\n(Workmanager + Connectivity + Retry)"]
    SUPA["Supabase Cloud\n(PostgreSQL + Auth + RLS)"]

    UI --> PROV
    PROV --> DOM
    PROV --> REPO
    REPO --> DOM
    REPO --> DRIFT
    DRIFT -->|"Reactive Streams"| PROV
    REPO -->|"Enqueues Mutations"| SYNC
    SYNC -->|"Push (FK order, idempotent)"| SUPA
    SUPA -->|"Pull (updated_at cursor)"| SYNC
    SYNC -->|"Upsert + Conflict Check"| DRIFT
```

---

## 3. Project Folder Structure

```text
paint_track/
├── android/                        # Android Gradle / manifest / permissions
├── ios/                            # iOS Xcode project / Info.plist / Podfile
├── assets/
│   ├── fonts/                      # NotoSansKannada-Regular.ttf & Bold.ttf (for UI + PDF)
│   └── images/                     # App logo, launcher icons
├── docs/                           # Project documentation (00..08)
├── supabase/
│   ├── migrations/                 # Versioned SQL migrations & RLS policies
│   └── seed_dev.sql                # Optional local dev-only test seed (never bundled in app)
├── lib/
│   ├── main.dart                   # Entry point (bootstrap Drift, Supabase, Workmanager, ProviderScope)
│   ├── app.dart                    # MaterialApp.router, theme, locale, error boundary
│   ├── core/
│   │   ├── config/                 # EnvConfig (reads --dart-define values, NO secrets hardcoded)
│   │   ├── constants/              # App colors, spacing, touch target sizes, enums
│   │   ├── database/               # Drift AppDatabase, tables/, daos/, migrations/
│   │   ├── errors/                 # Failure sealed classes, user-friendly error mapper
│   │   ├── logging/                # Structured local logger (redacts tokens/emails)
│   │   ├── router/                 # GoRouter setup, route paths, auth redirect guard
│   │   ├── sync/                   # SyncEngine, SyncQueue, ConflictResolver, WorkmanagerTask
│   │   ├── theme/                  # Material 3 light theme, high-contrast typography
│   │   ├── utils/                  # MoneyUtils (paise <-> INR), DateUtils (IST), UuidUtils
│   │   └── widgets/                # BigButton, StatusBadge, SyncBanner, ConfirmDialog, EmptyState
│   ├── l10n/
│   │   ├── app_en.arb              # English strings
│   │   └── app_kn.arb              # Kannada strings
│   └── features/
│       ├── auth/                   # Login, registration/setup, forgot & change password, profile
│       │   ├── domain/
│       │   ├── data/
│       │   └── presentation/
│       ├── home/                   # Dashboard summary cards, quick actions, sync status header
│       ├── workers/                # List, add, edit, search, profile, rate history
│       ├── customers/              # Customer list, add/edit customer
│       ├── work_sites/             # Site list, add/edit site, details, assign workers, split-shift
│       ├── attendance/             # Date picker, site-wise marking, central register, daily summary
│       ├── advances/               # Record advance, advance history, correction/reversal
│       ├── payments/               # Weekly settlement, worker payment details, history, receipt
│       ├── reports/                # 10 reports, commission report, PDF & Excel exporters
│       └── settings/               # Language, currency, half-day rule, settlement day, sync, logout
└── test/
    ├── unit/                       # Pure business logic & calculator tests
    ├── widget/                     # Screen rendering, Kannada overflow, touch target tests
    ├── integration/                # Drift transactions, sync retry/conflict, mock Supabase tests
    └── sql/                        # RLS two-account isolation SQL verification scripts
```

---

## 4. State Management (Riverpod)

| Pattern | Usage |
| --- | --- |
| `Provider` | Repositories, calculators, `SyncEngine`, `SupabaseClient`, `AppDatabase`, `GoRouter`. |
| `StreamProvider` | Live UI lists backed by Drift `.watch()` queries (dashboard counts, workers, active sites, attendance for a date, pending sync count). |
| `AsyncNotifierProvider` | Screen actions & mutations (save attendance, add worker, record advance, settle payment, trigger sync). Exposes loading/success/error cleanly to prevent double-taps. |
| `ProviderScope(overrides: [...])` | Swap Drift/Supabase with in-memory SQLite or fakes in unit/widget tests. |

**Double-Tap Protection:** Every mutation notifier guards against concurrent execution (checks `state.isLoading` AND disables the button while saving AND uses an idempotent `client_request_id`).

---

## 5. Navigation Architecture (GoRouter)

- **Root Redirect Guard:**
  - Unauthenticated & not on auth route → `/login`
  - Authenticated & on `/splash`, `/login`, `/register`, `/forgot-password` → `/home`
  - Offline startup with valid cached session → `/home` (never logs the user out when offline!)
- **Main Shell (`StatefulShellRoute.indexedStack`):** Preserves scroll/filter state across the 5 main bottom-nav tabs:
  1. `/home` — Home Dashboard
  2. `/attendance` — Attendance (Date → Sites → Marking / Central Register / Summary)
  3. `/workers` — Workers (List / Add / Edit / Profile)
  4. `/payments` — Payments (Weekly Settlement / Advances / History / Receipts)
  5. `/reports` — Reports (General Reports / Commission Report / Export)
- **Secondary Push Routes** (no nested clutter): `/settings`, `/settings/language`, `/customers`, `/work-sites`, etc.

Full screen and route table is documented in [05-screens-navigation.md](05-screens-navigation.md).

---

## 6. End-to-End Data Flow

### Write Flow (Offline-First Mutation)
```mermaid
sequenceDiagram
    participant U as Contractor (UI)
    participant P as Riverpod Notifier
    participant R as Repository
    participant D as Drift (SQLite)
    participant Q as Sync Queue
    participant S as Sync Engine
    participant C as Supabase (Postgres + RLS)

    U->>P: Tap "Save Attendance"
    P->>P: Validate + check isLoading lock
    P->>R: saveSiteAttendance(records, allocations)
    R->>D: BEGIN TX: upsert rows (sync_status=pending) + audit_log
    R->>Q: Enqueue mutation (UUID client_mutation_id)
    D-->>R: COMMIT OK
    R-->>P: Success (saved locally!)
    P-->>U: Show "Saved locally" confirmation
    Note over D,P: Drift stream automatically updates Home & Attendance UI
    S->>Q: Triggered immediately if online (or later on reconnect / Workmanager)
    S->>C: Push in FK order with JWT + idempotency key
    alt Cloud accepts
        C-->>S: 200 OK (server version & updated_at)
        S->>D: Mark sync_status=synced, clear queue item
        D-->>U: Sync banner updates to "Synced"
    else Offline or transient error
        S->>Q: Increment attempts, schedule exponential backoff
        D-->>U: Banner stays "Pending sync (N)"
    else Version conflict
        S->>D: Mark sync_status=conflict, store server snapshot
        D-->>U: Banner shows "Conflict needs review"
    end
```

### Read Flow (Always Instant & Offline-Capable)
- UI **never waits on the network** to display workers, sites, attendance, or salaries.
- All reads come directly from **Drift SQLite reactive streams**.
- Inbound sync pulls changed rows from Supabase (`updated_at > last_pulled_at`), merges them safely into Drift, and the UI refreshes automatically.

---

## 7. Security & Configuration Architecture

| Concern | Design |
| --- | --- |
| **Environment Keys** | `SUPABASE_URL` and `SUPABASE_ANON_KEY` passed via `--dart-define-from-file=.env.json` (git-ignored). Commit only `.env.example.json`. |
| **Forbidden Secrets** | `SUPABASE_SERVICE_ROLE_KEY`, DB passwords, or private signing keys must **never** exist in `lib/`, `assets/`, or `android/`/`ios/` sources. |
| **Session Storage** | Supabase Auth session persisted via `flutter_secure_storage` (Android EncryptedSharedPreferences / Keystore, iOS Keychain). |
| **Data Isolation** | Every user-owned table has `contractor_id` and mandatory RLS (`contractor_id = auth.uid()`). |
| **Offline Auth** | If already signed in, cached session grants full offline access until explicit logout (or server token revocation on reconnect). |
| **Account Logout** | Shows confirmation dialog; **warns loudly** if `pending_sync_count > 0` so the contractor never loses unsynced notebook records by logging out blindly! |
| **Input Validation** | Validate both in Dart (friendly Kannada/English error) and in PostgreSQL (`CHECK` constraints). |

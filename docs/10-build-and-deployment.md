# 10 — Build, Packaging & Deployment Guide (Android & iOS)

PaintTrack uses **one shared Flutter codebase** for both Android and iOS, backed by the same Supabase PostgreSQL database.

---

## 1. Prerequisites (Local Machine)

| Tool | Needed For |
| --- | --- |
| **Flutter SDK** (`>= 3.22.0`) | Running, testing, and building Android & iOS |
| **Android Studio / Android SDK + JDK 17** | Building the installable Android APK |
| **macOS + Xcode + CocoaPods** | Building & signing the iOS app (`.ipa` / physical iPhone) |
| **Supabase Project** | Cloud PostgreSQL, Auth & RLS (see [09-supabase-setup.md](09-supabase-setup.md)) |

---

## 2. First-Time Project Setup

From the project root (`d:\git projects\labour-attendence-apk`):

```bash
# 1. Generate platform folders (android/ and ios/) without overwriting lib/ or pubspec.yaml
flutter create --platforms=android,ios --org com.painttrack.app .

# 2. Download dependencies
flutter pub get

# 3. Generate Kannada/English localization (AppLocalizations)
flutter gen-l10n

# 4. Generate Drift SQLite database code (app_database.g.dart)
dart run build_runner build --delete-conflicting-outputs
```

### Bundle Kannada Font (for UI & PDF Export)
1. Download `NotoSansKannada-Regular.ttf` and `NotoSansKannada-Bold.ttf` from Google Fonts.
2. Place both files inside `assets/fonts/`.
3. Uncomment the `fonts:` section in [pubspec.yaml](../pubspec.yaml).

### Configure Environment Secrets (`.env.json`)
```bash
copy .env.example.json .env.json
```
Fill in `SUPABASE_URL` and `SUPABASE_ANON_KEY` from **Supabase Dashboard → Project Settings → API**.
**Never commit `.env.json` or any `service_role` key.**

---

## 3. Running Automated Checks

```bash
flutter analyze
flutter test
```

What gets tested:
- [test/unit/money_and_date_utils_test.dart](../test/unit/money_and_date_utils_test.dart) — INR paise formatting & week ranges
- [test/unit/auth_state_test.dart](../test/unit/auth_state_test.dart) — Auth sign-in, error & sign-out flow
- [test/unit/sync_engine_test.dart](../test/unit/sync_engine_test.dart) — Backoff, conflicts, FK push order, 5s overlap, honest sync banner
- [test/unit/business_rules_test.dart](../test/unit/business_rules_test.dart) — All wage, commission, half-day, split-shift, advance, partial payment & historical rate rules (`U-01`..`U-22`)
- [test/widget/app_navigation_and_l10n_test.dart](../test/widget/app_navigation_and_l10n_test.dart) — 360dp compact layout + live English ↔ Kannada switch

Also run [test/sql/rls_isolation_test.sql](../test/sql/rls_isolation_test.sql) inside the Supabase SQL Editor (safe `BEGIN ... ROLLBACK`).

---

## 4. Building the Android APK (for Physical Phone Testing)

### Required Android Permissions
Confirm these exist in `android/app/src/main/AndroidManifest.xml` (inside `<manifest>`):
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

### Build Command
```bash
flutter build apk --release --dart-define-from-file=.env.json
```
Output file:
```text
build/app/outputs/flutter-apk/app-release.apk
```
Copy `app-release.apk` to your father's Android phone and tap to install (*Allow from this source* if prompted).

*(Optional for Play Store / long-term updates: generate an upload keystore with `keytool`, store credentials in `android/key.properties` — already git-ignored.)*

---

## 5. Building the iOS App (Requires macOS + Xcode)

> **Important:** iOS binaries cannot be compiled on Windows. Perform these steps on a Mac (or a macOS CI runner such as Codemagic / GitHub Actions).

1. Clone this repository on macOS.
2. Ensure `.env.json` is present locally (or passed via CI secrets).
3. Run:
   ```bash
   flutter pub get
   flutter gen-l10n
   dart run build_runner build --delete-conflicting-outputs
   cd ios && pod install && cd ..
   ```
4. Add Workmanager background task identifier in `ios/Runner/Info.plist`:
   ```xml
   <key>BGTaskSchedulerPermittedIdentifiers</key>
   <array>
     <string>painttrack_background_sync</string>
   </array>
   <key>UIBackgroundModes</key>
   <array>
     <string>fetch</string>
   </array>
   ```
5. Open `ios/Runner.xcworkspace` in **Xcode**:
   - Select the **Runner** target → **Signing & Capabilities**.
   - Choose your Apple Developer **Team** and unique **Bundle Identifier**.
   - Connect an iPhone (or pick Simulator) and press **Run (`⌘R`)**.
6. For distribution / TestFlight:
   ```bash
   flutter build ipa --release --dart-define-from-file=.env.json
   ```

---

## 6. Known Honest Gaps Before Production Release

- Because **Flutter SDK**, **Dart SDK**, **Android SDK**, **Git**, and **macOS/Xcode** are not installed in the initial development environment, the following must be executed once the SDKs are available:
  1. `flutter create --platforms=android,ios .`
  2. `dart run build_runner build` (generates `app_database.g.dart`)
  3. `flutter gen-l10n` (generates `app_localizations.dart`)
  4. `flutter analyze && flutter test`
  5. Live Supabase migration + RLS test run
  6. Complete remaining secondary screen bindings (`AttendanceHub`, `SiteAttendance`, `WeeklySettlement`, `CommissionReport`) once `app_database.g.dart` is generated and compiled
  7. Building `app-release.apk` and testing on a physical Android phone (plus iOS build on macOS/Xcode).

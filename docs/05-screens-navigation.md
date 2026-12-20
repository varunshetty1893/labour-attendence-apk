# 05 — Screens, Navigation & Bilingual Labels (EN / KN)

## 1. Visual Design System (Contractor-Friendly)

| Token | Value | Usage |
| --- | --- | --- |
| **Background** | `#F8FAFC` (very light grey) | Easy on eyes in bright sunlight |
| **Surface / Card** | `#FFFFFF` | Clean white cards with subtle border |
| **Primary Text** | `#0F172A` (dark slate) | High contrast readability |
| **Primary Brand** | `#1D4ED8` (clean blue) | Main action buttons & active tab |
| **Present** | `#16A34A` (green) | Present button, badge, totals |
| **Half-Day** | `#EA580C` (orange) | Half-day button, badge, pending sync |
| **Absent / Alert** | `#DC2626` (red) | Absent button, overdue/error alerts |
| **Min Button Height** | `52dp`–`56dp` | Easy thumb tap with rough/dusty hands |
| **Body Font Size** | `16sp`–`18sp` (titles `20sp`–`24sp`) | Readable without glasses |
| **Font Family** | `NotoSansKannada` + system sans fallback | Clean crisp Kannada & English rendering |

---

## 2. Bottom Navigation & Flow Map

5 top-level bottom navigation tabs (large icons + labels). **Settings** is opened from the gear icon on **Home**.

```mermaid
flowchart TD
    S01["01 Splash"] --> S02["02 Login"]
    S02 --> S03["03 Register / Setup"]
    S02 --> S04["04 Forgot Password"]
    S02 --> HOME

    subgraph SHELL["Main Bottom Navigation (5 Tabs)"]
        HOME["Tab 1: 05 Home"]
        ATT["Tab 2: Attendance\n16 Date -> Sites\n17 Site Attendance\n18 Central Register\n19 Daily Summary"]
        WRK["Tab 3: 06 Workers\n07 Add / 08 Edit\n09 Worker Profile"]
        PAY["Tab 4: Payments\n20 Weekly Settlement\n21 Payment Details\n22 Record Advance\n23 Payment History"]
        REP["Tab 5: 25 Reports\n24 Commission Report\n26 PDF / Excel Export"]
    end

    HOME -->|"Settings icon"| S27["27 Settings"]
    S27 --> S28["28 Language Selection"]
    HOME -->|"Add New Work Site"| S12["12 Work-Site List"]
    S12 --> S10["10 Customer List"] --> S11["11 Add Customer"]
    S12 --> S13["13 Add Work Site"]
    S12 --> S14["14 Work-Site Details"] --> S15["15 Assign Workers"]
    HOME -->|"Mark Today's Attendance"| ATT
```

---

## 3. Complete Screen Inventory (All 28 Required Screens)

| # | Screen Name | Route | Parent / Entry | Purpose | Key Actions |
| --- | --- | --- | --- | --- | --- |
| 01 | **Splash Screen** | `/splash` | App start | Show PaintTrack logo, restore offline session, route to Login or Home | Auto-redirect |
| 02 | **Login Screen** | `/login` | Auth | Email/password sign-in via Supabase | Sign In, Go to Register, Forgot Password |
| 03 | **Registration / Owner Setup** | `/register` | Login | Create contractor account + initial business name & language | Create Account |
| 04 | **Forgot Password** | `/forgot-password` | Login | Send password reset email (requires internet) | Send Reset Link |
| 05 | **Home Dashboard** | `/home` | Tab 1 | Date, day, sync badge, 8 summary cards, 2 big buttons, quick shortcuts | Mark Today's Attendance, Add New Work Site, View Today's Work, Weekly Settlement, Previous Records, Add Worker, Settings |
| 06 | **Worker List** | `/workers` | Tab 3 | Searchable list of painters & helpers (active/inactive filter) | Search, Filter, Open Profile, Add Worker |
| 07 | **Add Worker** | `/workers/add` | Workers / Home | Create worker with auto ID, type, customer rate, worker rate, auto commission | Save Worker (offline-safe) |
| 08 | **Edit Worker** | `/workers/:id/edit` | Worker Profile | Update name, phone, type, active status, or rates (logs `worker_rate_history`) | Save Changes, Mark Active/Inactive |
| 09 | **Worker Profile** | `/workers/:id` | Worker List | Worker details, rates, counts, site/attendance/advance/payment history, pending balance, date filter | Filter Dates, Edit, Record Advance, Settle Payment |
| 10 | **Customer List** | `/customers` | Work Sites / Settings | List & search customers | Add Customer, Select Customer |
| 11 | **Add Customer** | `/customers/add` | Customer List / Add Site | Enter customer name, phone (optional), notes | Save Customer |
| 12 | **Work-Site List** | `/work-sites` | Home / Attendance | Active & completed houses/sites with assigned worker count | Filter Active/Completed, Add Site, Open Site |
| 13 | **Add Work Site** | `/work-sites/add` | Home / Site List | Select/add customer, site name, address (opt), start/end date, optional customer rate override | Save Work Site |
| 14 | **Work-Site Details** | `/work-sites/:id` | Site List / Attendance | Site info, assigned workers by date, site-wise attendance, wages, commission, daily history | Assign Workers, Mark Attendance, Mark Completed, Edit |
| 15 | **Assign Workers** | `/work-sites/:id/assign` | Site Details / Site Attendance | Assign existing workers for a date; supports **Split Shift** (Morning/Afternoon) | Toggle Full/Morning/Afternoon, Save Assignment (blocks overlap) |
| 16 | **Date Selection & Sites Hub** | `/attendance` | Tab 2 | Pick date (default today), view active work sites & worker counts, toggle Register / Summary | Prev/Next Day, Pick Date, Open Site, Open Central Register, Open Summary |
| 17 | **Site-Wise Attendance** | `/attendance/site/:siteId` | Attendance Hub / Site Details | List workers assigned to site with 3 huge buttons: Present / Half Day / Absent | **Mark All Present**, 1-tap status, Quick-Assign Worker, Save Attendance |
| 18 | **Central Attendance Register** | `/attendance/register` | Attendance Hub / Home | All workers across ALL sites in one table | Filter by Date, Site, Worker, Present, Half-Day, Absent |
| 19 | **Daily Attendance Summary** | `/attendance/summary` | Attendance Hub / After Save | Totals: assigned, present, half-day, absent, worker wages, commission, customer charges | View Date, Share/Export Daily Report |
| 20 | **Weekly Settlement** | `/payments` | Tab 4 | Pick week/date range; show every worker's full/half/absent, earnings, advances, previous payments, payable, status badge | Pick Week, Open Worker Payment Details, Record Advance, View History |
| 21 | **Worker Payment Details** | `/payments/worker/:id` | Weekly Settlement | Day-by-day breakdown across sites, advance deductions, receipt view, settlement form | Enter Amount, Pick Cash/UPI/Other, **SETTLE PAYMENT**, View/Share Receipt |
| 22 | **Record Advance** | `/payments/advances` | Payments / Worker Profile | Record new advance (worker, amount, date, Cash/UPI/Other, note) + view/reverse history | Save Advance, Reverse Wrong Entry (audit logged) |
| 23 | **Payment History** | `/payments/history` | Payments | All payments filtered by worker & date range with status and receipt viewer | Filter, Open Receipt, Reverse Mistake (audit logged) |
| 24 | **Commission Report** | `/reports/commission` | Reports | Separate margin view: project labour charges, worker payments, commission (daily/weekly/monthly/site-wise/worker-wise) | Filter Period/Site/Worker, Export PDF/Excel |
| 25 | **General Reports** | `/reports` | Tab 5 | Hub for all 10 report types with date-range selector | Open Report, Export |
| 26 | **PDF / Excel Export** | `/reports/export` | Reports / Commission | Preview summary, choose Kannada/English labels, generate & share/print PDF or Excel | Generate PDF, Generate Excel, Share / Print |
| 27 | **Settings** | `/settings` | Home top bar | Language, change password, contractor profile, currency (INR), half-day method, settlement day, Backup & Sync (`SYNC NOW`), app info, logout | Edit Profile, Sync Now, Change Password, Logout |
| 28 | **Language Selection** | `/settings/language` | Settings / First run | Big visual cards for English & ಕನ್ನಡ (Kannada) | Select & Apply Immediately |

---

## 4. Kannada (`kn`) & English (`en`) i18n Key Dictionary

> **Note:** Native Kannada speaker review is recommended during Phase 2 QA to ensure local dialect phrasing feels completely natural to the contractor.

### Navigation & Common Actions
| ARB Key | English (`en`) | Kannada (`kn`) |
| --- | --- | --- |
| `appName` | PaintTrack | ಪೇಂಟ್‌ಟ್ರ್ಯಾಕ್ |
| `navHome` | Home | ಮುಖಪುಟ |
| `navAttendance` | Attendance | ಹಾಜರಾತಿ |
| `navWorkers` | Workers | ಕೆಲಸಗಾರರು |
| `navPayments` | Payments | ಪಾವತಿಗಳು |
| `navReports` | Reports | ವರದಿಗಳು |
| `actionSave` | Save | ಉಳಿಸಿ |
| `actionCancel` | Cancel | ರದ್ದುಮಾಡಿ |
| `actionConfirm` | Confirm | ದೃಢೀಕರಿಸಿ |
| `actionEdit` | Edit | ತಿದ್ದುಪಡಿ |
| `actionSearch` | Search | ಹುಡುಕಿ |
| `actionFilter` | Filter | ಫಿಲ್ಟರ್ |
| `actionBack` | Back | ಹಿಂದೆ |
| `actionRetry` | Retry | ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ |
| `savedLocally` | Saved on phone | ಫೋನ್‌ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ |

### Auth & Settings
| ARB Key | English (`en`) | Kannada (`kn`) |
| --- | --- | --- |
| `loginTitle` | Sign In | ಲಾಗಿನ್ |
| `emailLabel` | Email | ಇಮೇಲ್ |
| `passwordLabel` | Password | ಪಾಸ್‌ವರ್ಡ್ |
| `forgotPassword` | Forgot Password? | ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿದ್ದೀರಾ? |
| `createAccount` | Create Contractor Account | ಗುತ್ತಿಗೆದಾರರ ಖಾತೆ ರಚಿಸಿ |
| `logout` | Logout | ಲಾಗ್ ಔಟ್ |
| `logoutConfirm` | Are you sure you want to logout? | ನೀವು ಲಾಗ್ ಔಟ್ ಮಾಡಲು ಖಚಿತವಾಗಿ ಬಯಸುತ್ತೀರಾ? |
| `settingsTitle` | Settings | ಸೆಟ್ಟಿಂಗ್‌ಗಳು |
| `languageTitle` | Language | ಭಾಷೆ |
| `halfDayMethod` | Half-day Calculation | ಅರ್ಧ ದಿನದ ಲೆಕ್ಕಾಚಾರ |
| `settlementDay` | Weekly Payment Day | ವಾರದ ಪಾವತಿ ದಿನ |
| `syncNow` | Sync Now | ಈಗ ಸಿಂಕ್ ಮಾಡಿ |
| `backupAndSync` | Backup & Sync | ಬ್ಯಾಕಪ್ ಮತ್ತು ಸಿಂಕ್ |
| `changePassword` | Change Password | ಪಾಸ್‌ವರ್ಡ್ ಬದಲಾಯಿಸಿ |

### Home Dashboard
| ARB Key | English (`en`) | Kannada (`kn`) |
| --- | --- | --- |
| `markTodaysAttendance` | MARK TODAY'S ATTENDANCE | ಇಂದಿನ ಹಾಜರಾತಿ ಗುರುತಿಸಿ |
| `addNewWorkSite` | ADD NEW WORK SITE | ಹೊಸ ಕೆಲಸದ ಸ್ಥಳ ಸೇರಿಸಿ |
| `totalWorkers` | Total Workers | ಒಟ್ಟು ಕೆಲಸಗಾರರು |
| `presentWorkers` | Present | ಹಾಜರು |
| `halfDayWorkers` | Half Day | ಅರ್ಧ ದಿನ |
| `absentWorkers` | Absent | ಗೈರು |
| `activeWorkSites` | Active Work Sites | ಸಕ್ರಿಯ ಕೆಲಸದ ಸ್ಥಳಗಳು |
| `todaysWages` | Today's Worker Wages | ಇಂದಿನ ಕೆಲಸಗಾರರ ಕೂಲಿ |
| `todaysCommission` | Today's Commission | ಇಂದಿನ ಕಮಿಷನ್ |
| `pendingPayments` | Pending Payments | ಬಾಕಿ ಪಾವತಿಗಳು |

### Attendance, Workers & Work Sites
| ARB Key | English (`en`) | Kannada (`kn`) |
| --- | --- | --- |
| `statusPresent` | PRESENT | ಹಾಜರು |
| `statusHalfDay` | HALF DAY | ಅರ್ಧ ದಿನ |
| `statusAbsent` | ABSENT | ಗೈರು |
| `markAllPresent` | MARK ALL PRESENT | ಎಲ್ಲರನ್ನೂ ಹಾಜರು ಮಾಡಿ |
| `saveAttendance` | Save Attendance | ಹಾಜರಾತಿ ಉಳಿಸಿ |
| `attendanceSaved` | Attendance saved successfully | ಹಾಜರಾತಿ ಯಶಸ್ವಿಯಾಗಿ ಉಳಿಸಲಾಗಿದೆ |
| `centralRegister` | Central Attendance Register | ಕೇಂದ್ರ ಹಾಜರಾತಿ ಪುಸ್ತಕ |
| `workerTypePainter` | Painter | ಪೇಂಟರ್ |
| `workerTypeHelper` | Helper | ಸಹಾಯಕ |
| `customerRate` | Customer Rate (Daily) | ಗ್ರಾಹಕರ ದರ (ದಿನಕ್ಕೆ) |
| `workerRate` | Worker Payment (Daily) | ಕೆಲಸಗಾರರ ಕೂಲಿ (ದಿನಕ್ಕೆ) |
| `commission` | Contractor Commission | ಗುತ್ತಿಗೆದಾರರ ಕಮಿಷನ್ |
| `active` | Active | ಸಕ್ರಿಯ |
| `inactive` | Inactive | ನಿಷ್ಕ್ರಿಯ |
| `completed` | Completed | ಪೂರ್ಣಗೊಂಡಿದೆ |
| `workSite` | Work Site | ಕೆಲಸದ ಸ್ಥಳ |
| `customer` | Customer | ಗ್ರಾಹಕ |
| `assignWorkers` | Assign Workers | ಕೆಲಸಗಾರರನ್ನು ನಿಯೋಜಿಸಿ |
| `splitShift` | Split Shift (Morning / Afternoon) | ಅರ್ಧ-ಅರ್ಧ ಶಿಫ್ಟ್ (ಬೆಳಿಗ್ಗೆ / ಮಧ್ಯಾಹ್ನ) |
| `shiftMorning` | Morning | ಬೆಳಿಗ್ಗೆ |
| `shiftAfternoon` | Afternoon | ಮಧ್ಯಾಹ್ನ |
| `shiftFullDay` | Full Day | ಪೂರ್ಣ ದಿನ |

### Advances, Payments & Reports
| ARB Key | English (`en`) | Kannada (`kn`) |
| --- | --- | --- |
| `weeklySettlement` | Weekly Settlement | ವಾರದ ವೇತನ ಲೆಕ್ಕ |
| `recordAdvance` | Record Advance | ಮುಂಗಡ ದಾಖಲಿಸಿ |
| `advance` | Advance | ಮುಂಗಡ |
| `settlePayment` | SETTLE PAYMENT | ಪಾವತಿ ಮಾಡಿ |
| `amountPayable` | Amount Payable | ನೀಡಬೇಕಾದ ಮೊತ್ತ |
| `amountPaid` | Amount Paid | ನೀಡಿದ ಮೊತ್ತ |
| `paymentHistory` | Payment History | ಪಾವತಿ ಇತಿಹಾಸ |
| `paymentCash` | Cash | ನಗದು |
| `paymentUpi` | UPI | ಯುಪಿಐ (UPI) |
| `paymentOther` | Other | ಇತರೆ |
| `statusPaid` | PAID | ಪಾವತಿಸಲಾಗಿದೆ |
| `statusPartiallyPaid` | PARTIALLY PAID | ಭಾಗಶಃ ಪಾವತಿ |
| `statusPending` | PENDING | ಬಾಕಿ ಇದೆ |
| `commissionReport` | Commission Report | ಕಮಿಷನ್ ವರದಿ |
| `projectLabourCharge` | Project Labour Charge | ಒಟ್ಟು ಕೆಲಸದ ಬಿಲ್ ಮೊತ್ತ |
| `commissionDisclaimer` | Calculated margin — not cash collected | ಇದು ಲೆಕ್ಕಾಚಾರದ ಲಾಭ — ಗ್ರಾಹಕರಿಂದ ಪಡೆದ ನಗದು ಅಲ್ಲ |
| `exportPdf` | Export PDF | PDF ರಫ್ತು ಮಾಡಿ |
| `exportExcel` | Export Excel | Excel ರಫ್ತು ಮಾಡಿ |

### Error & Validation Messages
| ARB Key | English (`en`) | Kannada (`kn`) |
| --- | --- | --- |
| `errRequired` | This field is required | ಈ ಮಾಹಿತಿ ಅಗತ್ಯವಿದೆ |
| `errRateCommission` | Customer rate cannot be less than worker payment | ಗ್ರಾಹಕರ ದರ ಕೆಲಸಗಾರರ ಕೂಲಿಗಿಂತ ಕಡಿಮೆ ಇರಬಾರದು |
| `errOverlapAssign` | Worker is already assigned for this shift | ಈ ಕೆಲಸಗಾರರು ಈಗಾಗಲೇ ಈ ಸಮಯಕ್ಕೆ ನಿಯೋಜಿತರಾಗಿದ್ದಾರೆ |
| `errAmountPositive` | Enter an amount greater than 0 | 0 ಕ್ಕಿಂತ ಹೆಚ್ಚಿನ ಮೊತ್ತವನ್ನು ನಮೂದಿಸಿ |
| `errOverpayment` | Payment cannot exceed pending amount | ಪಾವತಿ ಬಾಕಿ ಮೊತ್ತಕ್ಕಿಂತ ಹೆಚ್ಚಿರಬಾರದು |
| `errInternetNeeded` | Internet connection required for this action | ಈ ಕಾರ್ಯಕ್ಕೆ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಅಗತ್ಯವಿದೆ |
| `warnPendingLogout` | You have unsynced records. Sync before logout? | ಸಿಂಕ್ ಆಗದ ದಾಖಲೆಗಳಿವೆ. ಲಾಗ್ ಔಟ್ ಮೊದಲು ಸಿಂಕ್ ಮಾಡಬೇಕೇ? |

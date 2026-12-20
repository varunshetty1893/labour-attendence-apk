// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'PaintTrack';

  @override
  String get appTagline => 'Painting Labour Attendance & Payments';

  @override
  String get navHome => 'Home';

  @override
  String get navAttendance => 'Attendance';

  @override
  String get navWorkers => 'Workers';

  @override
  String get navPayments => 'Payments';

  @override
  String get navReports => 'Reports';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionSearch => 'Search';

  @override
  String get actionFilter => 'Filter';

  @override
  String get actionBack => 'Back';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionDone => 'Done';

  @override
  String get savedLocally => 'Saved on phone';

  @override
  String get noDataYet => 'No records yet';

  @override
  String get comingInNextPhase =>
      'Will connect to local database & Supabase in Phases 3–5.';

  @override
  String get loginTitle => 'Sign In';

  @override
  String get registerTitle => 'Create Contractor Account';

  @override
  String get forgotPasswordTitle => 'Forgot Password';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get ownerNameLabel => 'Owner Name';

  @override
  String get businessNameLabel => 'Business Name';

  @override
  String get phoneLabel => 'Mobile Number (Optional)';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get createAccount => 'Create Contractor Account';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign In';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmTitle => 'Logout';

  @override
  String get logoutConfirm => 'Are you sure you want to logout?';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKannada => 'ಕನ್ನಡ (Kannada)';

  @override
  String get contractorProfile => 'Contractor Profile';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get halfDayMethod => 'Half-day Calculation';

  @override
  String get halfDayPercentOption => 'Percentage of daily rate (default 50%)';

  @override
  String get halfDayFixedOption => 'Fixed half-day amount';

  @override
  String get settlementDay => 'Weekly Payment Day';

  @override
  String get syncNow => 'Sync Now';

  @override
  String get backupAndSync => 'Backup & Sync';

  @override
  String get changePassword => 'Change Password';

  @override
  String get appInfo => 'App Information';

  @override
  String get appVersion => 'Version 1.0.0';

  @override
  String get markTodaysAttendance => 'MARK TODAY\'S ATTENDANCE';

  @override
  String get addNewWorkSite => 'ADD NEW WORK SITE';

  @override
  String get viewTodaysWork => 'View Today\'s Work';

  @override
  String get previousRecords => 'Previous Records';

  @override
  String get addWorker => 'Add Worker';

  @override
  String get editWorker => 'Edit Worker';

  @override
  String get workerProfile => 'Worker Profile';

  @override
  String get totalWorkers => 'Total Workers';

  @override
  String get presentWorkers => 'Present';

  @override
  String get halfDayWorkers => 'Half Day';

  @override
  String get absentWorkers => 'Absent';

  @override
  String get activeWorkSites => 'Active Work Sites';

  @override
  String get todaysWages => 'Today\'s Worker Wages';

  @override
  String get todaysCommission => 'Today\'s Commission';

  @override
  String get pendingPayments => 'Pending Payments';

  @override
  String get statusPresent => 'PRESENT';

  @override
  String get statusHalfDay => 'HALF DAY';

  @override
  String get statusOneAndHalf => '1.5 DAY';

  @override
  String get statusAbsent => 'ABSENT';

  @override
  String lockedAtSite(String siteName) {
    return 'Already marked at $siteName';
  }

  @override
  String get editWorkSite => 'Edit Work Site';

  @override
  String get markCompleted => 'Mark Completed';

  @override
  String get markActive => 'Mark Active';

  @override
  String get removeAssignment => 'Remove';

  @override
  String get markAllPresent => 'MARK ALL PRESENT';

  @override
  String get saveAttendance => 'Save Attendance';

  @override
  String get attendanceSaved => 'Attendance saved successfully';

  @override
  String get centralRegister => 'Central Attendance Register';

  @override
  String get dailySummary => 'Daily Attendance Summary';

  @override
  String get selectDate => 'Select Date';

  @override
  String get workerType => 'Worker Type';

  @override
  String get workerTypePainter => 'Painter';

  @override
  String get workerTypeHelper => 'Helper';

  @override
  String get workerName => 'Full Name';

  @override
  String get workerId => 'Worker ID';

  @override
  String get customerRate => 'Customer Rate (Daily)';

  @override
  String get workerRate => 'Worker Payment (Daily)';

  @override
  String get commission => 'Contractor Commission';

  @override
  String get dateAdded => 'Date Added';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get completed => 'Completed';

  @override
  String get all => 'All';

  @override
  String get customersTitle => 'Customers';

  @override
  String get addCustomer => 'Add Customer';

  @override
  String get customerName => 'Customer Name';

  @override
  String get notesLabel => 'Notes (Optional)';

  @override
  String get workSitesTitle => 'Work Sites';

  @override
  String get workSite => 'Work Site';

  @override
  String get customer => 'Customer';

  @override
  String get siteName => 'House / Site Name';

  @override
  String get addressLabel => 'Location / Address (Optional)';

  @override
  String get startDate => 'Start Date';

  @override
  String get endDate => 'End Date (Optional)';

  @override
  String get projectRateOverride => 'Project Customer Rate Override (Optional)';

  @override
  String get workSiteDetails => 'Work-Site Details';

  @override
  String get assignWorkers => 'Assign Workers';

  @override
  String get splitShift => 'Split Shift (Morning / Afternoon)';

  @override
  String get shiftMorning => 'Morning';

  @override
  String get shiftAfternoon => 'Afternoon';

  @override
  String get shiftFullDay => 'Full Day';

  @override
  String workersAssignedCount(int count) {
    return '$count workers';
  }

  @override
  String get weeklySettlement => 'Weekly Settlement';

  @override
  String get workerPaymentDetails => 'Worker Payment Details';

  @override
  String get recordAdvance => 'Record Advance';

  @override
  String get advance => 'Advance';

  @override
  String get advancesHistory => 'Advance History';

  @override
  String get settlePayment => 'SETTLE PAYMENT';

  @override
  String get amountLabel => 'Amount (₹)';

  @override
  String get amountPayable => 'Amount Payable';

  @override
  String get amountPaid => 'Amount Paid';

  @override
  String get totalEarnings => 'Total Earnings';

  @override
  String get totalAdvances => 'Total Advances';

  @override
  String get previousPaymentsLabel => 'Previous Payments';

  @override
  String get remainingBalance => 'Remaining Balance';

  @override
  String get paymentHistory => 'Payment History';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentUpi => 'UPI';

  @override
  String get paymentOther => 'Other';

  @override
  String get statusPaid => 'PAID';

  @override
  String get statusPartiallyPaid => 'PARTIALLY PAID';

  @override
  String get statusPending => 'PENDING';

  @override
  String get receiptTitle => 'Payment Receipt';

  @override
  String get fullDaysLabel => 'Full Days';

  @override
  String get halfDaysLabel => 'Half Days';

  @override
  String get absentDaysLabel => 'Absent Days';

  @override
  String get commissionReport => 'Commission Report';

  @override
  String get projectLabourCharge => 'Total Project Labour Charges';

  @override
  String get totalWorkerPayments => 'Total Painter / Helper Payments';

  @override
  String get commissionDisclaimer =>
      'Calculated margin from attendance — not cash collected from customers.';

  @override
  String get periodDaily => 'Daily';

  @override
  String get periodWeekly => 'Weekly';

  @override
  String get periodMonthly => 'Monthly';

  @override
  String get reportDailyAttendance => 'Daily Attendance Report';

  @override
  String get reportWeeklyAttendance => 'Weekly Attendance Report';

  @override
  String get reportMonthlyAttendance => 'Monthly Attendance Report';

  @override
  String get reportWorkerAttendance => 'Worker-wise Attendance';

  @override
  String get reportSiteAttendance => 'Work-site-wise Attendance';

  @override
  String get reportWeeklySalary => 'Weekly Salary Report';

  @override
  String get reportMonthlyWage => 'Monthly Wage Report';

  @override
  String get reportCommission => 'Contractor Commission Report';

  @override
  String get reportAdvanceHistory => 'Advance History Report';

  @override
  String get reportPaymentHistory => 'Payment History Report';

  @override
  String get exportTitle => 'Export Report';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get exportExcel => 'Export Excel';

  @override
  String get reportLanguage => 'Report Language';

  @override
  String get syncOnline => 'All synced';

  @override
  String get syncOffline => 'Offline (saved on phone)';

  @override
  String get syncSyncing => 'Syncing…';

  @override
  String syncPending(int count) {
    return '$count waiting to sync';
  }

  @override
  String get syncError => 'Sync failed — tap to retry';

  @override
  String syncConflict(int count) {
    return 'Needs review ($count)';
  }

  @override
  String get lastSyncedLabel => 'Last synced';

  @override
  String get neverSynced => 'Not synced yet';

  @override
  String get errRequired => 'This field is required';

  @override
  String get errInvalidEmail => 'Enter a valid email address';

  @override
  String get errInvalidPhone => 'Enter a valid 10-digit mobile number';

  @override
  String get errInvalidNumber => 'Enter a valid amount (0 or more)';

  @override
  String get errEndDateBeforeStart => 'End date cannot be before start date';

  @override
  String get deleteWorker => 'Delete Worker';

  @override
  String get deleteWorkerConfirm =>
      'Are you sure you want to remove this worker?';

  @override
  String get deleteWorkerHasHistory =>
      'This worker has attendance or payment records, so they will be marked Inactive instead of deleted to keep past accounts accurate.';

  @override
  String get markInactive => 'Mark Inactive';

  @override
  String get workerRemoved => 'Worker removed';

  @override
  String get midWeekRange => 'Custom / Mid-Week';

  @override
  String get ownerPaymentsTitle => 'Owner Payments Received';

  @override
  String get recordOwnerPayment => 'Record Owner Payment';

  @override
  String get ownerReceivedLabel => 'Received from Owner';

  @override
  String get ownerBalanceLabel => 'Balance from Owner';

  @override
  String get ownerTotalBilledLabel => 'Total Site Bill';

  @override
  String get errPasswordShort => 'Password must be at least 6 characters';

  @override
  String get errPasswordMismatch => 'Passwords do not match';

  @override
  String get errRateCommission =>
      'Customer rate cannot be less than worker payment';

  @override
  String get errOverlapAssign => 'Worker is already assigned for this shift';

  @override
  String get errAmountPositive => 'Enter an amount greater than 0';

  @override
  String get errOverpayment => 'Payment cannot exceed pending amount';

  @override
  String get errInternetNeeded =>
      'Internet connection required for this action';

  @override
  String get warnPendingLogout =>
      'You have unsynced records. Sync before logout?';

  @override
  String get dayMon => 'Monday';

  @override
  String get dayTue => 'Tuesday';

  @override
  String get dayWed => 'Wednesday';

  @override
  String get dayThu => 'Thursday';

  @override
  String get dayFri => 'Friday';

  @override
  String get daySat => 'Saturday';

  @override
  String get daySun => 'Sunday';
}

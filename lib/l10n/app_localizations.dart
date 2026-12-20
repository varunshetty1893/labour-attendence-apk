import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kn.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('kn')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'PaintTrack'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Painting Labour Attendance & Payments'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get navAttendance;

  /// No description provided for @navWorkers.
  ///
  /// In en, this message translates to:
  /// **'Workers'**
  String get navWorkers;

  /// No description provided for @navPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get navPayments;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get actionConfirm;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get actionSearch;

  /// No description provided for @actionFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get actionFilter;

  /// No description provided for @actionBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @savedLocally.
  ///
  /// In en, this message translates to:
  /// **'Saved on phone'**
  String get savedLocally;

  /// No description provided for @noDataYet.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get noDataYet;

  /// No description provided for @comingInNextPhase.
  ///
  /// In en, this message translates to:
  /// **'Will connect to local database & Supabase in Phases 3–5.'**
  String get comingInNextPhase;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Contractor Account'**
  String get registerTitle;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordLabel;

  /// No description provided for @ownerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Owner Name'**
  String get ownerNameLabel;

  /// No description provided for @businessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business Name'**
  String get businessNameLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number (Optional)'**
  String get phoneLabel;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Contractor Account'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign In'**
  String get alreadyHaveAccount;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageKannada.
  ///
  /// In en, this message translates to:
  /// **'ಕನ್ನಡ (Kannada)'**
  String get languageKannada;

  /// No description provided for @contractorProfile.
  ///
  /// In en, this message translates to:
  /// **'Contractor Profile'**
  String get contractorProfile;

  /// No description provided for @currencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// No description provided for @halfDayMethod.
  ///
  /// In en, this message translates to:
  /// **'Half-day Calculation'**
  String get halfDayMethod;

  /// No description provided for @halfDayPercentOption.
  ///
  /// In en, this message translates to:
  /// **'Percentage of daily rate (default 50%)'**
  String get halfDayPercentOption;

  /// No description provided for @halfDayFixedOption.
  ///
  /// In en, this message translates to:
  /// **'Fixed half-day amount'**
  String get halfDayFixedOption;

  /// No description provided for @settlementDay.
  ///
  /// In en, this message translates to:
  /// **'Weekly Payment Day'**
  String get settlementDay;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get syncNow;

  /// No description provided for @backupAndSync.
  ///
  /// In en, this message translates to:
  /// **'Backup & Sync'**
  String get backupAndSync;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'App Information'**
  String get appInfo;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get appVersion;

  /// No description provided for @markTodaysAttendance.
  ///
  /// In en, this message translates to:
  /// **'MARK TODAY\'S ATTENDANCE'**
  String get markTodaysAttendance;

  /// No description provided for @addNewWorkSite.
  ///
  /// In en, this message translates to:
  /// **'ADD NEW WORK SITE'**
  String get addNewWorkSite;

  /// No description provided for @viewTodaysWork.
  ///
  /// In en, this message translates to:
  /// **'View Today\'s Work'**
  String get viewTodaysWork;

  /// No description provided for @previousRecords.
  ///
  /// In en, this message translates to:
  /// **'Previous Records'**
  String get previousRecords;

  /// No description provided for @addWorker.
  ///
  /// In en, this message translates to:
  /// **'Add Worker'**
  String get addWorker;

  /// No description provided for @editWorker.
  ///
  /// In en, this message translates to:
  /// **'Edit Worker'**
  String get editWorker;

  /// No description provided for @workerProfile.
  ///
  /// In en, this message translates to:
  /// **'Worker Profile'**
  String get workerProfile;

  /// No description provided for @totalWorkers.
  ///
  /// In en, this message translates to:
  /// **'Total Workers'**
  String get totalWorkers;

  /// No description provided for @presentWorkers.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get presentWorkers;

  /// No description provided for @halfDayWorkers.
  ///
  /// In en, this message translates to:
  /// **'Half Day'**
  String get halfDayWorkers;

  /// No description provided for @absentWorkers.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get absentWorkers;

  /// No description provided for @activeWorkSites.
  ///
  /// In en, this message translates to:
  /// **'Active Work Sites'**
  String get activeWorkSites;

  /// No description provided for @todaysWages.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Worker Wages'**
  String get todaysWages;

  /// No description provided for @todaysCommission.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Commission'**
  String get todaysCommission;

  /// No description provided for @pendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Pending Payments'**
  String get pendingPayments;

  /// No description provided for @statusPresent.
  ///
  /// In en, this message translates to:
  /// **'PRESENT'**
  String get statusPresent;

  /// No description provided for @statusHalfDay.
  ///
  /// In en, this message translates to:
  /// **'HALF DAY'**
  String get statusHalfDay;

  /// No description provided for @statusOneAndHalf.
  ///
  /// In en, this message translates to:
  /// **'1.5 DAY'**
  String get statusOneAndHalf;

  /// No description provided for @statusAbsent.
  ///
  /// In en, this message translates to:
  /// **'ABSENT'**
  String get statusAbsent;

  /// No description provided for @lockedAtSite.
  ///
  /// In en, this message translates to:
  /// **'Already marked at {siteName}'**
  String lockedAtSite(String siteName);

  /// No description provided for @editWorkSite.
  ///
  /// In en, this message translates to:
  /// **'Edit Work Site'**
  String get editWorkSite;

  /// No description provided for @markCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark Completed'**
  String get markCompleted;

  /// No description provided for @markActive.
  ///
  /// In en, this message translates to:
  /// **'Mark Active'**
  String get markActive;

  /// No description provided for @removeAssignment.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeAssignment;

  /// No description provided for @markAllPresent.
  ///
  /// In en, this message translates to:
  /// **'MARK ALL PRESENT'**
  String get markAllPresent;

  /// No description provided for @saveAttendance.
  ///
  /// In en, this message translates to:
  /// **'Save Attendance'**
  String get saveAttendance;

  /// No description provided for @attendanceSaved.
  ///
  /// In en, this message translates to:
  /// **'Attendance saved successfully'**
  String get attendanceSaved;

  /// No description provided for @centralRegister.
  ///
  /// In en, this message translates to:
  /// **'Central Attendance Register'**
  String get centralRegister;

  /// No description provided for @dailySummary.
  ///
  /// In en, this message translates to:
  /// **'Daily Attendance Summary'**
  String get dailySummary;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @workerType.
  ///
  /// In en, this message translates to:
  /// **'Worker Type'**
  String get workerType;

  /// No description provided for @workerTypePainter.
  ///
  /// In en, this message translates to:
  /// **'Painter'**
  String get workerTypePainter;

  /// No description provided for @workerTypeHelper.
  ///
  /// In en, this message translates to:
  /// **'Helper'**
  String get workerTypeHelper;

  /// No description provided for @workerName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get workerName;

  /// No description provided for @workerId.
  ///
  /// In en, this message translates to:
  /// **'Worker ID'**
  String get workerId;

  /// No description provided for @customerRate.
  ///
  /// In en, this message translates to:
  /// **'Customer Rate (Daily)'**
  String get customerRate;

  /// No description provided for @workerRate.
  ///
  /// In en, this message translates to:
  /// **'Worker Payment (Daily)'**
  String get workerRate;

  /// No description provided for @commission.
  ///
  /// In en, this message translates to:
  /// **'Contractor Commission'**
  String get commission;

  /// No description provided for @dateAdded.
  ///
  /// In en, this message translates to:
  /// **'Date Added'**
  String get dateAdded;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @customersTitle.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customersTitle;

  /// No description provided for @addCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add Customer'**
  String get addCustomer;

  /// No description provided for @customerName.
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get customerName;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get notesLabel;

  /// No description provided for @workSitesTitle.
  ///
  /// In en, this message translates to:
  /// **'Work Sites'**
  String get workSitesTitle;

  /// No description provided for @workSite.
  ///
  /// In en, this message translates to:
  /// **'Work Site'**
  String get workSite;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @siteName.
  ///
  /// In en, this message translates to:
  /// **'House / Site Name'**
  String get siteName;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Location / Address (Optional)'**
  String get addressLabel;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date (Optional)'**
  String get endDate;

  /// No description provided for @projectRateOverride.
  ///
  /// In en, this message translates to:
  /// **'Project Customer Rate Override (Optional)'**
  String get projectRateOverride;

  /// No description provided for @workSiteDetails.
  ///
  /// In en, this message translates to:
  /// **'Work-Site Details'**
  String get workSiteDetails;

  /// No description provided for @assignWorkers.
  ///
  /// In en, this message translates to:
  /// **'Assign Workers'**
  String get assignWorkers;

  /// No description provided for @splitShift.
  ///
  /// In en, this message translates to:
  /// **'Split Shift (Morning / Afternoon)'**
  String get splitShift;

  /// No description provided for @shiftMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get shiftMorning;

  /// No description provided for @shiftAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get shiftAfternoon;

  /// No description provided for @shiftFullDay.
  ///
  /// In en, this message translates to:
  /// **'Full Day'**
  String get shiftFullDay;

  /// No description provided for @workersAssignedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} workers'**
  String workersAssignedCount(int count);

  /// No description provided for @weeklySettlement.
  ///
  /// In en, this message translates to:
  /// **'Weekly Settlement'**
  String get weeklySettlement;

  /// No description provided for @workerPaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Worker Payment Details'**
  String get workerPaymentDetails;

  /// No description provided for @recordAdvance.
  ///
  /// In en, this message translates to:
  /// **'Record Advance'**
  String get recordAdvance;

  /// No description provided for @advance.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get advance;

  /// No description provided for @advancesHistory.
  ///
  /// In en, this message translates to:
  /// **'Advance History'**
  String get advancesHistory;

  /// No description provided for @settlePayment.
  ///
  /// In en, this message translates to:
  /// **'SETTLE PAYMENT'**
  String get settlePayment;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (₹)'**
  String get amountLabel;

  /// No description provided for @amountPayable.
  ///
  /// In en, this message translates to:
  /// **'Amount Payable'**
  String get amountPayable;

  /// No description provided for @amountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount Paid'**
  String get amountPaid;

  /// No description provided for @totalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total Earnings'**
  String get totalEarnings;

  /// No description provided for @totalAdvances.
  ///
  /// In en, this message translates to:
  /// **'Total Advances'**
  String get totalAdvances;

  /// No description provided for @previousPaymentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous Payments'**
  String get previousPaymentsLabel;

  /// No description provided for @remainingBalance.
  ///
  /// In en, this message translates to:
  /// **'Remaining Balance'**
  String get remainingBalance;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistory;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @paymentCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentCash;

  /// No description provided for @paymentUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get paymentUpi;

  /// No description provided for @paymentOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get paymentOther;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'PAID'**
  String get statusPaid;

  /// No description provided for @statusPartiallyPaid.
  ///
  /// In en, this message translates to:
  /// **'PARTIALLY PAID'**
  String get statusPartiallyPaid;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get statusPending;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Receipt'**
  String get receiptTitle;

  /// No description provided for @fullDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Days'**
  String get fullDaysLabel;

  /// No description provided for @halfDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Half Days'**
  String get halfDaysLabel;

  /// No description provided for @absentDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Absent Days'**
  String get absentDaysLabel;

  /// No description provided for @commissionReport.
  ///
  /// In en, this message translates to:
  /// **'Commission Report'**
  String get commissionReport;

  /// No description provided for @projectLabourCharge.
  ///
  /// In en, this message translates to:
  /// **'Total Project Labour Charges'**
  String get projectLabourCharge;

  /// No description provided for @totalWorkerPayments.
  ///
  /// In en, this message translates to:
  /// **'Total Painter / Helper Payments'**
  String get totalWorkerPayments;

  /// No description provided for @commissionDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Calculated margin from attendance — not cash collected from customers.'**
  String get commissionDisclaimer;

  /// No description provided for @periodDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get periodDaily;

  /// No description provided for @periodWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get periodWeekly;

  /// No description provided for @periodMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get periodMonthly;

  /// No description provided for @reportDailyAttendance.
  ///
  /// In en, this message translates to:
  /// **'Daily Attendance Report'**
  String get reportDailyAttendance;

  /// No description provided for @reportWeeklyAttendance.
  ///
  /// In en, this message translates to:
  /// **'Weekly Attendance Report'**
  String get reportWeeklyAttendance;

  /// No description provided for @reportMonthlyAttendance.
  ///
  /// In en, this message translates to:
  /// **'Monthly Attendance Report'**
  String get reportMonthlyAttendance;

  /// No description provided for @reportWorkerAttendance.
  ///
  /// In en, this message translates to:
  /// **'Worker-wise Attendance'**
  String get reportWorkerAttendance;

  /// No description provided for @reportSiteAttendance.
  ///
  /// In en, this message translates to:
  /// **'Work-site-wise Attendance'**
  String get reportSiteAttendance;

  /// No description provided for @reportWeeklySalary.
  ///
  /// In en, this message translates to:
  /// **'Weekly Salary Report'**
  String get reportWeeklySalary;

  /// No description provided for @reportMonthlyWage.
  ///
  /// In en, this message translates to:
  /// **'Monthly Wage Report'**
  String get reportMonthlyWage;

  /// No description provided for @reportCommission.
  ///
  /// In en, this message translates to:
  /// **'Contractor Commission Report'**
  String get reportCommission;

  /// No description provided for @reportAdvanceHistory.
  ///
  /// In en, this message translates to:
  /// **'Advance History Report'**
  String get reportAdvanceHistory;

  /// No description provided for @reportPaymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History Report'**
  String get reportPaymentHistory;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Report'**
  String get exportTitle;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @exportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export Excel'**
  String get exportExcel;

  /// No description provided for @reportLanguage.
  ///
  /// In en, this message translates to:
  /// **'Report Language'**
  String get reportLanguage;

  /// No description provided for @syncOnline.
  ///
  /// In en, this message translates to:
  /// **'All synced'**
  String get syncOnline;

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline (saved on phone)'**
  String get syncOffline;

  /// No description provided for @syncSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncSyncing;

  /// No description provided for @syncPending.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting to sync'**
  String syncPending(int count);

  /// No description provided for @syncError.
  ///
  /// In en, this message translates to:
  /// **'Sync failed — tap to retry'**
  String get syncError;

  /// No description provided for @syncConflict.
  ///
  /// In en, this message translates to:
  /// **'Needs review ({count})'**
  String syncConflict(int count);

  /// No description provided for @lastSyncedLabel.
  ///
  /// In en, this message translates to:
  /// **'Last synced'**
  String get lastSyncedLabel;

  /// No description provided for @neverSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get neverSynced;

  /// No description provided for @errRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errRequired;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get errInvalidEmail;

  /// No description provided for @errInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit mobile number'**
  String get errInvalidPhone;

  /// No description provided for @errInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount (0 or more)'**
  String get errInvalidNumber;

  /// No description provided for @errEndDateBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'End date cannot be before start date'**
  String get errEndDateBeforeStart;

  /// No description provided for @deleteWorker.
  ///
  /// In en, this message translates to:
  /// **'Delete Worker'**
  String get deleteWorker;

  /// No description provided for @deleteWorkerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this worker?'**
  String get deleteWorkerConfirm;

  /// No description provided for @deleteWorkerHasHistory.
  ///
  /// In en, this message translates to:
  /// **'This worker has attendance or payment records, so they will be marked Inactive instead of deleted to keep past accounts accurate.'**
  String get deleteWorkerHasHistory;

  /// No description provided for @markInactive.
  ///
  /// In en, this message translates to:
  /// **'Mark Inactive'**
  String get markInactive;

  /// No description provided for @workerRemoved.
  ///
  /// In en, this message translates to:
  /// **'Worker removed'**
  String get workerRemoved;

  /// No description provided for @midWeekRange.
  ///
  /// In en, this message translates to:
  /// **'Custom / Mid-Week'**
  String get midWeekRange;

  /// No description provided for @ownerPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Owner Payments Received'**
  String get ownerPaymentsTitle;

  /// No description provided for @recordOwnerPayment.
  ///
  /// In en, this message translates to:
  /// **'Record Owner Payment'**
  String get recordOwnerPayment;

  /// No description provided for @ownerReceivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Received from Owner'**
  String get ownerReceivedLabel;

  /// No description provided for @ownerBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance from Owner'**
  String get ownerBalanceLabel;

  /// No description provided for @ownerTotalBilledLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Site Bill'**
  String get ownerTotalBilledLabel;

  /// No description provided for @errPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get errPasswordShort;

  /// No description provided for @errPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get errPasswordMismatch;

  /// No description provided for @errRateCommission.
  ///
  /// In en, this message translates to:
  /// **'Customer rate cannot be less than worker payment'**
  String get errRateCommission;

  /// No description provided for @errOverlapAssign.
  ///
  /// In en, this message translates to:
  /// **'Worker is already assigned for this shift'**
  String get errOverlapAssign;

  /// No description provided for @errAmountPositive.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than 0'**
  String get errAmountPositive;

  /// No description provided for @errOverpayment.
  ///
  /// In en, this message translates to:
  /// **'Payment cannot exceed pending amount'**
  String get errOverpayment;

  /// No description provided for @errInternetNeeded.
  ///
  /// In en, this message translates to:
  /// **'Internet connection required for this action'**
  String get errInternetNeeded;

  /// No description provided for @warnPendingLogout.
  ///
  /// In en, this message translates to:
  /// **'You have unsynced records. Sync before logout?'**
  String get warnPendingLogout;

  /// No description provided for @dayMon.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get daySun;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'kn'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kn':
      return AppLocalizationsKn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

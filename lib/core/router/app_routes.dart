/// Route path constants for all 28 PaintTrack screens.
class AppRoutes {
  const AppRoutes._();

  // Auth (01-04)
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Tab 1: Home (05)
  static const String home = '/home';

  // Tab 2: Attendance (16-19)
  static const String attendance = '/attendance';
  static const String siteAttendance = '/attendance/site/:siteId';
  static const String centralRegister = '/attendance/register';
  static const String dailySummary = '/attendance/summary';

  // Tab 3: Workers (06-09)
  static const String workers = '/workers';
  static const String addWorker = '/workers/add';
  static const String editWorker = '/workers/:id/edit';
  static const String workerProfile = '/workers/:id';

  // Customers (10-11)
  static const String customers = '/customers';
  static const String addCustomer = '/customers/add';

  // Work Sites (12-15)
  static const String workSites = '/work-sites';
  static const String addWorkSite = '/work-sites/add';
  static const String workSiteDetails = '/work-sites/:id';
  static const String assignWorkers = '/work-sites/:id/assign';

  // Tab 4: Payments & Advances (20-23)
  static const String payments = '/payments';
  static const String workerPaymentDetails = '/payments/worker/:id';
  static const String recordAdvance = '/payments/advances';
  static const String paymentHistory = '/payments/history';

  // Tab 5: Reports (24-26)
  static const String reports = '/reports';
  static const String commissionReport = '/reports/commission';
  static const String exportReport = '/reports/export';

  // Settings (27-28)
  static const String settings = '/settings';
  static const String language = '/settings/language';
}

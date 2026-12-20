enum ReportType {
  dailyAttendance,
  weeklyAttendance,
  monthlyAttendance,
  workerAttendance,
  siteAttendance,
  weeklySalary,
  monthlyWage,
  commission,
  advanceHistory,
  paymentHistory,
}

/// Clean tabular report payload shared by both PDF and Excel exporters.
class ReportTableData {
  const ReportTableData({
    required this.title,
    required this.subtitle,
    required this.headers,
    required this.rows,
    this.totalsRow,
    this.footerNote,
    this.languageCode = 'en',
  });

  final String title;
  final String subtitle;
  final List<String> headers;
  final List<List<String>> rows;
  final List<String>? totalsRow;
  final String? footerNote;
  final String languageCode; // 'en' or 'kn'
}

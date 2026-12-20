import 'package:intl/intl.dart';

/// Timezone-safe calendar date helpers (`YYYY-MM-DD`) used across attendance and settlements.
class AppDateUtils {
  const AppDateUtils._();

  static final DateFormat _iso = DateFormat('yyyy-MM-dd');
  static final DateFormat _display = DateFormat('dd-MM-yyyy');
  static final DateFormat _dayName = DateFormat('EEEE');

  static String toIsoDate(DateTime date) =>
      _iso.format(DateTime(date.year, date.month, date.day));

  static DateTime fromIsoDate(String iso) {
    final parts = iso.split('-');
    if (parts.length != 3) return DateTime.now();
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  static String formatDisplay(DateTime date) => _display.format(date);

  static String formatDayName(DateTime date, {String? locale}) {
    try {
      return DateFormat('EEEE', locale).format(date);
    } catch (_) {
      return _dayName.format(date);
    }
  }

  /// Returns `(weekStart, weekEnd)` inclusive ending on [settlementDay] (ISO 1=Mon..7=Sun).
  /// Example: default `settlementDay = 7` (Sunday) returns Monday..Sunday.
  static (DateTime, DateTime) weekRangeForDate(
    DateTime date, {
    int settlementDay = 7,
  }) {
    final clean = DateTime(date.year, date.month, date.day);
    final daysUntilEnd = (settlementDay - clean.weekday + 7) % 7;
    final weekEnd = clean.add(Duration(days: daysUntilEnd));
    final weekStart = weekEnd.subtract(const Duration(days: 6));
    return (weekStart, weekEnd);
  }
}

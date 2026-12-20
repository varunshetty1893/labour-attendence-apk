import 'package:intl/intl.dart';

/// All monetary values in PaintTrack are stored as integer paise (₹1 = 100 paise)
/// to avoid floating-point rounding bugs in wage, commission and settlement math.
class MoneyUtils {
  const MoneyUtils._();

  static final NumberFormat _inrWhole = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final NumberFormat _inrPaise = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  /// Formats integer paise to INR string. Shows decimals only when non-zero paise exist.
  static String formatPaise(int paise) {
    final rupees = paise / 100.0;
    if (paise % 100 == 0) {
      return _inrWhole.format(rupees);
    }
    return _inrPaise.format(rupees);
  }

  /// Parses user-entered rupee string (e.g. "850", "850.50", "1,200") into integer paise.
  /// Returns `null` if invalid.
  static int? parseRupeesToPaise(String raw) {
    final cleaned = raw.trim().replaceAll('₹', '').replaceAll(',', '');
    if (cleaned.isEmpty) return null;
    final parsed = double.tryParse(cleaned);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) return null;
    return (parsed * 100).round();
  }
}

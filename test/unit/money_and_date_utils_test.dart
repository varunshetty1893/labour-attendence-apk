import 'package:flutter_test/flutter_test.dart';
import 'package:paint_track/core/utils/date_utils.dart';
import 'package:paint_track/core/utils/money_utils.dart';

void main() {
  group('MoneyUtils', () {
    test('formats whole rupees without decimals', () {
      expect(MoneyUtils.formatPaise(85000), '₹850');
      expect(MoneyUtils.formatPaise(382500), '₹3,825');
      expect(MoneyUtils.formatPaise(0), '₹0');
    });

    test('formats non-zero paise with two decimals', () {
      expect(MoneyUtils.formatPaise(42550), '₹425.50');
    });

    test('parses user input strings into integer paise', () {
      expect(MoneyUtils.parseRupeesToPaise('850'), 85000);
      expect(MoneyUtils.parseRupeesToPaise('₹1,200.50'), 120050);
      expect(MoneyUtils.parseRupeesToPaise(''), isNull);
      expect(MoneyUtils.parseRupeesToPaise('abc'), isNull);
    });
  });

  group('AppDateUtils', () {
    test('round-trips ISO dates', () {
      final date = DateTime(2026, 12, 20);
      expect(AppDateUtils.toIsoDate(date), '2026-12-20');
      expect(AppDateUtils.formatDisplay(date), '20-12-2026');
      expect(AppDateUtils.fromIsoDate('2026-12-20'), date);
    });

    test('calculates Monday..Sunday week range for Sunday settlement', () {
      final wed = DateTime(2026, 12, 16); // Wednesday
      final (start, end) = AppDateUtils.weekRangeForDate(wed, settlementDay: 7);
      expect(AppDateUtils.toIsoDate(start), '2026-12-14'); // Monday
      expect(AppDateUtils.toIsoDate(end), '2026-12-20'); // Sunday
    });
  });
}

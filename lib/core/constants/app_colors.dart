import 'package:flutter/material.dart';

/// PaintTrack high-contrast light-theme color palette tailored for sunlight readability.
class AppColors {
  const AppColors._();

  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFEDF2F7);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);

  static const Color primary = Color(0xFF1D4ED8);
  static const Color primaryLight = Color(0xFFDBEAFE);

  // Semantic attendance & status colors (spec section 2 & 8)
  static const Color present = Color(0xFF16A34A);
  static const Color presentLight = Color(0xFFDCFCE7);

  static const Color halfDay = Color(0xFFEA580C);
  static const Color halfDayLight = Color(0xFFFFEDD5);

  static const Color absent = Color(0xFFDC2626);
  static const Color absentLight = Color(0xFFFEE2E2);

  static const Color warning = Color(0xFFD97706);
  static const Color warningLight = Color(0xFFFEF3C7);

  static const Color offline = Color(0xFF64748B);
  static const Color offlineLight = Color(0xFFF1F5F9);
}

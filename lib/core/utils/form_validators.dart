import 'money_utils.dart';

/// Shared form validation helpers and required `*` label formatter.
class FormValidators {
  const FormValidators._();

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _tenDigitsRegex = RegExp(r'^\d{10}$');

  /// Appends `*` to required field labels so users clearly see mandatory inputs.
  static String requiredLabel(String label) =>
      label.trimRight().endsWith('*') ? label : '$label *';

  static String? requiredText(
    String? value, {
    required String errRequired,
    int minLength = 1,
    String? errTooShort,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return errRequired;
    if (trimmed.length < minLength) return errTooShort ?? errRequired;
    return null;
  }

  static String? email(
    String? value, {
    required String errRequired,
    required String errInvalidEmail,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return errRequired;
    if (!_emailRegex.hasMatch(trimmed)) return errInvalidEmail;
    return null;
  }

  static String? password(
    String? value, {
    required String errRequired,
    required String errShort,
  }) {
    if (value == null || value.isEmpty) return errRequired;
    if (value.length < 6) return errShort;
    return null;
  }

  /// Optional phone field: allows empty, or validates a 10-digit Indian mobile number.
  static String? optionalPhone(
    String? value, {
    required String errInvalidPhone,
  }) {
    final raw = value?.trim() ?? '';
    if (raw.isEmpty) return null;
    var digits = raw.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (digits.startsWith('+91')) {
      digits = digits.substring(3);
    } else if (digits.startsWith('91') && digits.length == 12) {
      digits = digits.substring(2);
    }
    if (!_tenDigitsRegex.hasMatch(digits)) return errInvalidPhone;
    return null;
  }

  static String? positiveRupees(
    String? value, {
    required String errRequired,
    required String errPositive,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return errRequired;
    final parsed = MoneyUtils.parseRupeesToPaise(trimmed);
    if (parsed == null || parsed <= 0) return errPositive;
    return null;
  }

  static String? nonNegativeRupees(
    String? value, {
    required String errRequired,
    required String errInvalidNumber,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return errRequired;
    final parsed = MoneyUtils.parseRupeesToPaise(trimmed);
    if (parsed == null || parsed < 0) return errInvalidNumber;
    return null;
  }

  static String? optionalNonNegativeRupees(
    String? value, {
    required String errInvalidNumber,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final parsed = MoneyUtils.parseRupeesToPaise(trimmed);
    if (parsed == null || parsed < 0) return errInvalidNumber;
    return null;
  }
}

import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Maps technical Supabase/network exceptions into simple contractor-friendly
/// English or Kannada messages.
class AuthErrorMapper {
  const AuthErrorMapper._();

  static String toFriendlyMessage(Object error, {required String languageCode}) {
    final isKn = languageCode == 'kn';

    if (error is SocketException) {
      return isKn
          ? 'ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕವಿಲ್ಲ. ದಯವಿಟ್ಟು ವೈ-ಫೈ ಅಥವಾ ಮೊಬೈಲ್ ಡೇಟಾ ಆನ್ ಮಾಡಿ.'
          : 'No internet connection. Please turn on Wi-Fi or mobile data and try again.';
    }

    if (error is AuthException) {
      final code = (error.code ?? '').toLowerCase();
      final msg = error.message.toLowerCase();

      if (code == 'over_email_send_rate_limit' ||
          error.statusCode == '429' ||
          msg.contains('rate limit')) {
        return isKn
            ? 'ಹೆಚ್ಚು ಬಾರಿ ಪ್ರಯತ್ನಿಸಲಾಗಿದೆ. ದಯವಿಟ್ಟು ಸ್ವಲ್ಪ ಸಮಯ ಕಾದು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.'
            : 'Too many email requests. Please wait a few minutes and try again.';
      }

      if (code == 'email_not_confirmed' || msg.contains('email not confirmed')) {
        return isKn
            ? 'ನಿಮ್ಮ ಇಮೇಲ್ ಇನ್ನೂ ದೃಢೀಕರಿಸಲ್ಪಟ್ಟಿಲ್ಲ. ದಯವಿಟ್ಟು ಇಮೇಲ್ ಇನ್‌ಬಾಕ್ಸ್ ಪರಿಶೀಲಿಸಿ.'
            : 'Your email is not confirmed yet. Please check your inbox and click the confirmation link.';
      }

      if (code == 'invalid_credentials' ||
          msg.contains('invalid login credentials')) {
        return isKn
            ? 'ಇಮೇಲ್ ಅಥವಾ ಪಾಸ್‌ವರ್ಡ್ ತಪ್ಪಾಗಿದೆ. ದಯವಿಟ್ಟು ಸರಿಯಾಗಿ ನಮೂದಿಸಿ.'
            : 'Wrong email or password. Please check and try again.';
      }

      if (code == 'user_already_exists' ||
          msg.contains('already registered') ||
          msg.contains('already exists')) {
        return isKn
            ? 'ಈ ಇಮೇಲ್ ಈಗಾಗಲೇ ನೋಂದಾಯಿಸಲಾಗಿದೆ. ದಯವಿಟ್ಟು ಲಾಗಿನ್ ಮಾಡಿ.'
            : 'This email is already registered. Please tap Sign In instead.';
      }

      if (code == 'weak_password' || msg.contains('password')) {
        return isKn
            ? 'ಪಾಸ್‌ವರ್ಡ್ ಕನಿಷ್ಠ 6 ಅಕ್ಷರಗಳಿರಬೇಕು.'
            : 'Password must be at least 6 characters long.';
      }

      if (code == 'validation_failed' || msg.contains('invalid email')) {
        return isKn
            ? 'ದಯವಿಟ್ಟು ಸರಿಯಾದ ಇಮೇಲ್ ವಿಳಾಸವನ್ನು ನಮೂದಿಸಿ.'
            : 'Please enter a valid email address.';
      }

      return isKn
          ? 'ಲಾಗಿನ್ ವಿಫಲವಾಗಿದೆ: ${error.message}'
          : error.message;
    }

    final raw = error.toString().toLowerCase();
    if (raw.contains('socketexception') ||
        raw.contains('failed host lookup') ||
        raw.contains('clientexception')) {
      return isKn
          ? 'ಸರ್ವರ್‌ಗೆ ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಇಂಟರ್ನೆಟ್ ಪರಿಶೀಲಿಸಿ.'
          : 'Unable to reach server. Please check your internet connection.';
    }

    return isKn
        ? 'ಏನೋ ತಪ್ಪಾಗಿದೆ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.'
        : 'Something went wrong. Please try again.';
  }
}

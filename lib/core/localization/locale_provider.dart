import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Manages the active UI locale (`en` or `kn`).
/// Persisted to Drift `app_preferences` & Supabase `profiles.language_code` in Phases 3–4.
class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() => const Locale('en');

  void setLocale(Locale locale) {
    if (locale.languageCode == 'en' || locale.languageCode == 'kn') {
      state = locale;
    }
  }

  void setLanguageCode(String code) => setLocale(Locale(code));
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);

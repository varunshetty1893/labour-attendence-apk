import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/config/env_config.dart';
import '../../../core/localization/locale_provider.dart';
import '../data/auth_error_mapper.dart';
import '../data/supabase_auth_repository.dart';
import '../domain/auth_contractor.dart';
import '../domain/auth_repository.dart';

enum AppAuthStatus { initializing, unauthenticated, authenticated }

/// Provides the real SupabaseAuthRepository when Supabase is configured via `.env.json`.
/// Can be overridden in unit/widget tests with a fake [AuthRepository].
final authRepositoryProvider = Provider<AuthRepository?>((ref) {
  if (!EnvConfig.isSupabaseConfigured) return null;
  return SupabaseAuthRepository(Supabase.instance.client);
});

final currentContractorProvider = Provider<AuthContractor?>((ref) {
  return ref.watch(authRepositoryProvider)?.currentUser;
});

/// Reactive authentication state used by GoRouter redirect guard and auth screens.
class AuthStateNotifier extends Notifier<AppAuthStatus> {
  @override
  AppAuthStatus build() {
    final repo = ref.watch(authRepositoryProvider);
    if (repo == null) return AppAuthStatus.unauthenticated;

    final sub = repo.authStateChanges().listen((user) {
      state = user != null
          ? AppAuthStatus.authenticated
          : AppAuthStatus.unauthenticated;
    });
    ref.onDispose(sub.cancel);

    return repo.currentUser != null
        ? AppAuthStatus.authenticated
        : AppAuthStatus.unauthenticated;
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      state = AppAuthStatus.authenticated;
      return null;
    }
    try {
      await repo.signIn(email: email, password: password);
      state = AppAuthStatus.authenticated;
      return null;
    } catch (e) {
      final lang = ref.read(localeProvider).languageCode;
      return AuthErrorMapper.toFriendlyMessage(e, languageCode: lang);
    }
  }

  Future<String?> signUp({
    required String email,
    required String password,
    required String ownerName,
    required String businessName,
    String languageCode = 'en',
  }) async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) {
      state = AppAuthStatus.authenticated;
      return null;
    }
    try {
      await repo.signUp(
        email: email,
        password: password,
        ownerName: ownerName,
        businessName: businessName,
        languageCode: languageCode,
      );
      state = AppAuthStatus.authenticated;
      return null;
    } catch (e) {
      return AuthErrorMapper.toFriendlyMessage(e, languageCode: languageCode);
    }
  }

  Future<String?> sendPasswordReset(String email) async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null) return 'Supabase is not configured yet (.env.json).';
    try {
      await repo.sendPasswordResetEmail(email);
      return null;
    } catch (e) {
      final lang = ref.read(localeProvider).languageCode;
      return AuthErrorMapper.toFriendlyMessage(e, languageCode: lang);
    }
  }

  Future<void> signOut() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo != null) {
      await repo.signOut();
    }
    state = AppAuthStatus.unauthenticated;
  }
}

final authStateProvider = NotifierProvider<AuthStateNotifier, AppAuthStatus>(
  AuthStateNotifier.new,
);

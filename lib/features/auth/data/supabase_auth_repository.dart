import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/auth_contractor.dart';
import '../domain/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  AuthContractor? _mapUser(User? user) {
    if (user == null) return null;
    final meta = user.userMetadata ?? const <String, dynamic>{};
    return AuthContractor(
      id: user.id,
      email: user.email ?? '',
      ownerName: (meta['owner_name'] as String?) ?? '',
      businessName: (meta['business_name'] as String?) ?? 'PaintTrack',
    );
  }

  @override
  AuthContractor? get currentUser => _mapUser(_client.auth.currentUser);

  @override
  Stream<AuthContractor?> authStateChanges() =>
      _client.auth.onAuthStateChange.map((e) => _mapUser(e.session?.user));

  @override
  Future<AuthContractor> signIn({
    required String email,
    required String password,
  }) async {
    final res = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    final user = _mapUser(res.user);
    if (user == null) {
      throw const AuthException('Unable to sign in. Please try again.');
    }
    return user;
  }

  @override
  Future<AuthContractor> signUp({
    required String email,
    required String password,
    required String ownerName,
    required String businessName,
    String languageCode = 'en',
  }) async {
    final res = await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {
        'owner_name': ownerName.trim(),
        'business_name': businessName.trim(),
        'language_code': languageCode,
      },
    );
    final user = _mapUser(res.user);
    if (user == null) {
      throw const AuthException('Account creation failed. Please try again.');
    }
    if (res.session == null) {
      throw const AuthException(
        'Account created! Please check your email inbox to confirm before signing in.',
        statusCode: '400',
        code: 'email_not_confirmed',
      );
    }
    return user;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) =>
      _client.auth.resetPasswordForEmail(email.trim());

  @override
  Future<void> changePassword(String newPassword) =>
      _client.auth.updateUser(UserAttributes(password: newPassword));

  @override
  Future<void> signOut() => _client.auth.signOut();
}

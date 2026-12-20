import 'auth_contractor.dart';

abstract class AuthRepository {
  AuthContractor? get currentUser;

  Stream<AuthContractor?> authStateChanges();

  Future<AuthContractor> signIn({
    required String email,
    required String password,
  });

  Future<AuthContractor> signUp({
    required String email,
    required String password,
    required String ownerName,
    required String businessName,
    String languageCode = 'en',
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> changePassword(String newPassword);

  Future<void> signOut();
}

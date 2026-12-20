import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paint_track/features/auth/domain/auth_contractor.dart';
import 'package:paint_track/features/auth/domain/auth_repository.dart';
import 'package:paint_track/features/auth/presentation/auth_state_provider.dart';

class _FakeAuthRepository implements AuthRepository {
  final _controller = StreamController<AuthContractor?>.broadcast();
  AuthContractor? _user;

  @override
  AuthContractor? get currentUser => _user;

  @override
  Stream<AuthContractor?> authStateChanges() => _controller.stream;

  @override
  Future<AuthContractor> signIn({
    required String email,
    required String password,
  }) async {
    if (password == 'wrongpass') {
      throw Exception('Invalid credentials');
    }
    _user = AuthContractor(id: 'u1', email: email, ownerName: 'Ramesh Owner');
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<AuthContractor> signUp({
    required String email,
    required String password,
    required String ownerName,
    required String businessName,
    String languageCode = 'en',
  }) async {
    _user = AuthContractor(
      id: 'u2',
      email: email,
      ownerName: ownerName,
      businessName: businessName,
    );
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> changePassword(String newPassword) async {}

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(null);
  }
}

void main() {
  test('AuthStateNotifier handles signIn, error, and signOut cleanly', () async {
    final fakeRepo = _FakeAuthRepository();
    final container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(authStateProvider), AppAuthStatus.unauthenticated);

    final err = await container.read(authStateProvider.notifier).signIn(
          email: 'owner@painttrack.in',
          password: 'wrongpass',
        );
    expect(err, isNotNull);
    expect(container.read(authStateProvider), AppAuthStatus.unauthenticated);

    final ok = await container.read(authStateProvider.notifier).signIn(
          email: 'owner@painttrack.in',
          password: 'correctpassword',
        );
    expect(ok, isNull);
    expect(container.read(authStateProvider), AppAuthStatus.authenticated);

    await container.read(authStateProvider.notifier).signOut();
    expect(container.read(authStateProvider), AppAuthStatus.unauthenticated);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager_client/library_manager_client.dart';
import 'package:library_manager_flutter/core/errors/app_failure.dart';
import 'package:library_manager_flutter/core/theme/app_theme.dart';
import 'package:library_manager_flutter/features/auth/data/auth_repository.dart';
import 'package:library_manager_flutter/features/auth/domain/auth_state.dart';
import 'package:library_manager_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:library_manager_flutter/features/auth/presentation/screens/login_screen.dart';

class _FakeAuthRepository implements AuthRepository {
  bool shouldFailLogin = false;
  String? lastLoginEmail;

  @override
  Future<({Library branch, ManagerProfile manager})?> restoreSession() async =>
      null;

  @override
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    lastLoginEmail = email;
    if (shouldFailLogin) {
      throw const AppFailure('Invalid email or password.', statusCode: 401);
    }
    final now = DateTime.now().toUtc();
    final branchId = UuidValue.fromString(
      '11111111-1111-1111-1111-111111111111',
    );
    final userId = UuidValue.fromString('22222222-2222-2222-2222-222222222222');
    return AuthResponse(
      accessToken: 'fake-access',
      refreshToken: 'fake-refresh',
      tokenType: 'Bearer',
      expiresInSeconds: 600,
      manager: ManagerProfile(
        libraryId: branchId,
        userId: userId,
        fullName: 'Test Manager',
        email: email,
        phone: '9876543210',
        role: ManagerRole.libraryManager,
        createdAt: now,
        updatedAt: now,
      ),
      branch: Library(
        id: branchId,
        name: 'Central Library',
        slug: 'central-library',
        email: email,
        phone: '9876543210',
        address: '1 Main Rd',
        city: 'Bengaluru',
        state: 'Karnataka',
        pincode: '560001',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) =>
      throw UnimplementedError();

  @override
  Future<void> logout() async {}

  @override
  Future<ApiResponse> forgotPassword(String email) =>
      throw UnimplementedError();

  @override
  Future<ApiResponse> resetPassword({
    required String passwordResetRequestId,
    required String verificationCode,
    required String newPassword,
  }) => throw UnimplementedError();
}

void main() {
  testWidgets('LoginScreen validates input and updates AuthState on login', (
    tester,
  ) async {
    final fakeRepo = _FakeAuthRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(fakeRepo),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const LoginScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Tap Sign In with empty fields -> validation errors shown.
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pump();
    expect(find.text('Email address is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);

    // Fill valid email & password and trigger login failure first.
    fakeRepo.shouldFailLogin = true;
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'admin@library.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'WrongPass123',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid email or password.'), findsOneWidget);

    // Now succeed login and confirm AuthState transitions to authenticated.
    fakeRepo.shouldFailLogin = false;
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(LoginScreen)),
    );
    final authState = container.read(authNotifierProvider);
    expect(authState.status, equals(AuthStatus.authenticated));
    expect(authState.manager?.fullName, equals('Test Manager'));
    expect(fakeRepo.lastLoginEmail, equals('admin@library.com'));
  });
}

// ignore_for_file: depend_on_referenced_packages

import 'package:library_manager_server/src/generated/protocol.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

// ---------------------------------------------------------------------------
// Test passwords matching config/passwords.yaml [test] section.
// ---------------------------------------------------------------------------
const _testEmailPepper = 'fRQZQ9JpqCOZH_Wby7Bq06OoYBq7cNOb';
const _testJwtKey = 'qbRWcmkUeeWokbZ27tiaNmr10IBSjiL1';
const _testJwtRefreshPepper = 'xYF5CZhkK0bS_-lgN3LRO28WuC1IzG2R';

/// Initialises [AuthServices] once per process using the **direct** config
/// classes (not the `FromPasswords` variants which require [Serverpod.instance]).
void _ensureAuthServices() {
  try {
    // If already set, the getter returns without throwing.
    AuthServices.instance;
  } catch (_) {
    AuthServices.set(
      tokenManagerBuilders: [
        JwtConfig(
          algorithm: JwtAlgorithm.hmacSha512(
            SecretKey(_testJwtKey),
          ),
          refreshTokenHashPepper: _testJwtRefreshPepper,
          accessTokenLifetime: const Duration(minutes: 15),
          refreshTokenLifetime: const Duration(days: 1),
        ),
      ],
      identityProviderBuilders: [
        EmailIdpConfig(
          secretHashPepper: _testEmailPepper,
          // No real email sending during tests — just log.
          sendRegistrationVerificationCode:
              (
                session, {
                required email,
                required accountRequestId,
                required verificationCode,
                required transaction,
              }) {
                session.log(
                  '[TEST] Registration code for $email: $verificationCode',
                );
              },
          sendPasswordResetVerificationCode:
              (
                session, {
                required email,
                required passwordResetRequestId,
                required verificationCode,
                required transaction,
              }) {
                session.log('[TEST] Reset code for $email: $verificationCode');
              },
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Auth Endpoint Integration Tests
//
// NOTE: We use `RollbackDatabase.disabled` because the Serverpod Email IDP
// internally opens its own nested transactions/savepoints (e.g. for rate-limit
// tracking). The serverpod_test harness does NOT support concurrent nested
// transactions when rollback mode is enabled.
// Isolation is achieved by using unique, timestamp-suffixed emails/slugs per
// test so tests don't collide with each other.
// ---------------------------------------------------------------------------
void main() {
  // Initialise AuthServices before any withServerpod group starts.
  setUpAll(_ensureAuthServices);

  withServerpod(
    'Given AuthEndpoint',
    (sessionBuilder, endpoints) {
      // ------------------------------------------------------------------ //
      // Test 1 – Happy-path registration
      // ------------------------------------------------------------------ //
      test(
        'when registering a new manager then succeeds and returns auth tokens',
        () async {
          final uniqueSuffix = DateTime.now().millisecondsSinceEpoch;

          final response = await endpoints.auth.register(
            sessionBuilder,
            RegisterRequest(
              fullName: 'Admin Manager',
              email: 'manager_$uniqueSuffix@library.com',
              password: 'Password123!',
              phone: '9876543210',
              libraryName: 'Central City Library $uniqueSuffix',
              librarySlug: 'central-city-$uniqueSuffix',
              address: '42 Library Street',
              city: 'Bengaluru',
              state: 'Karnataka',
              pincode: '560001',
            ),
          );

          expect(response.accessToken, isNotEmpty);
          expect(response.refreshToken, isNotEmpty);
          expect(response.tokenType, equals('Bearer'));
          expect(response.expiresInSeconds, greaterThan(0));
          expect(response.manager.fullName, equals('Admin Manager'));
          expect(response.manager.role, equals(ManagerRole.libraryManager));
          expect(
            response.branch.name,
            equals('Central City Library $uniqueSuffix'),
          );
          expect(
            response.branch.slug,
            equals('central-city-$uniqueSuffix'),
          );
        },
      );

      // ------------------------------------------------------------------ //
      // Test 2 – Happy-path login after registration
      // ------------------------------------------------------------------ //
      test(
        'when logging in with registered credentials then returns tokens and profile',
        () async {
          final uniqueSuffix = DateTime.now().millisecondsSinceEpoch;
          final email = 'login_test_$uniqueSuffix@library.com';
          const password = 'Password123!';

          // Register first.
          await endpoints.auth.register(
            sessionBuilder,
            RegisterRequest(
              fullName: 'Test Login Manager',
              email: email,
              password: password,
              phone: '9123456780',
              libraryName: 'Metro Library $uniqueSuffix',
              librarySlug: 'metro-lib-$uniqueSuffix',
              address: '100 Metro Ave',
              city: 'Delhi',
              state: 'Delhi',
              pincode: '110001',
            ),
          );

          // Now login.
          final loginResponse = await endpoints.auth.login(
            sessionBuilder,
            LoginRequest(email: email, password: password),
          );

          expect(loginResponse.accessToken, isNotEmpty);
          expect(loginResponse.manager.email, equals(email));
          expect(
            loginResponse.branch.slug,
            equals('metro-lib-$uniqueSuffix'),
          );
        },
      );

      // ------------------------------------------------------------------ //
      // Test 3 – Duplicate email is rejected
      // ------------------------------------------------------------------ //
      test(
        'when registering with a duplicate email then throws an exception',
        () async {
          final uniqueSuffix = DateTime.now().millisecondsSinceEpoch;
          final sharedEmail = 'duplicate_$uniqueSuffix@library.com';

          // First registration — should succeed.
          await endpoints.auth.register(
            sessionBuilder,
            RegisterRequest(
              fullName: 'First Manager',
              email: sharedEmail,
              password: 'Password123!',
              phone: '9000000001',
              libraryName: 'Library One $uniqueSuffix',
              librarySlug: 'library-one-$uniqueSuffix',
              address: '1 First St',
              city: 'Mumbai',
              state: 'Maharashtra',
              pincode: '400001',
            ),
          );

          // Second registration with the same email — must throw.
          await expectLater(
            () async => endpoints.auth.register(
              sessionBuilder,
              RegisterRequest(
                fullName: 'Second Manager',
                email: sharedEmail,
                password: 'Password123!',
                phone: '9000000002',
                libraryName: 'Library Two ${uniqueSuffix}B',
                librarySlug: 'library-two-$uniqueSuffix',
                address: '2 Second St',
                city: 'Mumbai',
                state: 'Maharashtra',
                pincode: '400001',
              ),
            ),
            throwsException,
          );
        },
      );

      // ------------------------------------------------------------------ //
      // Test 4 – Wrong password is rejected
      // ------------------------------------------------------------------ //
      test(
        'when logging in with wrong password then throws an exception',
        () async {
          final uniqueSuffix = DateTime.now().millisecondsSinceEpoch;
          final email = 'wrongpw_$uniqueSuffix@library.com';

          // Register first.
          await endpoints.auth.register(
            sessionBuilder,
            RegisterRequest(
              fullName: 'Wrong PW Manager',
              email: email,
              password: 'CorrectPass123!',
              phone: '9000000099',
              libraryName: 'Wrong PW Library $uniqueSuffix',
              librarySlug: 'wrong-pw-$uniqueSuffix',
              address: '99 Wrong St',
              city: 'Chennai',
              state: 'Tamil Nadu',
              pincode: '600001',
            ),
          );

          // Login with wrong password — must throw.
          await expectLater(
            () async => endpoints.auth.login(
              sessionBuilder,
              LoginRequest(email: email, password: 'WrongPass999!'),
            ),
            throwsException,
          );
        },
      );
    },
    // IMPORTANT: Must disable rollback because Serverpod Email IDP opens its
    // own nested transactions for rate-limiting, which the test harness does
    // not support when rollback mode is enabled.
    rollbackDatabase: RollbackDatabase.disabled,
  );
}

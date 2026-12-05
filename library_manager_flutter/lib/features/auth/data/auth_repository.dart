import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/network/serverpod_client.dart';
import '../../../core/storage/secure_storage_service.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    client: ref.watch(serverpodClientProvider),
    storageService: ref.watch(secureStorageServiceProvider),
  );
});

/// Handles all authentication RPCs against Serverpod and coordinates secure
/// token & manager context persistence.
class AuthRepository {
  final Client _client;
  final SecureStorageService _storageService;

  const AuthRepository({
    required Client client,
    required SecureStorageService storageService,
  })  : _client = client,
        _storageService = storageService;

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.login(
        LoginRequest(
          email: email.trim().toLowerCase(),
          password: password,
        ),
      );
      await _persistAuthenticatedSession(response);
      return response;
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _client.auth.register(request);
      await _persistAuthenticatedSession(response);
      return response;
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  /// Attempts to restore an existing JWT session and verify it with `/auth/me`.
  /// Falls back to cached manager context only on transient offline errors,
  /// clearing tokens if the session is rejected by the server.
  Future<({ManagerProfile manager, Library branch})?> restoreSession() async {
    await _client.authSessionManager.restore();
    if (!_client.authSessionManager.isAuthenticated) {
      await _storageService.clearSessionContext();
      return null;
    }

    try {
      // Triggers automatic JWT refresh if access token is near expiry.
      final refreshResult = await _client.authSessionManager.refreshAuthKey();
      if (refreshResult == RefreshAuthKeyResult.failedUnauthorized) {
        await _clearLocalSession();
        return null;
      }

      final profileResponse = await _client.auth.me();
      await _storageService.saveSessionContext(
        manager: profileResponse.manager,
        branch: profileResponse.branch,
      );
      return (
        manager: profileResponse.manager,
        branch: profileResponse.branch,
      );
    } on ServerpodClientException catch (e) {
      if (e.statusCode == 401 || e.statusCode == 403 || e.statusCode == 500) {
        await _clearLocalSession();
        return null;
      }
      final cached = await _storageService.readSessionContext();
      if (cached.manager != null && cached.branch != null) {
        return (manager: cached.manager!, branch: cached.branch!);
      }
      return null;
    } catch (_) {
      final cached = await _storageService.readSessionContext();
      if (cached.manager != null && cached.branch != null) {
        return (manager: cached.manager!, branch: cached.branch!);
      }
      return null;
    }
  }

  Future<void> logout() async {
    try {
      if (_client.authSessionManager.isAuthenticated) {
        await _client.auth.logout();
      }
    } catch (_) {
      // Always complete local logout even if server call fails/token already expired.
    } finally {
      await _clearLocalSession();
    }
  }

  Future<ApiResponse> forgotPassword(String email) async {
    try {
      return await _client.auth.forgotPassword(
        ForgotPasswordRequest(email: email.trim().toLowerCase()),
      );
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<ApiResponse> resetPassword({
    required String passwordResetRequestId,
    required String verificationCode,
    required String newPassword,
  }) async {
    try {
      return await _client.auth.resetPassword(
        ResetPasswordRequest(
          passwordResetRequestId: passwordResetRequestId.trim(),
          verificationCode: verificationCode.trim(),
          newPassword: newPassword,
        ),
      );
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<void> _persistAuthenticatedSession(AuthResponse response) async {
    final expiresAt = DateTime.now().toUtc().add(
          Duration(seconds: response.expiresInSeconds),
        );

    await _client.authSessionManager.updateSignedInUser(
      AuthSuccess(
        authStrategy: AuthStrategy.jwt.name,
        token: response.accessToken,
        refreshToken: response.refreshToken.isEmpty
            ? null
            : response.refreshToken,
        tokenExpiresAt: expiresAt,
        authUserId: response.manager.userId,
        scopeNames: const {'manager'},
      ),
    );

    await _storageService.saveSessionContext(
      manager: response.manager,
      branch: response.branch,
    );
  }

  Future<void> _clearLocalSession() async {
    await _client.authSessionManager.updateSignedInUser(null);
    await _storageService.clearSessionContext();
  }
}

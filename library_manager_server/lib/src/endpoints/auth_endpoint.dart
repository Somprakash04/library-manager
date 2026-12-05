import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';

/// Endpoint exposing authentication, token management, and profile operations.
/// Follows strict Clean Architecture: Zero business logic resides in this controller.
class AuthEndpoint extends Endpoint {
  final AuthService _authService = AuthService();

  /// POST /api/auth/register
  /// Registers a new library manager and provisions the initial library branch.
  Future<AuthResponse> register(
    Session session,
    RegisterRequest request,
  ) async {
    return await _authService.registerManager(session, request);
  }

  /// POST /api/auth/login
  /// Authenticates manager credentials and returns JWT access & refresh tokens.
  Future<AuthResponse> login(
    Session session,
    LoginRequest request,
  ) async {
    return await _authService.login(session, request);
  }

  /// POST /api/auth/refresh
  /// Renews an expired access token using a valid refresh token.
  Future<AuthResponse> refresh(
    Session session,
    RefreshTokenRequest request,
  ) async {
    return await _authService.refreshToken(session, request);
  }

  /// POST /api/auth/logout
  /// Revokes active session tokens for the current user.
  Future<ApiResponse> logout(Session session) async {
    return await _authService.logout(session);
  }

  /// POST /api/auth/forgot-password
  /// Initiates password recovery process.
  Future<ApiResponse> forgotPassword(
    Session session,
    ForgotPasswordRequest request,
  ) async {
    return await _authService.forgotPassword(session, request);
  }

  /// POST /api/auth/reset-password
  /// Resets password using verification code.
  Future<ApiResponse> resetPassword(
    Session session,
    ResetPasswordRequest request,
  ) async {
    return await _authService.resetPassword(session, request);
  }

  /// GET /api/auth/me
  /// Returns the current authenticated manager profile and branch details.
  Future<AuthResponse> me(Session session) async {
    return await _authService.getCurrentManagerProfile(session);
  }
}

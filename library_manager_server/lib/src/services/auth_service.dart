import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../exceptions/app_exceptions.dart';
import '../generated/protocol.dart';
import '../repositories/manager_repository.dart';
import '../validators/auth_validator.dart';

/// Business service responsible for authentication, token lifecycle, and manager onboarding.
class AuthService {
  final ManagerRepository _managerRepository;

  AuthService({ManagerRepository? managerRepository})
    : _managerRepository = managerRepository ?? ManagerRepository();

  /// Registers a new Library and its initial ManagerProfile atomically.
  Future<AuthResponse> registerManager(
    Session session,
    RegisterRequest request,
  ) async {
    // 1. Validate payload
    AuthValidator.validateRegister(request);

    final normalizedEmail = request.email.trim().toLowerCase();
    final normalizedSlug = request.librarySlug.trim().toLowerCase();

    // 2. Business rule: Prevent duplicate email
    final existingManager = await _managerRepository.findManagerByEmail(
      session,
      normalizedEmail,
    );
    if (existingManager != null) {
      throw ConflictException(
        'A manager with email "$normalizedEmail" is already registered.',
      );
    }

    // 3. Business rule: Prevent duplicate library slug
    final existingLibrary = await _managerRepository.findLibraryBySlug(
      session,
      normalizedSlug,
    );
    if (existingLibrary != null) {
      throw ConflictException(
        'A library with slug "$normalizedSlug" already exists. Please choose another unique identifier.',
      );
    }

    // 4. Atomic transaction creating Auth User, Credentials, Library & ManagerProfile
    final result = await session.db.transaction((transaction) async {
      // Create core authentication user with 'manager' scope
      final authUser = await AuthUsers().create(
        session,
        scopes: {Scope('manager')},
        transaction: transaction,
      );

      // Create email identity provider credentials
      await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
        session,
        authUserId: authUser.id,
        email: normalizedEmail,
        password: request.password,
        transaction: transaction,
      );

      final now = DateTime.now().toUtc();

      // Construct Library domain entity
      final library = Library(
        name: request.libraryName.trim(),
        slug: normalizedSlug,
        email: normalizedEmail,
        phone: request.phone.trim(),
        address: request.address.trim(),
        city: request.city.trim(),
        state: request.state.trim(),
        pincode: request.pincode.trim(),
        isActive: true,
        createdAt: now,
        updatedAt: now,
      );

      // Construct ManagerProfile entity
      final manager = ManagerProfile(
        libraryId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
        userId: authUser.id,
        fullName: request.fullName.trim(),
        email: normalizedEmail,
        phone: request.phone.trim(),
        role: ManagerRole.libraryManager,
        isActive: true,
        lastLoginAt: now,
        createdAt: now,
        updatedAt: now,
      );

      final created = await _managerRepository.createManagerAndLibrary(
        session,
        library: library,
        profile: manager,
        transaction: transaction,
      );

      // Issue JWT access + refresh tokens
      final authSuccess = await AuthServices.instance.tokenManager.issueToken(
        session,
        authUserId: authUser.id,
        method: 'email',
        scopes: {Scope('manager')},
        transaction: transaction,
      );

      // Record in immutable audit log
      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: created.library.id,
          actorId: created.manager.id,
          action: 'MANAGER_REGISTERED',
          entityName: 'manager_profiles',
          entityId: created.manager.id,
          newValuesJson:
              '{"email":"$normalizedEmail","library":"${request.libraryName}"}',
          ipAddress: '127.0.0.1',
          createdAt: now,
        ),
        transaction: transaction,
      );

      return (
        library: created.library,
        manager: created.manager,
        tokens: authSuccess,
      );
    });

    final now = DateTime.now().toUtc();
    final expiresIn = result.tokens.tokenExpiresAt != null
        ? result.tokens.tokenExpiresAt!.difference(now).inSeconds
        : 86400;

    return AuthResponse(
      accessToken: result.tokens.token,
      refreshToken: result.tokens.refreshToken ?? '',
      tokenType: 'Bearer',
      expiresInSeconds: expiresIn > 0 ? expiresIn : 86400,
      manager: result.manager,
      branch: result.library,
    );
  }

  /// Authenticates manager credentials, verifies status, and returns JWT tokens.
  Future<AuthResponse> login(
    Session session,
    LoginRequest request,
  ) async {
    // 1. Validate payload
    AuthValidator.validateLogin(request);

    final normalizedEmail = request.email.trim().toLowerCase();

    // 2. Authenticate through Serverpod Email Identity Provider
    final AuthSuccess authSuccess;
    try {
      authSuccess = await AuthServices.instance.emailIdp.login(
        session,
        email: normalizedEmail,
        password: request.password,
      );
    } catch (e) {
      session.log(
        'Login failed for email $normalizedEmail: $e',
        level: LogLevel.warning,
      );
      throw UnauthorizedException('Invalid email or password.');
    }

    // 3. Retrieve associated ManagerProfile
    final manager = await _managerRepository.findManagerByUserId(
      session,
      authSuccess.authUserId,
    );

    if (manager == null) {
      throw ForbiddenException(
        'No manager profile is linked with this account.',
      );
    }

    if (!manager.isActive) {
      throw ForbiddenException(
        'This manager account has been suspended or deactivated.',
      );
    }

    // 4. Retrieve Library Branch
    final library = await _managerRepository.findLibraryById(
      session,
      manager.libraryId,
    );

    if (library == null || !library.isActive) {
      throw ForbiddenException(
        'The library branch associated with this manager is inactive.',
      );
    }

    final now = DateTime.now().toUtc();

    // 5. Update last login timestamp & log audit event
    await _managerRepository.updateLastLogin(session, manager.id, now);
    await _managerRepository.logAudit(
      session,
      AuditLog(
        libraryId: library.id,
        actorId: manager.id,
        action: 'MANAGER_LOGIN',
        entityName: 'manager_profiles',
        entityId: manager.id,
        createdAt: now,
      ),
    );

    final expiresIn = authSuccess.tokenExpiresAt != null
        ? authSuccess.tokenExpiresAt!.difference(now).inSeconds
        : 86400;

    return AuthResponse(
      accessToken: authSuccess.token,
      refreshToken: authSuccess.refreshToken ?? '',
      tokenType: 'Bearer',
      expiresInSeconds: expiresIn > 0 ? expiresIn : 86400,
      manager: manager,
      branch: library,
    );
  }

  /// Refreshes an expired access token using a valid refresh token.
  Future<AuthResponse> refreshToken(
    Session session,
    RefreshTokenRequest request,
  ) async {
    final token = request.refreshToken.trim();
    if (token.isEmpty) {
      throw ValidationException('Refresh token is required.');
    }

    try {
      final jwtTokenManager = AuthServices.getTokenManager<JwtTokenManager>();
      final renewed = await jwtTokenManager.jwt.refreshAccessToken(
        session,
        refreshToken: token,
      );

      final manager = await _managerRepository.findManagerByUserId(
        session,
        renewed.authUserId,
      );
      if (manager == null || !manager.isActive) {
        throw UnauthorizedException('User account is invalid or deactivated.');
      }

      final library = await _managerRepository.findLibraryById(
        session,
        manager.libraryId,
      );
      if (library == null) {
        throw NotFoundException('Library branch not found.');
      }

      final now = DateTime.now().toUtc();
      final expiresIn = renewed.tokenExpiresAt != null
          ? renewed.tokenExpiresAt!.difference(now).inSeconds
          : 86400;

      return AuthResponse(
        accessToken: renewed.token,
        refreshToken: renewed.refreshToken ?? token,
        tokenType: 'Bearer',
        expiresInSeconds: expiresIn > 0 ? expiresIn : 86400,
        manager: manager,
        branch: library,
      );
    } catch (e) {
      session.log('Token refresh error: $e', level: LogLevel.warning);
      throw UnauthorizedException('Invalid or expired refresh token.');
    }
  }

  /// Initiates a forgot-password reset email challenge.
  Future<ApiResponse> forgotPassword(
    Session session,
    ForgotPasswordRequest request,
  ) async {
    final normalizedEmail = request.email.trim().toLowerCase();
    if (normalizedEmail.isEmpty) {
      throw ValidationException('Email is required.');
    }

    try {
      await AuthServices.instance.emailIdp.startPasswordReset(
        session,
        email: normalizedEmail,
      );
    } catch (e) {
      // Security best practice: Do not leak whether the email exists
      session.log('Forgot password requested for $normalizedEmail: $e');
    }

    return ApiResponse(
      success: true,
      message:
          'If an account exists with this email, a password reset code has been sent.',
    );
  }

  /// Completes password reset using verification code.
  Future<ApiResponse> resetPassword(
    Session session,
    ResetPasswordRequest request,
  ) async {
    AuthValidator.validateResetPassword(request);

    try {
      final finishToken = await AuthServices.instance.emailIdp
          .verifyPasswordResetCode(
            session,
            passwordResetRequestId: UuidValue.fromString(
              request.passwordResetRequestId,
            ),
            verificationCode: request.verificationCode.trim(),
          );

      await AuthServices.instance.emailIdp.finishPasswordReset(
        session,
        finishPasswordResetToken: finishToken,
        newPassword: request.newPassword,
      );

      return ApiResponse(
        success: true,
        message: 'Password has been successfully reset. You can now log in.',
      );
    } catch (e) {
      session.log(
        'Password reset completion failed: $e',
        level: LogLevel.warning,
      );
      throw ValidationException(
        'Invalid or expired password reset verification code.',
      );
    }
  }

  /// Logs out the user and revokes session tokens.
  Future<ApiResponse> logout(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo != null) {
      final userId = UuidValue.fromString(authInfo.userIdentifier);
      await AuthServices.instance.tokenManager.revokeAllTokens(
        session,
        authUserId: userId,
      );
    }
    return ApiResponse(
      success: true,
      message: 'Logged out successfully.',
    );
  }

  /// Returns current authenticated manager profile and branch details.
  Future<AuthResponse> getCurrentManagerProfile(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw UnauthorizedException('Not authenticated.');
    }

    final userId = UuidValue.fromString(authInfo.userIdentifier);
    final manager = await _managerRepository.findManagerByUserId(
      session,
      userId,
    );
    if (manager == null) {
      throw NotFoundException('Manager profile not found.');
    }

    final library = await _managerRepository.findLibraryById(
      session,
      manager.libraryId,
    );
    if (library == null) {
      throw NotFoundException('Library branch not found.');
    }

    return AuthResponse(
      accessToken: '',
      refreshToken: '',
      tokenType: 'Bearer',
      expiresInSeconds: 0,
      manager: manager,
      branch: library,
    );
  }
}

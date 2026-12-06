import 'package:serverpod/serverpod.dart';
import '../exceptions/app_exceptions.dart';
import '../generated/protocol.dart';
import '../repositories/manager_repository.dart';

/// Security guard and scope checker for protected endpoints.
class AuthGuard {
  static final ManagerRepository _managerRepository = ManagerRepository();

  /// Ensures the incoming session is authenticated and belongs to an active manager or staff member.
  /// Returns the authenticated [ManagerProfile].
  static Future<ManagerProfile> requireManager(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw UnauthorizedException(
        'You must be logged in to perform this action.',
      );
    }

    final userId = UuidValue.fromString(authInfo.userIdentifier);
    final manager = await _managerRepository.findManagerByUserId(
      session,
      userId,
    );

    if (manager == null) {
      throw ForbiddenException('No manager profile is linked to this account.');
    }

    if (!manager.isActive) {
      throw ForbiddenException('Your manager account has been deactivated.');
    }

    return manager;
  }

  /// Ensures the manager has Super Admin privileges.
  static Future<ManagerProfile> requireSuperAdmin(Session session) async {
    final manager = await requireManager(session);
    if (manager.role != ManagerRole.superAdmin) {
      throw ForbiddenException('This action requires Super Admin privileges.');
    }
    return manager;
  }
}

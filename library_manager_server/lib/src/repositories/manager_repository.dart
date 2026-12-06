import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Repository handling database operations for Managers, Libraries, and Auth logs.
class ManagerRepository {
  /// Finds a manager profile by email.
  Future<ManagerProfile?> findManagerByEmail(
    Session session,
    String email, {
    Transaction? transaction,
  }) async {
    return await ManagerProfile.db.findFirstRow(
      session,
      where: (t) =>
          t.email.equals(email.trim().toLowerCase()) & t.deletedAt.equals(null),
      transaction: transaction,
    );
  }

  /// Finds a manager profile by auth user ID.
  Future<ManagerProfile?> findManagerByUserId(
    Session session,
    UuidValue userId, {
    Transaction? transaction,
  }) async {
    return await ManagerProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.deletedAt.equals(null),
      transaction: transaction,
    );
  }

  /// Finds a manager profile by its own primary key ID.
  Future<ManagerProfile?> findManagerById(
    Session session,
    UuidValue id, {
    Transaction? transaction,
  }) async {
    return await ManagerProfile.db.findById(
      session,
      id,
      transaction: transaction,
    );
  }

  /// Finds a library branch by ID.
  Future<Library?> findLibraryById(
    Session session,
    UuidValue id, {
    Transaction? transaction,
  }) async {
    return await Library.db.findById(
      session,
      id,
      transaction: transaction,
    );
  }

  /// Finds a library branch by slug.
  Future<Library?> findLibraryBySlug(
    Session session,
    String slug, {
    Transaction? transaction,
  }) async {
    return await Library.db.findFirstRow(
      session,
      where: (t) =>
          t.slug.equals(slug.trim().toLowerCase()) & t.deletedAt.equals(null),
      transaction: transaction,
    );
  }

  /// Atomically inserts Library and ManagerProfile inside a database transaction.
  Future<({Library library, ManagerProfile manager})> createManagerAndLibrary(
    Session session, {
    required Library library,
    required ManagerProfile profile,
    required Transaction transaction,
  }) async {
    final insertedLibrary = await Library.db.insertRow(
      session,
      library,
      transaction: transaction,
    );

    // Link profile to the newly created library branch ID
    final profileWithLibrary = profile.copyWith(
      libraryId: insertedLibrary.id,
    );

    final insertedManager = await ManagerProfile.db.insertRow(
      session,
      profileWithLibrary,
      transaction: transaction,
    );

    return (library: insertedLibrary, manager: insertedManager);
  }

  /// Updates manager's last login timestamp.
  Future<void> updateLastLogin(
    Session session,
    UuidValue managerId,
    DateTime timestamp, {
    Transaction? transaction,
  }) async {
    final manager = await ManagerProfile.db.findById(
      session,
      managerId,
      transaction: transaction,
    );
    if (manager != null) {
      await ManagerProfile.db.updateRow(
        session,
        manager.copyWith(
          lastLoginAt: timestamp,
          updatedAt: timestamp,
        ),
        transaction: transaction,
      );
    }
  }

  /// Records an audit log entry.
  Future<void> logAudit(
    Session session,
    AuditLog log, {
    Transaction? transaction,
  }) async {
    await AuditLog.db.insertRow(
      session,
      log,
      transaction: transaction,
    );
  }
}

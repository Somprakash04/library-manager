import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../constants/app_constants.dart';

/// Provides a single [FlutterSecureStorage] instance for the application.
final secureStorageProvider = Provider<FlutterSecureStorage>(
  (ref) => const FlutterSecureStorage(),
);

/// Provides [SecureStorageService] for persisting non-token manager context
/// alongside Serverpod's secure auth token storage.
final secureStorageServiceProvider = Provider<SecureStorageService>(
  (ref) => SecureStorageService(ref.watch(secureStorageProvider)),
);

/// Handles encrypted persistence of the signed-in manager profile & branch.
class SecureStorageService {
  final FlutterSecureStorage _storage;

  const SecureStorageService(this._storage);

  Future<void> saveSessionContext({
    required ManagerProfile manager,
    required Library branch,
  }) async {
    await Future.wait([
      _storage.write(
        key: AppConstants.managerProfileStorageKey,
        value: jsonEncode(manager.toJson()),
      ),
      _storage.write(
        key: AppConstants.branchStorageKey,
        value: jsonEncode(branch.toJson()),
      ),
    ]);
  }

  Future<({ManagerProfile? manager, Library? branch})>
  readSessionContext() async {
    try {
      final results = await Future.wait([
        _storage.read(key: AppConstants.managerProfileStorageKey),
        _storage.read(key: AppConstants.branchStorageKey),
      ]);

      final managerRaw = results[0];
      final branchRaw = results[1];

      final manager = managerRaw != null
          ? ManagerProfile.fromJson(
              jsonDecode(managerRaw) as Map<String, dynamic>,
            )
          : null;
      final branch = branchRaw != null
          ? Library.fromJson(
              jsonDecode(branchRaw) as Map<String, dynamic>,
            )
          : null;

      return (manager: manager, branch: branch);
    } catch (_) {
      return (manager: null, branch: null);
    }
  }

  Future<void> clearSessionContext() async {
    await Future.wait([
      _storage.delete(key: AppConstants.managerProfileStorageKey),
      _storage.delete(key: AppConstants.branchStorageKey),
    ]);
  }
}

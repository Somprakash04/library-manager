import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Global Riverpod provider holding the initialized Serverpod [Client].
/// Overridden at bootstrap in `main.dart` inside `ProviderScope`.
final serverpodClientProvider = Provider<Client>((ref) {
  throw UnimplementedError(
    'serverpodClientProvider must be overridden before runApp().',
  );
});

/// Initializes and configures the Serverpod [Client] with
/// [FlutterConnectivityMonitor] and [FlutterAuthSessionManager].
///
/// NOTE: Do NOT access `client.auth` for session management here because our
/// custom [EndpointAuth] uses the `auth` endpoint name on [Client]. Always use
/// `client.authSessionManager` for session storage/token operations.
Future<Client> createConfiguredServerpodClient() async {
  final serverUrl = await getServerUrl();

  final client =
      Client(
          serverUrl,
          connectionTimeout: const Duration(seconds: 15),
        )
        ..connectivityMonitor = FlutterConnectivityMonitor()
        ..authSessionManager = FlutterAuthSessionManager();

  await client.authSessionManager.restore();
  return client;
}

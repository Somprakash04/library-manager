import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/network/serverpod_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final client = await createConfiguredServerpodClient();

  runApp(
    ProviderScope(
      overrides: [
        serverpodClientProvider.overrideWithValue(client),
      ],
      child: const SmartLibraryApp(),
    ),
  );
}

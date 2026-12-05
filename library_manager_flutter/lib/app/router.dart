import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/domain/auth_state.dart';
import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';
import '../features/dashboard/presentation/screens/manager_shell_screen.dart';

/// Application routes protected by Riverpod-driven authentication guards.
class AppRoutes {
  const AppRoutes._();

  static const String sessionCheck = '/session-check';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final authListenable = ref.watch(authRouterListenableProvider);

  final router = GoRouter(
    initialLocation: AppRoutes.login,
    refreshListenable: authListenable,
    redirect: (context, state) {
      final status = ref.read(authNotifierProvider).status;
      final location = state.matchedLocation;

      if (status == AuthStatus.checking) {
        return location == AppRoutes.sessionCheck
            ? null
            : AppRoutes.sessionCheck;
      }

      if (status == AuthStatus.unauthenticated) {
        const publicRoutes = {AppRoutes.login, AppRoutes.register};
        return publicRoutes.contains(location) ? null : AppRoutes.login;
      }

      // Authenticated: redirect auth/loading pages straight into the app shell.
      if (location == AppRoutes.login ||
          location == AppRoutes.register ||
          location == AppRoutes.sessionCheck) {
        return AppRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.sessionCheck,
        builder: (context, state) => const _SessionBootstrapScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const ManagerShellScreen(),
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});

class _SessionBootstrapScreen extends StatelessWidget {
  const _SessionBootstrapScreen();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_library_rounded,
              size: 48,
              color: colors.primary,
            ),
            const SizedBox(height: 16),
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(
              'Verifying session...',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

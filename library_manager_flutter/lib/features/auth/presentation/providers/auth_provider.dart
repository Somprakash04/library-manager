import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../core/errors/app_failure.dart';
import '../../data/auth_repository.dart';
import '../../domain/auth_state.dart';

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

/// Bridges Riverpod [authNotifierProvider] state changes to a [Listenable]
/// for GoRouter's `refreshListenable`.
final authRouterListenableProvider = Provider<ValueNotifier<AuthStatus>>((ref) {
  final notifier = ValueNotifier<AuthStatus>(
    ref.read(authNotifierProvider).status,
  );

  ref.listen<AuthState>(authNotifierProvider, (previous, next) {
    if (notifier.value != next.status) {
      notifier.value = next.status;
    }
  });

  ref.onDispose(notifier.dispose);
  return notifier;
});

/// Coordinates authentication lifecycle, form submission states, and error recovery.
class AuthNotifier extends Notifier<AuthState> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  AuthState build() {
    Future.microtask(restoreSession);
    return const AuthState.checking();
  }

  Future<void> restoreSession() async {
    final restored = await _repository.restoreSession();
    if (restored != null) {
      state = AuthState.authenticated(
        manager: restored.manager,
        branch: restored.branch,
      );
    } else {
      state = const AuthState.unauthenticated();
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final response = await _repository.login(
        email: email,
        password: password,
      );
      state = AuthState.authenticated(
        manager: response.manager,
        branch: response.branch,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: failure.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: AppFailure.fromError(e).message,
      );
      return false;
    }
  }

  Future<bool> register(RegisterRequest request) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final response = await _repository.register(request);
      state = AuthState.authenticated(
        manager: response.manager,
        branch: response.branch,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: failure.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: AppFailure.fromError(e).message,
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    await _repository.logout();
    state = const AuthState.unauthenticated();
  }

  Future<String> forgotPassword(String email) async {
    final res = await _repository.forgotPassword(email);
    return res.message;
  }

  Future<String> resetPassword({
    required String passwordResetRequestId,
    required String verificationCode,
    required String newPassword,
  }) async {
    final res = await _repository.resetPassword(
      passwordResetRequestId: passwordResetRequestId,
      verificationCode: verificationCode,
      newPassword: newPassword,
    );
    return res.message;
  }

  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(clearError: true);
    }
  }
}

import 'package:equatable/equatable.dart';
import 'package:library_manager_client/library_manager_client.dart';

/// Top-level authentication lifecycle state used by GoRouter guards.
enum AuthStatus {
  /// App is restoring any persisted session from secure storage.
  checking,

  /// User is authenticated with a valid manager & branch context.
  authenticated,

  /// User has no active session and must sign in or register.
  unauthenticated,
}

/// Immutable state managed by [AuthNotifier].
class AuthState extends Equatable {
  final AuthStatus status;
  final ManagerProfile? manager;
  final Library? branch;
  final bool isSubmitting;
  final String? errorMessage;

  const AuthState({
    required this.status,
    this.manager,
    this.branch,
    this.isSubmitting = false,
    this.errorMessage,
  });

  const AuthState.checking()
      : status = AuthStatus.checking,
        manager = null,
        branch = null,
        isSubmitting = false,
        errorMessage = null;

  const AuthState.unauthenticated({String? error})
      : status = AuthStatus.unauthenticated,
        manager = null,
        branch = null,
        isSubmitting = false,
        errorMessage = error;

  const AuthState.authenticated({
    required ManagerProfile this.manager,
    required Library this.branch,
  })  : status = AuthStatus.authenticated,
        isSubmitting = false,
        errorMessage = null;

  AuthState copyWith({
    AuthStatus? status,
    ManagerProfile? manager,
    Library? branch,
    bool? isSubmitting,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      manager: manager ?? this.manager,
      branch: branch ?? this.branch,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        manager,
        branch,
        isSubmitting,
        errorMessage,
      ];
}

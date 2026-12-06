/// Global application constants for Smart Library Manager.
class AppConstants {
  const AppConstants._();

  static const String appName = 'Smart Library Manager';
  static const String appTagline =
      'Intelligent Study Hall & Library Operations';

  /// Secure storage keys for cached manager/branch context.
  static const String managerProfileStorageKey = 'slm_manager_profile';
  static const String branchStorageKey = 'slm_library_branch';

  /// Breakpoints for responsive layouts.
  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1100;
}

import '../exceptions/app_exceptions.dart';
import '../generated/protocol.dart';

/// Request validator for authentication and registration flows.
class AuthValidator {
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$',
  );

  static final RegExp _phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');
  static final RegExp _slugRegex = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');

  /// Validates manager registration payload.
  static void validateRegister(RegisterRequest request) {
    final errors = <String, String>{};

    if (request.fullName.trim().length < 2) {
      errors['fullName'] = 'Full name must be at least 2 characters.';
    }

    if (!_emailRegex.hasMatch(request.email.trim())) {
      errors['email'] = 'Invalid email address format.';
    }

    if (request.password.length < 8) {
      errors['password'] = 'Password must be at least 8 characters.';
    } else if (!request.password.contains(RegExp(r'[A-Z]'))) {
      errors['password'] =
          'Password must contain at least one uppercase letter.';
    } else if (!request.password.contains(RegExp(r'[a-z]'))) {
      errors['password'] =
          'Password must contain at least one lowercase letter.';
    } else if (!request.password.contains(RegExp(r'[0-9]'))) {
      errors['password'] = 'Password must contain at least one number.';
    }

    final cleanPhone = request.phone.replaceAll(RegExp(r'[\s\-]'), '');
    if (!_phoneRegex.hasMatch(cleanPhone)) {
      errors['phone'] = 'Phone must be a valid 10-15 digit phone number.';
    }

    if (request.libraryName.trim().length < 3) {
      errors['libraryName'] = 'Library name must be at least 3 characters.';
    }

    final slug = request.librarySlug.trim().toLowerCase();
    if (slug.length < 3 || !_slugRegex.hasMatch(slug)) {
      errors['librarySlug'] =
          'Library slug must be lowercase alphanumeric and dashes (e.g. city-central).';
    }

    if (request.city.trim().isEmpty) {
      errors['city'] = 'City is required.';
    }

    if (request.state.trim().isEmpty) {
      errors['state'] = 'State is required.';
    }

    if (request.pincode.trim().isEmpty) {
      errors['pincode'] = 'Pincode is required.';
    }

    if (errors.isNotEmpty) {
      throw ValidationException(
        'Registration validation failed.',
        fieldErrors: errors,
      );
    }
  }

  /// Validates login payload.
  static void validateLogin(LoginRequest request) {
    final errors = <String, String>{};

    if (!_emailRegex.hasMatch(request.email.trim())) {
      errors['email'] = 'Invalid email address format.';
    }

    if (request.password.isEmpty) {
      errors['password'] = 'Password cannot be empty.';
    }

    if (errors.isNotEmpty) {
      throw ValidationException(
        'Login validation failed.',
        fieldErrors: errors,
      );
    }
  }

  /// Validates password reset payload.
  static void validateResetPassword(ResetPasswordRequest request) {
    final errors = <String, String>{};

    if (request.passwordResetRequestId.trim().isEmpty) {
      errors['passwordResetRequestId'] =
          'Password reset request ID is required.';
    }

    if (request.verificationCode.trim().isEmpty) {
      errors['verificationCode'] = 'Verification code is required.';
    }

    if (request.newPassword.length < 8) {
      errors['newPassword'] = 'New password must be at least 8 characters.';
    }

    if (errors.isNotEmpty) {
      throw ValidationException(
        'Password reset validation failed.',
        fieldErrors: errors,
      );
    }
  }
}

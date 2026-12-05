/// Base class for all application-level exceptions.
abstract class AppException implements Exception {
  final String message;
  final int statusCode;

  const AppException(this.message, {this.statusCode = 400});

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when input validation fails.
class ValidationException extends AppException {
  final Map<String, String> fieldErrors;

  ValidationException(super.message, {this.fieldErrors = const {}})
      : super(statusCode: 422);

  @override
  String toString() =>
      'ValidationException: $message (Fields: $fieldErrors)';
}

/// Thrown when authentication fails (bad password, unauthenticated request).
class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Authentication required'])
      : super(statusCode: 401);
}

/// Thrown when user lacks permission to perform the requested operation.
class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Access denied'])
      : super(statusCode: 403);
}

/// Thrown when a requested resource is not found.
class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Resource not found'])
      : super(statusCode: 404);
}

/// Thrown when a unique constraint or conflict occurs (e.g. duplicate email/slug).
class ConflictException extends AppException {
  const ConflictException([super.message = 'Resource already exists'])
      : super(statusCode: 409);
}

import 'package:library_manager_server/src/exceptions/app_exceptions.dart';
import 'package:library_manager_server/src/generated/protocol.dart';
import 'package:library_manager_server/src/validators/auth_validator.dart';
import 'package:test/test.dart';

void main() {
  group('AuthValidator Unit Tests', () {
    test('valid registration payload passes validation', () {
      final request = RegisterRequest(
        fullName: 'Jane Doe',
        email: 'jane.doe@library.com',
        password: 'Password123!',
        phone: '9876543210',
        libraryName: 'Apex Study Library',
        librarySlug: 'apex-study',
        address: '123 Main Road',
        city: 'Mumbai',
        state: 'Maharashtra',
        pincode: '400001',
      );

      expect(() => AuthValidator.validateRegister(request), returnsNormally);
    });

    test('invalid email format throws ValidationException', () {
      final request = RegisterRequest(
        fullName: 'Jane Doe',
        email: 'invalid-email',
        password: 'Password123!',
        phone: '9876543210',
        libraryName: 'Apex Study Library',
        librarySlug: 'apex-study',
        address: '123 Main Road',
        city: 'Mumbai',
        state: 'Maharashtra',
        pincode: '400001',
      );

      expect(
        () => AuthValidator.validateRegister(request),
        throwsA(isA<ValidationException>()),
      );
    });

    test('weak password without digits throws ValidationException', () {
      final request = RegisterRequest(
        fullName: 'Jane Doe',
        email: 'jane.doe@library.com',
        password: 'NoDigitsPassword!',
        phone: '9876543210',
        libraryName: 'Apex Study Library',
        librarySlug: 'apex-study',
        address: '123 Main Road',
        city: 'Mumbai',
        state: 'Maharashtra',
        pincode: '400001',
      );

      expect(
        () => AuthValidator.validateRegister(request),
        throwsA(isA<ValidationException>()),
      );
    });

    test('invalid library slug with spaces throws ValidationException', () {
      final request = RegisterRequest(
        fullName: 'Jane Doe',
        email: 'jane.doe@library.com',
        password: 'Password123!',
        phone: '9876543210',
        libraryName: 'Apex Study Library',
        librarySlug: 'apex study library',
        address: '123 Main Road',
        city: 'Mumbai',
        state: 'Maharashtra',
        pincode: '400001',
      );

      expect(
        () => AuthValidator.validateRegister(request),
        throwsA(isA<ValidationException>()),
      );
    });

    test('valid login payload passes validation', () {
      final request = LoginRequest(
        email: 'jane.doe@library.com',
        password: 'Password123!',
      );

      expect(() => AuthValidator.validateLogin(request), returnsNormally);
    });

    test('empty password on login throws ValidationException', () {
      final request = LoginRequest(
        email: 'jane.doe@library.com',
        password: '',
      );

      expect(
        () => AuthValidator.validateLogin(request),
        throwsA(isA<ValidationException>()),
      );
    });
  });
}

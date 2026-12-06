import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager_client/library_manager_client.dart';
import 'package:library_manager_flutter/core/errors/app_failure.dart';
import 'package:library_manager_flutter/core/utils/validators.dart';

void main() {
  group('FormValidators', () {
    test('validates email addresses accurately', () {
      expect(FormValidators.email(''), isNotNull);
      expect(FormValidators.email('not-an-email'), isNotNull);
      expect(FormValidators.email('manager@library.com'), isNull);
    });

    test('enforces password length and character diversity', () {
      expect(FormValidators.password(''), isNotNull);
      expect(FormValidators.password('short1'), isNotNull);
      expect(FormValidators.password('allletters'), isNotNull);
      expect(FormValidators.password('12345678'), isNotNull);
      expect(FormValidators.password('Library123!'), isNull);
      expect(
        FormValidators.password('anynonempty', enforceComplexity: false),
        isNull,
      );
    });

    test('validates library slugs and generates clean suggestions', () {
      expect(FormValidators.librarySlug('ab'), isNotNull);
      expect(FormValidators.librarySlug('Invalid Slug!'), isNotNull);
      expect(FormValidators.librarySlug('central-city-01'), isNull);
      expect(
        FormValidators.suggestSlug('  Central City Study Library #1 '),
        equals('central-city-study-library-1'),
      );
    });

    test('validates phone numbers and pincodes', () {
      expect(FormValidators.phone('12345'), isNotNull);
      expect(FormValidators.phone('+91 98765-43210'), isNull);
      expect(FormValidators.pincode('abc'), isNotNull);
      expect(FormValidators.pincode('560001'), isNull);
    });
  });

  group('AppFailure.fromError', () {
    test('extracts JSON message from ServerpodClientException', () {
      final failure = AppFailure.fromError(
        const ServerpodClientException(
          '{"message":"Invalid email or password."}',
          401,
        ),
      );
      expect(failure.message, equals('Invalid email or password.'));
      expect(failure.statusCode, equals(401));
    });

    test('maps SocketException and TimeoutException cleanly', () {
      expect(
        AppFailure.fromError(
          const SocketException('Connection refused'),
        ).message,
        contains('Cannot connect'),
      );
      expect(
        AppFailure.fromError(TimeoutException('timed out')).message,
        contains('too long'),
      );
    });
  });
}

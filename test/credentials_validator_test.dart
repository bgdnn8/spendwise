import 'package:flutter_test/flutter_test.dart';
import 'package:spendwise/auth/credentials_validator.dart';

void main() {
  group('CredentialsValidator', () {
    test('accepts a valid email', () {
      expect(CredentialsValidator.validateEmail('student@chdtu.edu.ua'), isNull);
    });

    test('rejects an email without domain', () {
      expect(CredentialsValidator.validateEmail('student@'), isNotNull);
    });

    test('rejects a short password', () {
      expect(CredentialsValidator.validatePassword('1234567'), isNotNull);
    });

    test('accepts a password of 8 characters', () {
      expect(CredentialsValidator.validatePassword('12345678'), isNull);
    });
  });
}

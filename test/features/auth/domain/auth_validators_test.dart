import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/features/auth/domain/entities/password_strength.dart';
import 'package:venuza/features/auth/domain/validators/auth_validators.dart';

void main() {
  test('accepts a valid email identifier and a phone number', () {
    expect(AuthValidators.identifier('aarav.mehta@venuza.example'), isNull);
    expect(AuthValidators.identifier('+91 98450 12345'), isNull);
  });

  test('rejects emails without a dotted domain', () {
    expect(AuthValidators.email('user@okaxis'), AuthFieldError.emailInvalid);
    expect(AuthValidators.email('user@localhost'), AuthFieldError.emailInvalid);
    expect(
      AuthValidators.identifier('user@okaxis'),
      AuthFieldError.identifierInvalid,
    );
  });

  test('rejects empty and malformed identifiers', () {
    expect(AuthValidators.identifier(''), AuthFieldError.identifierRequired);
    expect(
      AuthValidators.identifier('not-an-id'),
      AuthFieldError.identifierInvalid,
    );
  });

  test('scores password strength from the registration rules', () {
    expect(AuthValidators.passwordStrength(''), PasswordStrength.empty);
    expect(AuthValidators.passwordStrength('short'), PasswordStrength.weak);
    expect(
      AuthValidators.passwordStrength('venuza2026'),
      PasswordStrength.medium,
    );
    expect(
      AuthValidators.passwordStrength('Venuza@2026'),
      PasswordStrength.strong,
    );
  });

  test('requires matching confirmation, terms, and a 6-digit OTP', () {
    expect(
      AuthValidators.confirmPassword(
        password: 'Venuza@2026',
        confirmation: 'other',
      ),
      AuthFieldError.confirmPasswordMismatch,
    );
    expect(AuthValidators.termsAccepted(false), AuthFieldError.termsRequired);
    expect(AuthValidators.otp('123456'), isNull);
    expect(AuthValidators.otp('12'), AuthFieldError.otpInvalid);
  });

  test('normalizes and matches phone numbers consistently', () {
    expect(
      AuthValidators.normalizePhone(phone: '+91 98450 12345'),
      '919845012345',
    );
    expect(
      AuthValidators.normalizePhone(
        phone: '98450 12345',
        countryDialCode: '+91',
      ),
      '919845012345',
    );
    expect(
      AuthValidators.phonesMatch(
        left: '+91 98450 12345',
        right: '9845012345',
        rightDialCode: '+91',
      ),
      isTrue,
    );
    expect(
      AuthValidators.phonesMatch(
        left: '+91 98450 12345',
        right: '98450 99999',
        rightDialCode: '+91',
      ),
      isFalse,
    );
  });
}

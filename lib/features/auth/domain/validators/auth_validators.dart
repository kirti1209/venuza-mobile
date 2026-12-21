import '../../../../core/constants/app_constants.dart';
import '../entities/password_strength.dart';

/// Field-level authentication validation. Presentation maps codes to copy.
enum AuthFieldError {
  identifierRequired,
  identifierInvalid,
  passwordRequired,
  fullNameRequired,
  fullNameInvalid,
  emailRequired,
  emailInvalid,
  phoneRequired,
  phoneInvalid,
  passwordInvalid,
  confirmPasswordRequired,
  confirmPasswordMismatch,
  termsRequired,
  otpRequired,
  otpInvalid,
  recoveryCodeRequired,
  recoveryCodeInvalid,
}

/// Pure validators for authentication forms.
abstract final class AuthValidators {
  /// Requires a local-part, `@`, and a domain with at least one dot.
  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _phoneChars = RegExp(r'^[+\d\s-]+$');
  static final RegExp _digits = RegExp(r'\d');
  static final RegExp _uppercase = RegExp(r'[A-Z]');

  static AuthFieldError? identifier(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return AuthFieldError.identifierRequired;
    }
    if (trimmed.contains('@')) {
      return email(trimmed) == null ? null : AuthFieldError.identifierInvalid;
    }
    return phone(trimmed) == null ? null : AuthFieldError.identifierInvalid;
  }

  static AuthFieldError? email(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return AuthFieldError.emailRequired;
    }
    if (!_emailPattern.hasMatch(trimmed)) {
      return AuthFieldError.emailInvalid;
    }
    return null;
  }

  static AuthFieldError? phone(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return AuthFieldError.phoneRequired;
    }
    if (!_phoneChars.hasMatch(trimmed)) {
      return AuthFieldError.phoneInvalid;
    }
    final digitCount = _digits.allMatches(trimmed).length;
    if (digitCount < AppConstants.phoneMinDigits ||
        digitCount > AppConstants.phoneMaxDigits) {
      return AuthFieldError.phoneInvalid;
    }
    return null;
  }

  static AuthFieldError? fullName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return AuthFieldError.fullNameRequired;
    }
    if (trimmed.length < AppConstants.fullNameMinLength) {
      return AuthFieldError.fullNameInvalid;
    }
    return null;
  }

  static AuthFieldError? loginPassword(String value) {
    if (value.isEmpty) {
      return AuthFieldError.passwordRequired;
    }
    return null;
  }

  static AuthFieldError? newPassword(String value) {
    if (value.isEmpty) {
      return AuthFieldError.passwordRequired;
    }
    if (passwordStrength(value) != PasswordStrength.strong) {
      return AuthFieldError.passwordInvalid;
    }
    return null;
  }

  static AuthFieldError? confirmPassword({
    required String password,
    required String confirmation,
  }) {
    if (confirmation.isEmpty) {
      return AuthFieldError.confirmPasswordRequired;
    }
    if (password != confirmation) {
      return AuthFieldError.confirmPasswordMismatch;
    }
    return null;
  }

  static AuthFieldError? termsAccepted(bool accepted) {
    return accepted ? null : AuthFieldError.termsRequired;
  }

  static AuthFieldError? otp(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      return AuthFieldError.otpRequired;
    }
    if (digits.length != AppConstants.otpLength) {
      return AuthFieldError.otpInvalid;
    }
    return null;
  }

  static AuthFieldError? recoveryCode(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      return AuthFieldError.recoveryCodeRequired;
    }
    if (digits.length != AppConstants.recoveryCodeLength) {
      return AuthFieldError.recoveryCodeInvalid;
    }
    return null;
  }

  static PasswordStrength passwordStrength(String value) {
    if (value.isEmpty) {
      return PasswordStrength.empty;
    }
    final hasLength = value.length >= AppConstants.passwordMinLength;
    final hasUppercase = _uppercase.hasMatch(value);
    final hasNumber = _digits.hasMatch(value);
    if (hasLength && hasUppercase && hasNumber) {
      return PasswordStrength.strong;
    }
    if (hasLength || (hasUppercase && hasNumber)) {
      return PasswordStrength.medium;
    }
    return PasswordStrength.weak;
  }

  static String digitsOnly(String value) => value.replaceAll(RegExp(r'\D'), '');

  /// Normalizes a phone for equality checks: dial code + national digits.
  static String normalizePhone({
    required String phone,
    String countryDialCode = '',
  }) {
    final trimmed = phone.trim();
    if (trimmed.startsWith('+')) {
      return digitsOnly(trimmed);
    }
    final dialDigits = digitsOnly(countryDialCode);
    final national = digitsOnly(trimmed);
    if (dialDigits.isEmpty) {
      return national;
    }
    if (national.startsWith(dialDigits)) {
      return national;
    }
    return '$dialDigits$national';
  }

  static bool phonesMatch({
    required String left,
    required String right,
    String leftDialCode = '',
    String rightDialCode = '',
  }) {
    return normalizePhone(phone: left, countryDialCode: leftDialCode) ==
        normalizePhone(phone: right, countryDialCode: rightDialCode);
  }
}

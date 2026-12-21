import '../../../core/error/failures.dart';
import '../../../i18n/strings.g.dart';
import '../domain/validators/auth_validators.dart';

/// Maps authentication field errors to localized copy.
String authFieldErrorMessage(AuthFieldError error) {
  return switch (error) {
    AuthFieldError.identifierRequired => t.auth.identifierRequired,
    AuthFieldError.identifierInvalid => t.auth.identifierInvalid,
    AuthFieldError.passwordRequired => t.auth.passwordRequired,
    AuthFieldError.fullNameRequired => t.auth.fullNameRequired,
    AuthFieldError.fullNameInvalid => t.auth.fullNameInvalid,
    AuthFieldError.emailRequired => t.auth.emailRequired,
    AuthFieldError.emailInvalid => t.auth.emailInvalid,
    AuthFieldError.phoneRequired => t.auth.phoneRequired,
    AuthFieldError.phoneInvalid => t.auth.phoneInvalid,
    AuthFieldError.passwordInvalid => t.auth.passwordInvalid,
    AuthFieldError.confirmPasswordRequired => t.auth.confirmPasswordRequired,
    AuthFieldError.confirmPasswordMismatch => t.auth.confirmPasswordMismatch,
    AuthFieldError.termsRequired => t.auth.termsRequired,
    AuthFieldError.otpRequired => t.auth.otpRequired,
    AuthFieldError.otpInvalid => t.auth.otpInvalid,
    AuthFieldError.recoveryCodeRequired => t.auth.recoveryCodeRequired,
    AuthFieldError.recoveryCodeInvalid => t.auth.recoveryCodeInvalid,
  };
}

/// Maps authentication failures to localized copy.
String authFailureMessage(Failure failure, {required String invalidFallback}) {
  if (failure is UnauthorizedFailure) {
    return invalidFallback;
  }
  if (failure is NetworkFailure) {
    return t.common.offline;
  }
  if (failure is UnsupportedFailure) {
    return t.auth.featureUnavailable;
  }
  if (failure is ServerFailure && failure.statusCode == 409) {
    return t.auth.accountExists;
  }
  if (failure is ServerFailure && failure.statusCode == 404) {
    return t.auth.accountNotFound;
  }
  return t.common.errorGeneric;
}

/// Formats a countdown as `mm:ss`.
String formatCountdown(int totalSeconds) {
  final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
  final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

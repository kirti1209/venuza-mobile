import '../../../../../core/error/failures.dart';
import '../../../domain/entities/password_strength.dart';
import '../../../domain/validators/auth_validators.dart';

enum RegistrationStatus { initial, submitting, success, failure }

/// Immutable registration presentation state.
final class RegistrationState {
  const RegistrationState({
    this.status = RegistrationStatus.initial,
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.confirmPassword = '',
    this.acceptedTerms = false,
    this.fullNameError,
    this.emailError,
    this.phoneError,
    this.passwordError,
    this.confirmPasswordError,
    this.termsError,
    this.failure,
  });

  final RegistrationStatus status;
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  final bool acceptedTerms;
  final AuthFieldError? fullNameError;
  final AuthFieldError? emailError;
  final AuthFieldError? phoneError;
  final AuthFieldError? passwordError;
  final AuthFieldError? confirmPasswordError;
  final AuthFieldError? termsError;
  final Failure? failure;

  bool get isSubmitting => status == RegistrationStatus.submitting;

  bool get isSuccess => status == RegistrationStatus.success;

  bool get hasFailure => failure != null;

  PasswordStrength get passwordStrength =>
      AuthValidators.passwordStrength(password);

  RegistrationState copyWith({
    RegistrationStatus? status,
    String? fullName,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword,
    bool? acceptedTerms,
    AuthFieldError? fullNameError,
    AuthFieldError? emailError,
    AuthFieldError? phoneError,
    AuthFieldError? passwordError,
    AuthFieldError? confirmPasswordError,
    AuthFieldError? termsError,
    Failure? failure,
    bool clearFullNameError = false,
    bool clearEmailError = false,
    bool clearPhoneError = false,
    bool clearPasswordError = false,
    bool clearConfirmPasswordError = false,
    bool clearTermsError = false,
    bool clearFailure = false,
  }) {
    return RegistrationState(
      status: status ?? this.status,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      fullNameError: clearFullNameError
          ? null
          : (fullNameError ?? this.fullNameError),
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      phoneError: clearPhoneError ? null : (phoneError ?? this.phoneError),
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
      confirmPasswordError: clearConfirmPasswordError
          ? null
          : (confirmPasswordError ?? this.confirmPasswordError),
      termsError: clearTermsError ? null : (termsError ?? this.termsError),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RegistrationState &&
        other.status == status &&
        other.fullName == fullName &&
        other.email == email &&
        other.phone == phone &&
        other.password == password &&
        other.confirmPassword == confirmPassword &&
        other.acceptedTerms == acceptedTerms &&
        other.fullNameError == fullNameError &&
        other.emailError == emailError &&
        other.phoneError == phoneError &&
        other.passwordError == passwordError &&
        other.confirmPasswordError == confirmPasswordError &&
        other.termsError == termsError &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    fullName,
    email,
    phone,
    password,
    confirmPassword,
    acceptedTerms,
    fullNameError,
    emailError,
    phoneError,
    passwordError,
    confirmPasswordError,
    termsError,
    failure?.runtimeType,
    failure?.message,
  );
}

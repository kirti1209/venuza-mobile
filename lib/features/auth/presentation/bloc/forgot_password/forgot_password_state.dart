import '../../../../../core/error/failures.dart';
import '../../../domain/validators/auth_validators.dart';

enum ForgotPasswordStep { identify, verify, reset, done }

enum ForgotPasswordStatus { initial, submitting, ready, failure }

/// Immutable forgot-password presentation state.
final class ForgotPasswordState {
  const ForgotPasswordState({
    this.step = ForgotPasswordStep.identify,
    this.status = ForgotPasswordStatus.ready,
    this.identifier = '',
    this.code = '',
    this.password = '',
    this.confirmPassword = '',
    this.identifierError,
    this.codeError,
    this.passwordError,
    this.confirmPasswordError,
    this.failure,
  });

  final ForgotPasswordStep step;
  final ForgotPasswordStatus status;
  final String identifier;
  final String code;
  final String password;
  final String confirmPassword;
  final AuthFieldError? identifierError;
  final AuthFieldError? codeError;
  final AuthFieldError? passwordError;
  final AuthFieldError? confirmPasswordError;
  final Failure? failure;

  bool get isSubmitting => status == ForgotPasswordStatus.submitting;

  bool get isDone => step == ForgotPasswordStep.done;

  bool get hasFailure => failure != null;

  ForgotPasswordState copyWith({
    ForgotPasswordStep? step,
    ForgotPasswordStatus? status,
    String? identifier,
    String? code,
    String? password,
    String? confirmPassword,
    AuthFieldError? identifierError,
    AuthFieldError? codeError,
    AuthFieldError? passwordError,
    AuthFieldError? confirmPasswordError,
    Failure? failure,
    bool clearIdentifierError = false,
    bool clearCodeError = false,
    bool clearPasswordError = false,
    bool clearConfirmPasswordError = false,
    bool clearFailure = false,
  }) {
    return ForgotPasswordState(
      step: step ?? this.step,
      status: status ?? this.status,
      identifier: identifier ?? this.identifier,
      code: code ?? this.code,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      identifierError: clearIdentifierError
          ? null
          : (identifierError ?? this.identifierError),
      codeError: clearCodeError ? null : (codeError ?? this.codeError),
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
      confirmPasswordError: clearConfirmPasswordError
          ? null
          : (confirmPasswordError ?? this.confirmPasswordError),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ForgotPasswordState &&
        other.step == step &&
        other.status == status &&
        other.identifier == identifier &&
        other.code == code &&
        other.password == password &&
        other.confirmPassword == confirmPassword &&
        other.identifierError == identifierError &&
        other.codeError == codeError &&
        other.passwordError == passwordError &&
        other.confirmPasswordError == confirmPasswordError &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    step,
    status,
    identifier,
    code,
    password,
    confirmPassword,
    identifierError,
    codeError,
    passwordError,
    confirmPasswordError,
    failure?.runtimeType,
    failure?.message,
  );
}

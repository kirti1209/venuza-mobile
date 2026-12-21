import '../../../../../core/error/failures.dart';
import '../../../domain/validators/auth_validators.dart';

enum LoginStatus { initial, submitting, success, failure }

/// Immutable login presentation state.
final class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.identifier = '',
    this.password = '',
    this.obscurePassword = true,
    this.identifierError,
    this.passwordError,
    this.failure,
  });

  final LoginStatus status;
  final String identifier;
  final String password;
  final bool obscurePassword;
  final AuthFieldError? identifierError;
  final AuthFieldError? passwordError;
  final Failure? failure;

  bool get isSubmitting => status == LoginStatus.submitting;

  bool get isSuccess => status == LoginStatus.success;

  bool get hasFailure => failure != null;

  LoginState copyWith({
    LoginStatus? status,
    String? identifier,
    String? password,
    bool? obscurePassword,
    AuthFieldError? identifierError,
    AuthFieldError? passwordError,
    Failure? failure,
    bool clearIdentifierError = false,
    bool clearPasswordError = false,
    bool clearFailure = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      identifier: identifier ?? this.identifier,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      identifierError: clearIdentifierError
          ? null
          : (identifierError ?? this.identifierError),
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoginState &&
        other.status == status &&
        other.identifier == identifier &&
        other.password == password &&
        other.obscurePassword == obscurePassword &&
        other.identifierError == identifierError &&
        other.passwordError == passwordError &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    identifier,
    password,
    obscurePassword,
    identifierError,
    passwordError,
    failure?.runtimeType,
    failure?.message,
  );
}

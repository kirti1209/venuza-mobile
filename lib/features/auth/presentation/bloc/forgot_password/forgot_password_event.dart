/// Events processed by [ForgotPasswordBloc].
sealed class ForgotPasswordEvent {
  const ForgotPasswordEvent();
}

final class ForgotPasswordIdentifierChanged extends ForgotPasswordEvent {
  const ForgotPasswordIdentifierChanged(this.identifier);

  final String identifier;
}

final class ForgotPasswordCodeChanged extends ForgotPasswordEvent {
  const ForgotPasswordCodeChanged(this.code);

  final String code;
}

final class ForgotPasswordNewPasswordChanged extends ForgotPasswordEvent {
  const ForgotPasswordNewPasswordChanged(this.password);

  final String password;
}

final class ForgotPasswordConfirmPasswordChanged extends ForgotPasswordEvent {
  const ForgotPasswordConfirmPasswordChanged(this.confirmPassword);

  final String confirmPassword;
}

final class ForgotPasswordSubmitted extends ForgotPasswordEvent {
  const ForgotPasswordSubmitted();
}

final class ForgotPasswordBackPressed extends ForgotPasswordEvent {
  const ForgotPasswordBackPressed();
}

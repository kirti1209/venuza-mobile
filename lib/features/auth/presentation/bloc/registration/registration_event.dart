/// Events processed by [RegistrationBloc].
sealed class RegistrationEvent {
  const RegistrationEvent();
}

final class RegistrationFullNameChanged extends RegistrationEvent {
  const RegistrationFullNameChanged(this.fullName);

  final String fullName;
}

final class RegistrationEmailChanged extends RegistrationEvent {
  const RegistrationEmailChanged(this.email);

  final String email;
}

final class RegistrationPhoneChanged extends RegistrationEvent {
  const RegistrationPhoneChanged(this.phone);

  final String phone;
}

final class RegistrationPasswordChanged extends RegistrationEvent {
  const RegistrationPasswordChanged(this.password);

  final String password;
}

final class RegistrationConfirmPasswordChanged extends RegistrationEvent {
  const RegistrationConfirmPasswordChanged(this.confirmPassword);

  final String confirmPassword;
}

final class RegistrationTermsToggled extends RegistrationEvent {
  const RegistrationTermsToggled();
}

final class RegistrationSubmitted extends RegistrationEvent {
  const RegistrationSubmitted();
}

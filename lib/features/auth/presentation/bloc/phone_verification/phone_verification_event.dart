/// Events processed by [PhoneVerificationBloc].
sealed class PhoneVerificationEvent {
  const PhoneVerificationEvent();
}

final class PhoneVerificationStarted extends PhoneVerificationEvent {
  const PhoneVerificationStarted();
}

final class PhoneVerificationCountryChanged extends PhoneVerificationEvent {
  const PhoneVerificationCountryChanged(this.countryDialCode);

  final String countryDialCode;
}

final class PhoneVerificationPhoneChanged extends PhoneVerificationEvent {
  const PhoneVerificationPhoneChanged(this.phone);

  final String phone;
}

final class PhoneVerificationOtpChanged extends PhoneVerificationEvent {
  const PhoneVerificationOtpChanged(this.otp);

  final String otp;
}

final class PhoneVerificationPasswordChanged extends PhoneVerificationEvent {
  const PhoneVerificationPasswordChanged(this.password);

  final String password;
}

final class PhoneVerificationSubmitted extends PhoneVerificationEvent {
  const PhoneVerificationSubmitted();
}

final class PhoneVerificationResendPressed extends PhoneVerificationEvent {
  const PhoneVerificationResendPressed();
}

final class PhoneVerificationTicked extends PhoneVerificationEvent {
  const PhoneVerificationTicked();
}

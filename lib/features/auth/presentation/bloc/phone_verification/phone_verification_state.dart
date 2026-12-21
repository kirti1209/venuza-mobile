import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/error/failures.dart';
import '../../../domain/validators/auth_validators.dart';

enum PhoneVerificationStatus {
  initial,
  loading,
  ready,
  submitting,
  verified,
  failure,
}

/// Immutable phone-verification presentation state.
final class PhoneVerificationState {
  const PhoneVerificationState({
    this.status = PhoneVerificationStatus.initial,
    this.countryDialCode = AppConstants.defaultCountryDialCode,
    this.phone = '',
    this.otp = '',
    this.password = '',
    this.requiresPassword = false,
    this.resendSeconds = 0,
    this.phoneError,
    this.otpError,
    this.passwordError,
    this.failure,
  });

  final PhoneVerificationStatus status;
  final String countryDialCode;
  final String phone;
  final String otp;
  final String password;
  final bool requiresPassword;
  final int resendSeconds;
  final AuthFieldError? phoneError;
  final AuthFieldError? otpError;
  final AuthFieldError? passwordError;
  final Failure? failure;

  bool get isLoading =>
      status == PhoneVerificationStatus.initial ||
      status == PhoneVerificationStatus.loading;

  bool get isSubmitting => status == PhoneVerificationStatus.submitting;

  bool get isVerified => status == PhoneVerificationStatus.verified;

  bool get isReady => status == PhoneVerificationStatus.ready;

  bool get canResend =>
      isReady && resendSeconds <= 0 && !isSubmitting && !isLoading;

  bool get hasFailure => failure != null;

  String get displayPhone {
    final trimmed = phone.trim();
    if (trimmed.isEmpty) {
      return countryDialCode;
    }
    if (trimmed.startsWith('+')) {
      return trimmed;
    }
    return '$countryDialCode $trimmed';
  }

  PhoneVerificationState copyWith({
    PhoneVerificationStatus? status,
    String? countryDialCode,
    String? phone,
    String? otp,
    String? password,
    bool? requiresPassword,
    int? resendSeconds,
    AuthFieldError? phoneError,
    AuthFieldError? otpError,
    AuthFieldError? passwordError,
    Failure? failure,
    bool clearPhoneError = false,
    bool clearOtpError = false,
    bool clearPasswordError = false,
    bool clearFailure = false,
  }) {
    return PhoneVerificationState(
      status: status ?? this.status,
      countryDialCode: countryDialCode ?? this.countryDialCode,
      phone: phone ?? this.phone,
      otp: otp ?? this.otp,
      password: password ?? this.password,
      requiresPassword: requiresPassword ?? this.requiresPassword,
      resendSeconds: resendSeconds ?? this.resendSeconds,
      phoneError: clearPhoneError ? null : (phoneError ?? this.phoneError),
      otpError: clearOtpError ? null : (otpError ?? this.otpError),
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PhoneVerificationState &&
        other.status == status &&
        other.countryDialCode == countryDialCode &&
        other.phone == phone &&
        other.otp == otp &&
        other.password == password &&
        other.requiresPassword == requiresPassword &&
        other.resendSeconds == resendSeconds &&
        other.phoneError == phoneError &&
        other.otpError == otpError &&
        other.passwordError == passwordError &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    countryDialCode,
    phone,
    otp,
    password,
    requiresPassword,
    resendSeconds,
    phoneError,
    otpError,
    passwordError,
    failure?.runtimeType,
    failure?.message,
  );
}

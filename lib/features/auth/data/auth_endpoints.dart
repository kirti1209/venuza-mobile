/// Authentication API paths used by the remote data source.
abstract final class AuthEndpoints {
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/otp/verify';
  static const String resendOtp = '/auth/otp/resend';
  static const String forgotPassword = '/auth/password/forgot';
  static const String verifyRecoveryCode = '/auth/password/verify';
  static const String resetPassword = '/auth/password/reset';
  static const String social = '/auth/social';
}

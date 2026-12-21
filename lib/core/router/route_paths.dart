/// Centralized route path constants.
abstract final class RoutePaths {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyPhone = '/verify-phone';
  static const String forgotPassword = '/forgot-password';
  static const String locationPermission = '/location-permission';
  static const String home = '/home';

  static const Set<String> authRoutes = {
    login,
    register,
    verifyPhone,
    forgotPassword,
  };
}

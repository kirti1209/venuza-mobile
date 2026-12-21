import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/phone_verification_page.dart';
import '../../features/auth/presentation/pages/registration_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/location/presentation/pages/location_permission_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'app_redirect.dart';
import 'auth_session_reader.dart';
import 'location_setup_reader.dart';
import 'onboarding_completion_reader.dart';
import 'pending_registration_reader.dart';
import 'route_paths.dart';

/// Application navigation configuration powered by GoRouter.
@lazySingleton
class AppRouter {
  AppRouter(
    this._onboardingCompletionReader,
    this._authSessionReader,
    this._locationSetupReader,
    this._pendingRegistrationReader,
  );

  final OnboardingCompletionReader _onboardingCompletionReader;
  final AuthSessionReader _authSessionReader;
  final LocationSetupReader _locationSetupReader;
  final PendingRegistrationReader _pendingRegistrationReader;

  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.splash,
    redirect: (context, state) {
      return resolveAppRedirect(
        path: state.uri.path,
        onboardingReader: _onboardingCompletionReader,
        authSessionReader: _authSessionReader,
        locationSetupReader: _locationSetupReader,
        pendingRegistrationReader: _pendingRegistrationReader,
      );
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: RoutePaths.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RoutePaths.register,
        name: 'register',
        builder: (context, state) => const RegistrationPage(),
      ),
      GoRoute(
        path: RoutePaths.verifyPhone,
        name: 'verifyPhone',
        builder: (context, state) => const PhoneVerificationPage(),
      ),
      GoRoute(
        path: RoutePaths.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: RoutePaths.locationPermission,
        name: 'locationPermission',
        builder: (context, state) => const LocationPermissionPage(),
      ),
      GoRoute(
        path: RoutePaths.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}

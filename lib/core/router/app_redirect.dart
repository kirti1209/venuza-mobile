import 'auth_session_reader.dart';
import 'location_setup_reader.dart';
import 'onboarding_completion_reader.dart';
import 'pending_registration_reader.dart';
import 'route_paths.dart';

/// Chooses a safe redirect across onboarding, authentication, and location setup.
///
/// Splash stays reachable so startup can show a recoverable read failure.
/// A failed status read never grants a later destination.
Future<String?> resolveAppRedirect({
  required String path,
  required OnboardingCompletionReader onboardingReader,
  required AuthSessionReader authSessionReader,
  required LocationSetupReader locationSetupReader,
  required PendingRegistrationReader pendingRegistrationReader,
}) async {
  if (path == RoutePaths.splash) {
    return null;
  }

  final onboarding = await onboardingReader.readCompleted();
  if (onboarding.isFailure) {
    return RoutePaths.splash;
  }

  final onboardingCompleted = onboarding.fold(
    onFailure: (_) => false,
    onSuccess: (completed) => completed,
  );

  if (!onboardingCompleted) {
    return path == RoutePaths.onboarding ? null : RoutePaths.onboarding;
  }

  final session = await authSessionReader.readAuthenticated();
  if (session.isFailure) {
    return RoutePaths.splash;
  }

  final authenticated = session.fold(
    onFailure: (_) => false,
    onSuccess: (value) => value,
  );

  if (!authenticated) {
    if (path == RoutePaths.verifyPhone) {
      final pending = await pendingRegistrationReader.hasPending();
      if (pending.isFailure) {
        return RoutePaths.splash;
      }
      final hasPending = pending.fold(
        onFailure: (_) => false,
        onSuccess: (value) => value,
      );
      return hasPending ? null : RoutePaths.register;
    }
    if (RoutePaths.authRoutes.contains(path)) {
      return null;
    }
    return RoutePaths.login;
  }

  final location = await locationSetupReader.readCompleted();
  if (location.isFailure) {
    return RoutePaths.splash;
  }

  final locationCompleted = location.fold(
    onFailure: (_) => false,
    onSuccess: (value) => value,
  );

  if (!locationCompleted) {
    return path == RoutePaths.locationPermission
        ? null
        : RoutePaths.locationPermission;
  }

  if (path == RoutePaths.onboarding ||
      RoutePaths.authRoutes.contains(path) ||
      path == RoutePaths.locationPermission) {
    return RoutePaths.home;
  }

  return null;
}

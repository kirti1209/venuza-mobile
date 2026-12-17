import 'onboarding_completion_reader.dart';
import 'route_paths.dart';

/// Chooses a safe redirect for onboarding-gated routes.
///
/// Splash stays reachable so startup can show a recoverable read failure.
/// A failed status read never grants home and never pretends onboarding is done.
Future<String?> resolveOnboardingRedirect({
  required String path,
  required OnboardingCompletionReader reader,
}) async {
  if (path == RoutePaths.splash) {
    return null;
  }

  final result = await reader.readCompleted();
  return result.fold(
    onFailure: (_) => RoutePaths.splash,
    onSuccess: (completed) {
      if (!completed && path == RoutePaths.home) {
        return RoutePaths.onboarding;
      }
      if (completed && path == RoutePaths.onboarding) {
        return RoutePaths.home;
      }
      return null;
    },
  );
}

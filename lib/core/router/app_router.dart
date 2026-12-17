import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'onboarding_completion_reader.dart';
import 'onboarding_redirect.dart';
import 'route_paths.dart';

/// Application navigation configuration powered by GoRouter.
@lazySingleton
class AppRouter {
  AppRouter(this._onboardingCompletionReader);

  final OnboardingCompletionReader _onboardingCompletionReader;

  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.splash,
    redirect: (context, state) {
      return resolveOnboardingRedirect(
        path: state.uri.path,
        reader: _onboardingCompletionReader,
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
        path: RoutePaths.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}

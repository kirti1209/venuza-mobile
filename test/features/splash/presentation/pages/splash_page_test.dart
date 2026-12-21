import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:venuza/core/constants/app_constants.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/auth_user.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/check_auth_status_use_case.dart';
import 'package:venuza/features/location/domain/entities/location_permission_status.dart';
import 'package:venuza/features/location/domain/repositories/location_repository.dart';
import 'package:venuza/features/location/domain/use_cases/check_location_setup_use_case.dart';
import 'package:venuza/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:venuza/features/onboarding/domain/use_cases/check_onboarding_status_use_case.dart';
import 'package:venuza/features/splash/domain/use_cases/initialize_splash_use_case.dart';
import 'package:venuza/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:venuza/features/splash/presentation/bloc/splash_event.dart';
import 'package:venuza/features/splash/presentation/pages/splash_page.dart';
import 'package:venuza/i18n/strings.g.dart';

class _OnboardingRepository implements OnboardingRepository {
  _OnboardingRepository({this.completed = false, this.failRead = false});

  bool completed;
  bool failRead;

  @override
  Future<Result<bool>> isCompleted() async {
    if (failRead) {
      return const ResultFailure(UnexpectedFailure());
    }
    return Success(completed);
  }

  @override
  Future<Result<void>> complete() async => const Success(null);
}

class _ImmediateSplashUseCase extends InitializeSplashUseCase {
  @override
  Future<Result<void>> call({Duration minimumDuration = Duration.zero}) async {
    return const Success(null);
  }
}

class _AuthRepository implements AuthRepository {
  _AuthRepository({this.authenticated = false});

  bool authenticated;

  @override
  Future<Result<AuthSession?>> currentSession() async {
    if (!authenticated) {
      return const Success(null);
    }
    return const Success(
      AuthSession(
        accessToken: 'token',
        refreshToken: 'refresh',
        user: AuthUser(
          id: '1',
          fullName: 'Aarav Mehta',
          email: 'aarav.mehta@venuza.example',
          phone: '+91 98450 12345',
        ),
      ),
    );
  }

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<void>> clearAuthState() async => const Success(null);

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) async => const ResultFailure(UnexpectedFailure());

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
      const Success(null);

  @override
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

  @override
  Future<Result<void>> requestPasswordReset({
    required String identifier,
  }) async => const Success(null);

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) async =>
      const Success(null);

  @override
  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async =>
      const ResultFailure(UnexpectedFailure());

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async => const ResultFailure(UnexpectedFailure());
}

class _LocationRepository implements LocationRepository {
  _LocationRepository({this.completed = false});

  bool completed;

  @override
  Future<Result<bool>> isSetupCompleted() async => Success(completed);

  @override
  Future<Result<void>> clearSetup() async => const Success(null);

  @override
  Future<Result<void>> completeSetup({required bool permissionGranted}) async =>
      const Success(null);

  @override
  Future<Result<LocationPermissionStatus>> requestPermission() async =>
      const Success(LocationPermissionStatus.granted);

  @override
  Future<Result<void>> saveSelectedCity(String cityId) async =>
      const Success(null);

  @override
  Future<Result<String?>> selectedCity() async => const Success(null);
}

SplashBloc _splashBloc(
  _OnboardingRepository repository, {
  _AuthRepository? auth,
  _LocationRepository? location,
}) {
  return SplashBloc(
    _ImmediateSplashUseCase(),
    CheckOnboardingStatusUseCase(repository),
    CheckAuthStatusUseCase(auth ?? _AuthRepository()),
    CheckLocationSetupUseCase(location ?? _LocationRepository()),
  );
}

void main() {
  setUp(() {
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  });

  Future<void> pumpSplash(WidgetTester tester, SplashBloc bloc) async {
    final router = GoRouter(
      initialLocation: RoutePaths.splash,
      routes: [
        GoRoute(
          path: RoutePaths.splash,
          builder: (context, state) =>
              BlocProvider.value(value: bloc, child: const SplashView()),
        ),
        GoRoute(
          path: RoutePaths.onboarding,
          builder: (context, state) => const Text('onboarding'),
        ),
        GoRoute(
          path: RoutePaths.login,
          builder: (context, state) => const Text('login'),
        ),
        GoRoute(
          path: RoutePaths.locationPermission,
          builder: (context, state) => const Text('location'),
        ),
        GoRoute(
          path: RoutePaths.home,
          builder: (context, state) => const Text('home'),
        ),
      ],
    );

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp.router(
          theme: VenuzaTheme.dark,
          routerConfig: router,
        ),
      ),
    );
  }

  testWidgets('renders splash reference content', (tester) async {
    final bloc = _splashBloc(_OnboardingRepository());
    addTearDown(() {
      bloc.close();
    });

    await pumpSplash(tester, bloc);
    await tester.pump();

    expect(find.text(t.splash.title), findsOneWidget);
    expect(find.text(t.splash.badge), findsOneWidget);
    expect(find.text(t.splash.loadingLabel), findsOneWidget);
    expect(find.text(t.splash.footer), findsOneWidget);
    expect(find.text(t.splash.venueStadiums), findsOneWidget);
    expect(find.text(t.splash.venueConcerts), findsOneWidget);
    expect(find.text(t.splash.venueCinema), findsOneWidget);
    expect(find.text(t.splash.venueStage), findsOneWidget);
    expect(
      find.text(t.splash.version(version: AppConstants.designVersion)),
      findsOneWidget,
    );
    expect(find.textContaining(t.splash.taglineLead.trim()), findsOneWidget);
    expect(find.textContaining(t.splash.taglineAccent), findsOneWidget);
  });

  testWidgets('completes splash automatically after initialization', (
    tester,
  ) async {
    final bloc = _splashBloc(_OnboardingRepository())
      ..add(const SplashStarted());
    addTearDown(() {
      bloc.close();
    });

    await pumpSplash(tester, bloc);
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(bloc.state.isCompleted, isTrue);
    expect(find.text('onboarding'), findsOneWidget);
  });

  testWidgets('completed onboarding without a session navigates to login', (
    tester,
  ) async {
    final bloc = _splashBloc(_OnboardingRepository(completed: true))
      ..add(const SplashStarted());
    addTearDown(() {
      bloc.close();
    });

    await pumpSplash(tester, bloc);
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(find.text('login'), findsOneWidget);
  });

  testWidgets('authenticated session with location setup navigates to home', (
    tester,
  ) async {
    final bloc = _splashBloc(
      _OnboardingRepository(completed: true),
      auth: _AuthRepository(authenticated: true),
      location: _LocationRepository(completed: true),
    )..add(const SplashStarted());
    addTearDown(() {
      bloc.close();
    });

    await pumpSplash(tester, bloc);
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('storage read failure shows retry and does not leave splash', (
    tester,
  ) async {
    final repository = _OnboardingRepository(failRead: true);
    final bloc = _splashBloc(repository)..add(const SplashStarted());
    addTearDown(() {
      bloc.close();
    });

    await pumpSplash(tester, bloc);
    await tester.pump();
    await tester.pump();

    expect(find.text(t.common.errorGeneric), findsOneWidget);
    expect(find.text(t.common.retry), findsOneWidget);
    expect(find.text('onboarding'), findsNothing);
    expect(find.text('home'), findsNothing);

    repository.failRead = false;
    await tester.tap(find.text(t.common.retry));
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(find.text('onboarding'), findsOneWidget);
  });
}

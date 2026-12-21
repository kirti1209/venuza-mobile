import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/auth_user.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/login_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/sign_in_with_provider_use_case.dart';
import 'package:venuza/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:venuza/features/auth/presentation/pages/login_page.dart';
import 'package:venuza/i18n/strings.g.dart';

class _AuthRepository implements AuthRepository {
  bool failLogin = false;

  static const session = AuthSession(
    accessToken: 'token',
    refreshToken: 'refresh',
    user: AuthUser(
      id: '1',
      fullName: 'Aarav Mehta',
      email: 'aarav.mehta@venuza.example',
      phone: '+91 98450 12345',
    ),
  );

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) async {
    if (failLogin) {
      return const ResultFailure(UnauthorizedFailure());
    }
    return const Success(session);
  }

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async =>
      const Success(session);

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<void>> clearAuthState() async => const Success(null);

  @override
  Future<Result<AuthSession?>> currentSession() async => const Success(null);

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
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async => const Success(session);
}

void main() {
  setUp(() {
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  });

  Future<LoginBloc> pumpLogin(
    WidgetTester tester, {
    required _AuthRepository repository,
  }) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final bloc = LoginBloc(
      LoginUseCase(repository),
      SignInWithProviderUseCase(repository),
    );
    addTearDown(() {
      bloc.close();
    });

    final router = GoRouter(
      initialLocation: RoutePaths.login,
      routes: [
        GoRoute(
          path: RoutePaths.login,
          builder: (context, state) =>
              BlocProvider.value(value: bloc, child: const LoginView()),
        ),
        GoRoute(
          path: RoutePaths.locationPermission,
          builder: (context, state) => const Text('location'),
        ),
        GoRoute(
          path: RoutePaths.register,
          builder: (context, state) => const Text('register'),
        ),
        GoRoute(
          path: RoutePaths.forgotPassword,
          builder: (context, state) => const Text('forgot'),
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
    await tester.pump();
    return bloc;
  }

  testWidgets('renders the login reference content', (tester) async {
    await pumpLogin(tester, repository: _AuthRepository());

    expect(find.text(t.auth.passAccess), findsOneWidget);
    expect(find.text(t.auth.loginTitle), findsOneWidget);
    expect(find.text(t.auth.loginSubtitle), findsOneWidget);
    expect(find.text(t.auth.identifierLabel), findsOneWidget);
    expect(find.text(t.auth.passwordLabel), findsOneWidget);
    expect(find.text(t.auth.forgotPassword), findsOneWidget);
    expect(find.text(t.auth.continueAction), findsOneWidget);
    expect(find.text(t.auth.orContinueWith), findsOneWidget);
    expect(find.text(t.auth.socialUnavailable), findsOneWidget);
    expect(find.text(t.auth.google), findsOneWidget);
    expect(find.text(t.auth.apple), findsOneWidget);
    expect(find.text(t.auth.newToVenuza), findsOneWidget);
    expect(find.text(t.auth.createAccount), findsOneWidget);
  });

  testWidgets('shows validation errors for an empty submit', (tester) async {
    await pumpLogin(tester, repository: _AuthRepository());

    await tester.tap(find.text(t.auth.continueAction));
    await tester.pump();

    expect(find.text(t.auth.identifierRequired), findsOneWidget);
    expect(find.text(t.auth.passwordRequired), findsOneWidget);
  });

  testWidgets('shows the invalid credentials banner', (tester) async {
    await pumpLogin(tester, repository: _AuthRepository()..failLogin = true);

    await tester.enterText(
      find.byType(TextField).at(0),
      'aarav.mehta@venuza.example',
    );
    await tester.enterText(find.byType(TextField).at(1), 'wrong-password');
    await tester.tap(find.text(t.auth.continueAction));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.auth.invalidCredentials), findsOneWidget);
  });

  testWidgets('successful login continues to location permission', (
    tester,
  ) async {
    await pumpLogin(tester, repository: _AuthRepository());

    await tester.enterText(
      find.byType(TextField).at(0),
      'aarav.mehta@venuza.example',
    );
    await tester.enterText(find.byType(TextField).at(1), 'Venuza@2026');
    await tester.tap(find.text(t.auth.continueAction));
    await tester.pump();
    await tester.pump();

    expect(find.text('location'), findsOneWidget);
  });

  testWidgets('create account opens registration', (tester) async {
    await pumpLogin(tester, repository: _AuthRepository());

    await tester.tap(find.text(t.auth.createAccount));
    await tester.pumpAndSettle();

    expect(find.text('register'), findsOneWidget);
  });
}

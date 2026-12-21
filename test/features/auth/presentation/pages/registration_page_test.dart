import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/register_account_use_case.dart';
import 'package:venuza/features/auth/presentation/bloc/registration/registration_bloc.dart';
import 'package:venuza/features/auth/presentation/pages/registration_page.dart';
import 'package:venuza/i18n/strings.g.dart';
import 'package:venuza/core/error/failures.dart';

class _AuthRepository implements AuthRepository {
  @override
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

  @override
  Future<Result<void>> clearSession() async => const Success(null);

  @override
  Future<Result<void>> clearAuthState() async => const Success(null);

  @override
  Future<Result<AuthSession?>> currentSession() async => const Success(null);

  @override
  Future<Result<AuthSession>> login({
    required String identifier,
    required String password,
  }) async => const ResultFailure(UnexpectedFailure());

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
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

void main() {
  setUp(() {
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  });

  testWidgets('renders the registration reference content', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final bloc = RegistrationBloc(RegisterAccountUseCase(_AuthRepository()));
    addTearDown(() {
      bloc.close();
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: VenuzaTheme.dark,
          home: BlocProvider.value(
            value: bloc,
            child: const RegistrationView(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(t.auth.registerTitle), findsOneWidget);
    expect(find.text(t.auth.registerSubtitle), findsOneWidget);
    expect(find.text(t.auth.fullNameLabel), findsOneWidget);
    expect(find.text(t.auth.emailLabel), findsOneWidget);
    expect(find.text(t.auth.phoneLabel), findsOneWidget);
    expect(find.text(t.auth.passwordLabel), findsOneWidget);
    expect(find.text(t.auth.confirmPasswordLabel), findsOneWidget);
    expect(find.text(t.auth.createAccount), findsOneWidget);
    expect(find.text(t.auth.alreadyHaveAccount), findsOneWidget);
    expect(find.text(t.auth.signIn), findsOneWidget);
    expect(
      find.text(t.auth.stepLabel(current: '1', total: '2')),
      findsOneWidget,
    );
  });

  testWidgets('shows validation errors for an empty submit', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final bloc = RegistrationBloc(RegisterAccountUseCase(_AuthRepository()));
    addTearDown(() {
      bloc.close();
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: VenuzaTheme.dark,
          home: BlocProvider.value(
            value: bloc,
            child: const RegistrationView(),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.ensureVisible(find.text(t.auth.createAccount));
    await tester.tap(find.text(t.auth.createAccount));
    await tester.pump();

    expect(find.text(t.auth.fullNameRequired), findsOneWidget);
    expect(find.text(t.auth.emailRequired), findsOneWidget);
    expect(find.text(t.auth.phoneRequired), findsOneWidget);
    expect(find.text(t.auth.passwordRequired), findsOneWidget);
    expect(find.text(t.auth.confirmPasswordRequired), findsOneWidget);
    expect(find.text(t.auth.termsRequired), findsOneWidget);
  });
}

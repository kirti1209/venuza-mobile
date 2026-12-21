import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/request_password_reset_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/verify_password_reset_code_use_case.dart';
import 'package:venuza/features/auth/presentation/bloc/forgot_password/forgot_password_bloc.dart';
import 'package:venuza/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:venuza/i18n/strings.g.dart';

class _AuthRepository implements AuthRepository {
  @override
  Future<Result<void>> requestPasswordReset({
    required String identifier,
  }) async => const Success(null);

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);

  @override
  Future<Result<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async => const Success(null);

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
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) async =>
      const Success(null);

  @override
  Future<Result<AuthSession>> signInWithProvider(AuthProvider provider) async =>
      const ResultFailure(UnexpectedFailure());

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

  testWidgets('renders the forgot password identify step', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = _AuthRepository();
    final bloc = ForgotPasswordBloc(
      RequestPasswordResetUseCase(repository),
      VerifyPasswordResetCodeUseCase(repository),
      ResetPasswordUseCase(repository),
    );
    addTearDown(() {
      bloc.close();
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: VenuzaTheme.dark,
          home: BlocProvider.value(
            value: bloc,
            child: const ForgotPasswordView(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(t.auth.forgotTitle), findsOneWidget);
    expect(find.text(t.auth.forgotIdentify), findsOneWidget);
    expect(find.text(t.auth.sendRecoveryCode), findsOneWidget);
    expect(find.text(t.auth.recoveryStepFind), findsOneWidget);
    expect(find.text(t.auth.recoveryStepCode), findsOneWidget);
    expect(find.text(t.auth.recoveryStepNew), findsOneWidget);
    expect(find.text(t.auth.recoveryStepDone), findsOneWidget);
  });

  testWidgets('sending a recovery code opens the verify step', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = _AuthRepository();
    final bloc = ForgotPasswordBloc(
      RequestPasswordResetUseCase(repository),
      VerifyPasswordResetCodeUseCase(repository),
      ResetPasswordUseCase(repository),
    );
    addTearDown(() {
      bloc.close();
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: VenuzaTheme.dark,
          home: BlocProvider.value(
            value: bloc,
            child: const ForgotPasswordView(),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(
      find.byType(TextField),
      'aarav.mehta@venuza.example',
    );
    await tester.tap(find.text(t.auth.sendRecoveryCode));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.auth.forgotCodeTitle), findsOneWidget);
    expect(find.text(t.auth.verifyCode), findsOneWidget);
  });
}

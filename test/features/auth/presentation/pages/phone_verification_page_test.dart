import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/auth_session.dart';
import 'package:venuza/features/auth/domain/entities/auth_user.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';
import 'package:venuza/features/auth/domain/repositories/auth_repository.dart';
import 'package:venuza/features/auth/domain/use_cases/get_pending_registration_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/resend_phone_otp_use_case.dart';
import 'package:venuza/features/auth/domain/use_cases/verify_phone_otp_use_case.dart';
import 'package:venuza/features/auth/presentation/bloc/phone_verification/phone_verification_bloc.dart';
import 'package:venuza/features/auth/presentation/bloc/phone_verification/phone_verification_event.dart';
import 'package:venuza/features/auth/presentation/pages/phone_verification_page.dart';
import 'package:venuza/i18n/strings.g.dart';

class _AuthRepository implements AuthRepository {
  bool failOtp = false;

  static const pending = PendingRegistration(
    fullName: 'Aarav Mehta',
    email: 'aarav.mehta@venuza.example',
    phone: '98450 12345',
    countryDialCode: '+91',
    password: 'Venuza@2026',
  );

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
      const Success(pending);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async {
    if (failOtp) {
      return const ResultFailure(UnauthorizedFailure());
    }
    return const Success(
      AuthSession(
        accessToken: 'token',
        refreshToken: 'refresh',
        user: AuthUser(
          id: '1',
          fullName: 'Aarav Mehta',
          email: 'aarav.mehta@venuza.example',
          phone: '98450 12345',
        ),
      ),
    );
  }

  @override
  Future<Result<void>> resendPhoneOtp({required String phone}) async =>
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
  Future<Result<void>> register(PendingRegistration registration) async =>
      const Success(null);

  @override
  Future<Result<void>> requestPasswordReset({
    required String identifier,
  }) async => const Success(null);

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
}

void main() {
  setUp(() {
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  });

  testWidgets('renders the phone verification reference content', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final bloc = await _pumpVerification(tester, repository: _AuthRepository());
    // Cancel the OTP resend timer before assertions so the test binding
    // does not see a pending periodic timer.
    bloc.close();

    expect(find.text(t.auth.otpEyebrow), findsOneWidget);
    expect(find.text(t.auth.otpTitle), findsOneWidget);
    expect(find.text(t.auth.otpLabel), findsOneWidget);
    expect(find.text(t.auth.otpVerify), findsOneWidget);
    expect(find.text(t.auth.otpDidNotReceive), findsOneWidget);
    expect(
      find.textContaining(t.auth.otpSubtitleLead, findRichText: true),
      findsWidgets,
    );
    expect(
      find.textContaining('+91 98450 12345', findRichText: true),
      findsWidgets,
    );
  });

  testWidgets('shows the invalid OTP banner', (tester) async {
    final bloc = await _pumpVerification(
      tester,
      repository: _AuthRepository()..failOtp = true,
    );

    await tester.enterText(find.byType(TextField).at(1), '8');
    await tester.enterText(find.byType(TextField).at(2), '4');
    await tester.enterText(find.byType(TextField).at(3), '9');
    await tester.enterText(find.byType(TextField).at(4), '2');
    await tester.enterText(find.byType(TextField).at(5), '1');
    await tester.enterText(find.byType(TextField).at(6), '6');
    await tester.tap(find.text(t.auth.otpVerify));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.auth.invalidOtp), findsOneWidget);
    bloc.close();
  });

  testWidgets('verified OTP shows the account confirmed panel', (tester) async {
    final bloc = await _pumpVerification(tester, repository: _AuthRepository());

    await tester.enterText(find.byType(TextField).at(1), '8');
    await tester.enterText(find.byType(TextField).at(2), '4');
    await tester.enterText(find.byType(TextField).at(3), '9');
    await tester.enterText(find.byType(TextField).at(4), '2');
    await tester.enterText(find.byType(TextField).at(5), '1');
    await tester.enterText(find.byType(TextField).at(6), '6');
    await tester.tap(find.text(t.auth.otpVerify));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.auth.otpVerifiedTitle), findsOneWidget);
    expect(find.text(t.auth.otpContinue), findsOneWidget);
    bloc.close();
  });
}

Future<PhoneVerificationBloc> _pumpVerification(
  WidgetTester tester, {
  required _AuthRepository repository,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final bloc = PhoneVerificationBloc(
    GetPendingRegistrationUseCase(repository),
    VerifyPhoneOtpUseCase(repository),
    ResendPhoneOtpUseCase(repository),
  )..add(const PhoneVerificationStarted());

  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        theme: VenuzaTheme.dark,
        home: BlocProvider.value(
          value: bloc,
          child: const PhoneVerificationView(),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
  return bloc;
}

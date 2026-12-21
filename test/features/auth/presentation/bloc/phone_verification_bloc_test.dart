import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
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
import 'package:venuza/features/auth/presentation/bloc/phone_verification/phone_verification_state.dart';

class _AuthRepository implements AuthRepository {
  bool failOtp = false;
  PendingRegistration? pendingOverride;

  static const pending = PendingRegistration(
    fullName: 'Aarav Mehta',
    email: 'aarav.mehta@venuza.example',
    phone: '98450 12345',
    countryDialCode: '+91',
    password: 'Venuza@2026',
  );

  static const session = AuthSession(
    accessToken: 'token',
    refreshToken: 'refresh',
    user: AuthUser(
      id: '1',
      fullName: 'Aarav Mehta',
      email: 'aarav.mehta@venuza.example',
      phone: '98450 12345',
    ),
  );

  @override
  Future<Result<PendingRegistration?>> pendingRegistration() async =>
      Success(pendingOverride ?? pending);

  @override
  Future<Result<AuthSession>> verifyPhoneOtp({
    required String phone,
    required String otp,
    required String password,
  }) async {
    if (failOtp) {
      return const ResultFailure(UnauthorizedFailure());
    }
    return const Success(session);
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
  }) async => const Success(session);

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
      const Success(session);

  @override
  Future<Result<void>> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async => const Success(null);
}

void main() {
  late _AuthRepository repository;

  setUp(() {
    repository = _AuthRepository();
  });

  PhoneVerificationBloc buildBloc() {
    return PhoneVerificationBloc(
      GetPendingRegistrationUseCase(repository),
      VerifyPhoneOtpUseCase(repository),
      ResendPhoneOtpUseCase(repository),
    );
  }

  blocTest<PhoneVerificationBloc, PhoneVerificationState>(
    'loads the pending phone number',
    build: buildBloc,
    act: (bloc) => bloc.add(const PhoneVerificationStarted()),
    wait: const Duration(milliseconds: 10),
    verify: (bloc) {
      expect(bloc.state.phone, '98450 12345');
      expect(bloc.state.status, PhoneVerificationStatus.ready);
      expect(bloc.state.requiresPassword, isFalse);
      expect(bloc.state.canResend, isFalse);
    },
  );

  blocTest<PhoneVerificationBloc, PhoneVerificationState>(
    'requires password re-entry after relaunch without in-memory secret',
    build: () {
      repository.pendingOverride = const PendingRegistration(
        fullName: 'Aarav Mehta',
        email: 'aarav.mehta@venuza.example',
        phone: '98450 12345',
        countryDialCode: '+91',
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const PhoneVerificationStarted()),
    wait: const Duration(milliseconds: 10),
    verify: (bloc) {
      expect(bloc.state.requiresPassword, isTrue);
      expect(bloc.state.password, isEmpty);
    },
  );

  blocTest<PhoneVerificationBloc, PhoneVerificationState>(
    'verifies a complete OTP',
    build: buildBloc,
    act: (bloc) async {
      bloc.add(const PhoneVerificationStarted());
      await bloc.stream.firstWhere(
        (state) => state.status == PhoneVerificationStatus.ready,
      );
      bloc
        ..add(const PhoneVerificationOtpChanged('123456'))
        ..add(const PhoneVerificationSubmitted());
    },
    verify: (bloc) {
      expect(bloc.state.isVerified, isTrue);
    },
  );

  blocTest<PhoneVerificationBloc, PhoneVerificationState>(
    'keeps the OTP form when verification fails',
    build: () {
      repository.failOtp = true;
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const PhoneVerificationStarted());
      await bloc.stream.firstWhere(
        (state) => state.status == PhoneVerificationStatus.ready,
      );
      bloc
        ..add(const PhoneVerificationOtpChanged('000000'))
        ..add(const PhoneVerificationSubmitted());
    },
    verify: (bloc) {
      expect(bloc.state.hasFailure, isTrue);
      expect(bloc.state.isVerified, isFalse);
    },
  );
}

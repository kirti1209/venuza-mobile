import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/config/env_config.dart';
import 'package:venuza/core/error/exceptions.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:venuza/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:venuza/features/auth/data/data_sources/demo_auth_data_source.dart';
import 'package:venuza/features/auth/data/models/auth_session_model.dart';
import 'package:venuza/features/auth/data/models/auth_user_model.dart';
import 'package:venuza/features/auth/data/models/pending_registration_model.dart';
import 'package:venuza/features/auth/data/pending_registration_secrets.dart';
import 'package:venuza/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:venuza/features/auth/domain/entities/auth_provider.dart';
import 'package:venuza/features/auth/domain/entities/pending_registration.dart';

class _MemoryLocal implements AuthLocalDataSource {
  AuthSessionModel? session;
  PendingRegistrationModel? pending;
  List<Map<String, dynamic>> demoUsers = [];
  Map<String, dynamic>? recovery;

  @override
  Future<void> saveSession(AuthSessionModel value) async => session = value;

  @override
  Future<AuthSessionModel?> readSession() async {
    final value = session;
    if (value == null || !value.isValid) {
      session = null;
      return null;
    }
    return value;
  }

  @override
  Future<void> clearSession() async => session = null;

  @override
  Future<void> savePendingRegistration(PendingRegistrationModel value) async {
    pending = value;
  }

  @override
  Future<PendingRegistrationModel?> readPendingRegistration() async => pending;

  @override
  Future<void> clearPendingRegistration() async => pending = null;

  @override
  Future<void> saveDemoUsers(List<Map<String, dynamic>> users) async {
    demoUsers = users;
  }

  @override
  Future<List<Map<String, dynamic>>> readDemoUsers() async => demoUsers;

  @override
  Future<void> clearDemoUsers() async => demoUsers = [];

  @override
  Future<void> saveRecovery(Map<String, dynamic> value) async =>
      recovery = value;

  @override
  Future<Map<String, dynamic>?> readRecovery() async => recovery;

  @override
  Future<void> clearRecovery() async => recovery = null;

  @override
  Future<void> clearAuthState() async {
    session = null;
    pending = null;
    recovery = null;
    demoUsers = [];
  }
}

class _Remote implements AuthRemoteDataSource {
  bool networkDown = false;
  bool unauthorized = false;
  bool serverError = false;

  static const session = AuthSessionModel(
    accessToken: 'token',
    refreshToken: 'refresh',
    user: AuthUserModel(
      id: '1',
      fullName: 'Aarav Mehta',
      email: 'aarav.mehta@venuza.example',
      phone: '+91 98450 12345',
    ),
  );

  @override
  Future<AuthSessionModel> login({
    required String identifier,
    required String password,
  }) async {
    if (networkDown) {
      throw const NetworkException();
    }
    if (unauthorized) {
      throw const UnauthorizedException();
    }
    if (serverError) {
      throw const ServerException(message: 'boom', statusCode: 500);
    }
    return session;
  }

  @override
  Future<void> register(PendingRegistration registration) async {
    if (networkDown) {
      throw const NetworkException();
    }
  }

  @override
  Future<void> requestPasswordReset({required String identifier}) async {}

  @override
  Future<void> resendPhoneOtp({required String phone}) async {}

  @override
  Future<void> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {}

  @override
  Future<AuthSessionModel> signInWithProvider(AuthProvider provider) async =>
      session;

  @override
  Future<void> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async {}

  @override
  Future<AuthSessionModel> verifyPhoneOtp({
    required String phone,
    required String otp,
  }) async {
    if (networkDown) {
      throw const NetworkException();
    }
    return session;
  }
}

class _Demo implements DemoAuthDataSource {
  _Demo({this.enabled = true});

  final bool enabled;
  int loginCalls = 0;
  int otpCalls = 0;

  @override
  bool get isEnabled => enabled;

  @override
  Future<AuthSessionModel> login({
    required String identifier,
    required String password,
  }) async {
    loginCalls += 1;
    return _Remote.session;
  }

  @override
  Future<void> register(PendingRegistration registration) async {}

  @override
  Future<void> requestPasswordReset({required String identifier}) async {}

  @override
  Future<void> resendPhoneOtp({required String phone}) async {}

  @override
  Future<void> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {}

  @override
  Future<AuthSessionModel> signInWithProvider(AuthProvider provider) async =>
      _Remote.session;

  @override
  Future<void> verifyPasswordResetCode({
    required String identifier,
    required String code,
  }) async {}

  @override
  Future<AuthSessionModel> verifyPhoneOtp({
    required String phone,
    required String otp,
  }) async => _Remote.session;

  @override
  Future<AuthSessionModel> verifyPhoneOtpWithPassword({
    required String phone,
    required String otp,
    required String password,
  }) async {
    otpCalls += 1;
    return _Remote.session;
  }
}

void main() {
  late _Remote remote;
  late _Demo demo;
  late _MemoryLocal local;
  late PendingRegistrationSecrets secrets;
  late AuthRepositoryImpl repository;

  setUp(() {
    EnvConfig.initialize(AppEnvironment.dev);
    remote = _Remote();
    demo = _Demo();
    local = _MemoryLocal();
    secrets = PendingRegistrationSecrets();
    repository = AuthRepositoryImpl(remote, demo, local, secrets);
  });

  tearDown(EnvConfig.resetForTest);

  test('persists the session after a successful remote login', () async {
    final result = await repository.login(
      identifier: 'aarav.mehta@venuza.example',
      password: 'Venuza@2026',
    );

    expect(result.isSuccess, isTrue);
    expect(local.session?.accessToken, 'token');
    expect(demo.loginCalls, 0);
  });

  test('falls back to demo auth only for network failures', () async {
    remote.networkDown = true;

    final result = await repository.login(
      identifier: 'aarav.mehta@venuza.example',
      password: 'Venuza@2026',
    );

    expect(result.isSuccess, isTrue);
    expect(demo.loginCalls, 1);
  });

  test('never falls back to demo on remote 401', () async {
    remote.unauthorized = true;

    final result = await repository.login(
      identifier: 'aarav.mehta@venuza.example',
      password: 'Venuza@2026',
    );

    expect(result.isFailure, isTrue);
    expect(demo.loginCalls, 0);
    result.fold(
      onFailure: (failure) => expect(failure, isA<UnauthorizedFailure>()),
      onSuccess: (_) => fail('expected failure'),
    );
  });

  test('never falls back to demo on server errors', () async {
    remote.serverError = true;

    final result = await repository.login(
      identifier: 'aarav.mehta@venuza.example',
      password: 'Venuza@2026',
    );

    expect(result.isFailure, isTrue);
    expect(demo.loginCalls, 0);
  });

  test('does not fall back when demo is disabled', () async {
    remote.networkDown = true;
    repository = AuthRepositoryImpl(
      remote,
      _Demo(enabled: false),
      local,
      secrets,
    );

    final result = await repository.login(
      identifier: 'aarav.mehta@venuza.example',
      password: 'Venuza@2026',
    );

    expect(result.isFailure, isTrue);
    expect(
      result.fold(onFailure: (f) => f, onSuccess: (_) => null),
      isA<NetworkFailure>(),
    );
  });

  test('does not persist passwords with pending registration', () async {
    final registration = PendingRegistration(
      fullName: 'Aarav Mehta',
      email: 'aarav.mehta@venuza.example',
      phone: '98450 12345',
      countryDialCode: '+91',
      password: 'Venuza@2026',
    );

    final result = await repository.register(registration);
    expect(result.isSuccess, isTrue);
    expect(local.pending?.toJson().containsKey('password'), isFalse);
    expect(local.pending?.toJson().values, isNot(contains('Venuza@2026')));
    expect(secrets.password, 'Venuza@2026');
  });

  test('rejects social sign-in as unsupported', () async {
    final result = await repository.signInWithProvider(AuthProvider.google);
    expect(result.isFailure, isTrue);
    result.fold(
      onFailure: (failure) => expect(failure, isA<UnsupportedFailure>()),
      onSuccess: (_) => fail('expected failure'),
    );
  });

  test(
    'clearAuthState clears session, pending, recovery, and secrets',
    () async {
      local.session = _Remote.session;
      local.pending = const PendingRegistrationModel(
        fullName: 'Aarav',
        email: 'a@venuza.example',
        phone: '9845012345',
        countryDialCode: '+91',
      );
      local.recovery = {'code': '482910'};
      secrets.store('Venuza@2026');

      final result = await repository.clearAuthState();
      expect(result.isSuccess, isTrue);
      expect(local.session, isNull);
      expect(local.pending, isNull);
      expect(local.recovery, isNull);
      expect(secrets.password, isNull);
    },
  );
}

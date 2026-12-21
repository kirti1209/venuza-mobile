import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/config/app_config.dart';
import 'package:venuza/core/config/env_config.dart';
import 'package:venuza/core/error/exceptions.dart';
import 'package:venuza/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:venuza/features/auth/data/data_sources/demo_auth_data_source.dart';
import 'package:venuza/features/auth/data/models/auth_session_model.dart';
import 'package:venuza/features/auth/data/models/pending_registration_model.dart';

class _Local implements AuthLocalDataSource {
  PendingRegistrationModel? pending = const PendingRegistrationModel(
    fullName: 'Aarav Mehta',
    email: 'aarav.mehta@venuza.example',
    phone: '98450 12345',
    countryDialCode: '+91',
  );

  List<Map<String, dynamic>> users = [];

  @override
  Future<void> clearAuthState() async {}

  @override
  Future<void> clearDemoUsers() async => users = [];

  @override
  Future<void> clearPendingRegistration() async => pending = null;

  @override
  Future<void> clearRecovery() async {}

  @override
  Future<void> clearSession() async {}

  @override
  Future<List<Map<String, dynamic>>> readDemoUsers() async => users;

  @override
  Future<PendingRegistrationModel?> readPendingRegistration() async => pending;

  @override
  Future<Map<String, dynamic>?> readRecovery() async => null;

  @override
  Future<AuthSessionModel?> readSession() async => null;

  @override
  Future<void> saveDemoUsers(List<Map<String, dynamic>> value) async {
    users = value;
  }

  @override
  Future<void> savePendingRegistration(
    PendingRegistrationModel registration,
  ) async {
    pending = registration;
  }

  @override
  Future<void> saveRecovery(Map<String, dynamic> recovery) async {}

  @override
  Future<void> saveSession(AuthSessionModel session) async {}
}

void main() {
  late _Local local;
  late DemoAuthDataSourceImpl demo;

  setUp(() {
    EnvConfig.initialize(AppEnvironment.dev);
    local = _Local();
    demo = DemoAuthDataSourceImpl(
      local,
      const AppConfig(apiBaseUrl: 'https://api-dev.venuza.example'),
    );
  });

  tearDown(EnvConfig.resetForTest);

  test(
    'rejects OTP verification when the phone does not match pending',
    () async {
      await expectLater(
        demo.verifyPhoneOtpWithPassword(
          phone: '+91 99999 99999',
          otp: '123456',
          password: 'Venuza@2026',
        ),
        throwsA(isA<UnauthorizedException>()),
      );
    },
  );

  test('accepts OTP when the normalized phone matches pending', () async {
    final session = await demo.verifyPhoneOtpWithPassword(
      phone: '+91 98450 12345',
      otp: '123456',
      password: 'Venuza@2026',
    );
    expect(session.isValid, isTrue);
    expect(local.pending, isNull);
    expect(local.users.any((user) => user.containsKey('password')), isFalse);
  });
}

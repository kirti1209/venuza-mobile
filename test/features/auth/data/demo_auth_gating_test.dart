import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/config/app_config.dart';
import 'package:venuza/core/config/env_config.dart';
import 'package:venuza/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:venuza/features/auth/data/data_sources/demo_auth_data_source.dart';
import 'package:venuza/features/auth/data/models/auth_session_model.dart';
import 'package:venuza/features/auth/data/models/pending_registration_model.dart';

class _Local implements AuthLocalDataSource {
  @override
  Future<void> clearAuthState() async {}

  @override
  Future<void> clearDemoUsers() async {}

  @override
  Future<void> clearPendingRegistration() async {}

  @override
  Future<void> clearRecovery() async {}

  @override
  Future<void> clearSession() async {}

  @override
  Future<List<Map<String, dynamic>>> readDemoUsers() async => const [];

  @override
  Future<PendingRegistrationModel?> readPendingRegistration() async => null;

  @override
  Future<Map<String, dynamic>?> readRecovery() async => null;

  @override
  Future<AuthSessionModel?> readSession() async => null;

  @override
  Future<void> saveDemoUsers(List<Map<String, dynamic>> users) async {}

  @override
  Future<void> savePendingRegistration(
    PendingRegistrationModel registration,
  ) async {}

  @override
  Future<void> saveRecovery(Map<String, dynamic> recovery) async {}

  @override
  Future<void> saveSession(AuthSessionModel session) async {}
}

void main() {
  tearDown(EnvConfig.resetForTest);

  DemoAuthDataSourceImpl build(AppConfig config) {
    return DemoAuthDataSourceImpl(_Local(), config);
  }

  test('demo auth is enabled only for explicit dev + example host', () {
    EnvConfig.initialize(AppEnvironment.dev);
    expect(
      build(
        const AppConfig(apiBaseUrl: 'https://api-dev.venuza.example'),
      ).isEnabled,
      isTrue,
    );
  });

  test('demo auth is disabled for staging even with example hosts', () {
    EnvConfig.initialize(AppEnvironment.staging);
    expect(
      build(
        const AppConfig(apiBaseUrl: 'https://api-staging.venuza.example'),
      ).isEnabled,
      isFalse,
    );
  });

  test('demo auth is disabled for production even with example hosts', () {
    EnvConfig.initialize(AppEnvironment.prod);
    expect(
      build(
        const AppConfig(apiBaseUrl: 'https://api.venuza.example'),
      ).isEnabled,
      isFalse,
    );
  });

  test('demo auth is disabled when environment is missing', () {
    EnvConfig.resetForTest();
    expect(
      build(
        const AppConfig(apiBaseUrl: 'https://api-dev.venuza.example'),
      ).isEnabled,
      isFalse,
    );
  });

  test('demo auth is disabled for non-example hosts in dev', () {
    EnvConfig.initialize(AppEnvironment.dev);
    expect(
      build(
        const AppConfig(apiBaseUrl: 'https://api.dev.venuza.app'),
      ).isEnabled,
      isFalse,
    );
  });
}

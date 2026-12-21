import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/config/app_config.dart';
import 'package:venuza/core/config/env_config.dart';

void main() {
  tearDown(EnvConfig.resetForTest);

  group('EnvConfig.resolve', () {
    test('returns null when value is missing', () {
      expect(EnvConfig.resolve(null), isNull);
      expect(EnvConfig.resolve(''), isNull);
    });

    test('returns null for unrecognized values', () {
      expect(EnvConfig.resolve('local'), isNull);
      expect(EnvConfig.resolve('qa'), isNull);
      expect(EnvConfig.resolve('development'), isNull);
      expect(EnvConfig.resolve('production'), isNull);
    });

    test('selects supported environments', () {
      expect(EnvConfig.resolve('dev'), AppEnvironment.dev);
      expect(EnvConfig.resolve('Dev'), AppEnvironment.dev);
      expect(EnvConfig.resolve('staging'), AppEnvironment.staging);
      expect(EnvConfig.resolve('prod'), AppEnvironment.prod);
    });
  });

  group('EnvConfig.current', () {
    test('throws when the environment is not configured', () {
      EnvConfig.resetForTest();
      expect(() => EnvConfig.current, throwsStateError);
      expect(EnvConfig.isConfigured, isFalse);
      expect(EnvConfig.isDev, isFalse);
    });

    test('uses an explicit initialize override', () {
      EnvConfig.initialize(AppEnvironment.staging);
      expect(EnvConfig.current, AppEnvironment.staging);
      expect(EnvConfig.isStaging, isTrue);
      expect(EnvConfig.isDev, isFalse);
      expect(EnvConfig.enableNetworkLogging, isFalse);
    });
  });

  group('EnvConfig.apiBaseUrlFor', () {
    test('returns a distinct placeholder URL for each environment', () {
      expect(
        EnvConfig.apiBaseUrlFor(AppEnvironment.dev),
        'https://api-dev.venuza.example',
      );
      expect(
        EnvConfig.apiBaseUrlFor(AppEnvironment.staging),
        'https://api-staging.venuza.example',
      );
      expect(
        EnvConfig.apiBaseUrlFor(AppEnvironment.prod),
        'https://api.venuza.example',
      );
    });
  });

  group('AppConfig.fromEnvironment', () {
    test('uses the active environment API base URL', () {
      EnvConfig.initialize(AppEnvironment.dev);
      expect(AppConfig.fromEnvironment().apiBaseUrl, EnvConfig.apiBaseUrl);
    });
  });
}

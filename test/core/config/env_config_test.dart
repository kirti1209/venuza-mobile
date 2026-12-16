import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/config/app_config.dart';
import 'package:venuza/core/config/env_config.dart';

void main() {
  group('EnvConfig.resolve', () {
    test('defaults to dev when value is null', () {
      expect(EnvConfig.resolve(null), AppEnvironment.dev);
    });

    test('defaults to dev when value is empty', () {
      expect(EnvConfig.resolve(''), AppEnvironment.dev);
    });

    test('defaults to dev for unrecognized values', () {
      expect(EnvConfig.resolve('local'), AppEnvironment.dev);
      expect(EnvConfig.resolve('qa'), AppEnvironment.dev);
      expect(EnvConfig.resolve('development'), AppEnvironment.dev);
      expect(EnvConfig.resolve('production'), AppEnvironment.dev);
    });

    test('selects dev', () {
      expect(EnvConfig.resolve('dev'), AppEnvironment.dev);
      expect(EnvConfig.resolve('Dev'), AppEnvironment.dev);
    });

    test('selects staging', () {
      expect(EnvConfig.resolve('staging'), AppEnvironment.staging);
      expect(EnvConfig.resolve('Staging'), AppEnvironment.staging);
    });

    test('selects prod', () {
      expect(EnvConfig.resolve('prod'), AppEnvironment.prod);
      expect(EnvConfig.resolve('Prod'), AppEnvironment.prod);
    });
  });

  group('EnvConfig.current', () {
    test('defaults to dev when APP_ENV is not provided', () {
      expect(EnvConfig.current, AppEnvironment.dev);
      expect(EnvConfig.isDev, isTrue);
      expect(EnvConfig.isStaging, isFalse);
      expect(EnvConfig.isProd, isFalse);
      expect(EnvConfig.enableNetworkLogging, isTrue);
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
      expect(AppConfig.fromEnvironment().apiBaseUrl, EnvConfig.apiBaseUrl);
    });
  });
}

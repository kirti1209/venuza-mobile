/// Describes the active build / runtime environment.
enum AppEnvironment { dev, staging, prod }

/// Single source of truth for the active environment.
///
/// Selected at compile time via `--dart-define=APP_ENV=<value>`, or set by a
/// flavor entry point through [initialize].
/// Supported values: `dev`, `staging`, `prod`.
/// Defaults to [AppEnvironment.dev] when unset or unrecognized.
abstract final class EnvConfig {
  static const String _definedEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  static AppEnvironment? _override;

  /// Pins the active environment for this process.
  ///
  /// Flavor entry points call this before [bootstrap] so the selected
  /// environment does not depend on a matching `--dart-define`.
  static void initialize(AppEnvironment environment) {
    _override = environment;
  }

  /// Active environment derived from a flavor entry point or `APP_ENV`.
  static AppEnvironment get current => _override ?? resolve(_definedEnv);

  static bool get isDev => current == AppEnvironment.dev;

  static bool get isStaging => current == AppEnvironment.staging;

  static bool get isProd => current == AppEnvironment.prod;

  /// Development network logging is enabled only for the `dev` environment.
  static bool get enableNetworkLogging => isDev;

  /// Placeholder API base URL for the active environment.
  static String get apiBaseUrl => apiBaseUrlFor(current);

  /// Resolves a raw environment name to [AppEnvironment].
  ///
  /// Exposed for unit tests; production code should use [current].
  static AppEnvironment resolve(String? value) {
    if (value == null || value.isEmpty) {
      return AppEnvironment.dev;
    }

    switch (value.toLowerCase()) {
      case 'staging':
        return AppEnvironment.staging;
      case 'prod':
        return AppEnvironment.prod;
      case 'dev':
      default:
        return AppEnvironment.dev;
    }
  }

  /// Returns the placeholder API base URL for [environment].
  ///
  /// Replace these values before connecting the app to a real backend.
  static String apiBaseUrlFor(AppEnvironment environment) {
    switch (environment) {
      case AppEnvironment.dev:
        return 'https://api-dev.venuza.example';
      case AppEnvironment.staging:
        return 'https://api-staging.venuza.example';
      case AppEnvironment.prod:
        return 'https://api.venuza.example';
    }
  }
}

/// Describes the active build / runtime environment.
enum AppEnvironment { dev, staging, prod }

/// Single source of truth for the active environment.
///
/// Selected at compile time via `--dart-define=APP_ENV=<value>`, or set by a
/// flavor entry point through [initialize].
/// Supported values: `dev`, `staging`, `prod`.
///
/// Fail-closed: missing or unrecognized values do **not** become `dev`.
/// Demo authentication may only run when the environment is explicitly `dev`.
abstract final class EnvConfig {
  static const String _definedEnv = String.fromEnvironment('APP_ENV');

  static AppEnvironment? _override;

  /// Pins the active environment for this process.
  ///
  /// Flavor entry points call this before [bootstrap] so the selected
  /// environment does not depend on a matching `--dart-define`.
  static void initialize(AppEnvironment environment) {
    _override = environment;
  }

  /// Clears a previous [initialize] override. Intended for unit tests.
  static void resetForTest() {
    _override = null;
  }

  /// Whether a supported environment has been selected.
  static bool get isConfigured => currentOrNull != null;

  /// Active environment, or `null` when missing/unrecognized.
  static AppEnvironment? get currentOrNull => _override ?? resolve(_definedEnv);

  /// Active environment derived from a flavor entry point or `APP_ENV`.
  ///
  /// Throws when the environment has not been explicitly configured.
  static AppEnvironment get current {
    final value = currentOrNull;
    if (value == null) {
      throw StateError(
        'APP_ENV must be explicitly set to dev, staging, or prod '
        '(or use a flavor entry point).',
      );
    }
    return value;
  }

  static bool get isDev => currentOrNull == AppEnvironment.dev;

  static bool get isStaging => currentOrNull == AppEnvironment.staging;

  static bool get isProd => currentOrNull == AppEnvironment.prod;

  /// Development network logging is enabled only for the `dev` environment.
  static bool get enableNetworkLogging => isDev;

  /// Placeholder API base URL for the active environment.
  static String get apiBaseUrl => apiBaseUrlFor(current);

  /// Resolves a raw environment name to [AppEnvironment].
  ///
  /// Returns `null` for missing or unrecognized values (fail closed).
  static AppEnvironment? resolve(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    switch (value.toLowerCase()) {
      case 'dev':
        return AppEnvironment.dev;
      case 'staging':
        return AppEnvironment.staging;
      case 'prod':
        return AppEnvironment.prod;
      default:
        return null;
    }
  }

  /// Returns the placeholder API base URL for [environment].
  ///
  /// These hosts are placeholders until real backend URLs are configured.
  /// Demo authentication must never activate for staging or production, even
  /// while the URL still contains `.example`.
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

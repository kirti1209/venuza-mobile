import '../constants/app_constants.dart';
import 'env_config.dart';

/// Centralized runtime configuration for the Venuza application.
///
/// Registered via [RegisterModule] so constructor defaults are not treated
/// as injectable dependencies.
class AppConfig {
  const AppConfig({
    this.appName = AppConstants.appName,
    this.apiBaseUrl = AppConstants.defaultApiBaseUrl,
    this.connectTimeout = AppConstants.defaultConnectTimeout,
    this.receiveTimeout = AppConstants.defaultReceiveTimeout,
    this.sendTimeout = AppConstants.defaultSendTimeout,
  });

  /// Builds configuration for the active [EnvConfig] environment.
  factory AppConfig.fromEnvironment() {
    return AppConfig(apiBaseUrl: EnvConfig.apiBaseUrl);
  }

  final String appName;
  final String apiBaseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;
}

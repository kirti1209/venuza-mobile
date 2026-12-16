/// Non-UI application constants. User-facing copy lives in slang (`lib/i18n`).
abstract final class AppConstants {
  static const String appName = 'Venuza';

  /// Fallback placeholder used only when [AppConfig] is constructed directly.
  static const String defaultApiBaseUrl = 'https://api.venuza.example';

  static const Duration defaultConnectTimeout = Duration(seconds: 30);
  static const Duration defaultReceiveTimeout = Duration(seconds: 30);
  static const Duration defaultSendTimeout = Duration(seconds: 30);

  /// Logical design reference widths from the handoff.
  static const double designWidthCompact = 390;
  static const double designWidthDefault = 393;
  static const double designHeightCompact = 884;
  static const double designHeightDefault = 852;
}

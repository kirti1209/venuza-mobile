/// Non-UI application constants. User-facing copy lives in slang (`lib/i18n`).
abstract final class AppConstants {
  static const String appName = 'Venuza';

  /// Design-freeze display version shown on the splash screen.
  static const String designVersion = '2.4.0';

  /// Fallback placeholder used only when [AppConfig] is constructed directly.
  static const String defaultApiBaseUrl = 'https://api.venuza.example';

  static const Duration defaultConnectTimeout = Duration(seconds: 30);
  static const Duration defaultReceiveTimeout = Duration(seconds: 30);
  static const Duration defaultSendTimeout = Duration(seconds: 30);

  /// Minimum time the splash remains visible while startup work completes.
  static const Duration splashInitializationDuration = Duration(
    milliseconds: 1200,
  );

  /// Launcher artwork crop that isolates the app-icon face from its outer canvas.
  static const double launcherIconCropLeftFraction = 116 / 1024;
  static const double launcherIconCropTopFraction = 124 / 1024;
  static const double launcherIconCropSizeFraction = 792 / 1024;

  /// Secure-storage key for the completed onboarding flag.
  static const String onboardingCompletedKey = 'onboarding_completed';

  /// How long each onboarding page stays visible before auto-advancing.
  static const Duration onboardingAutoSwipeDuration = Duration(seconds: 4);

  /// Logical design reference widths from the handoff.
  static const double designWidthCompact = 390;
  static const double designWidthDefault = 393;
  static const double designHeightCompact = 884;
  static const double designHeightDefault = 852;
}

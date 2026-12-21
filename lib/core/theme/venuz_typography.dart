import 'package:flutter/material.dart';

/// Venuza typography tokens from the design freeze (`v2.4.0`).
///
/// Temporarily uses Flutter's default system font family until brand fonts
/// are bundled. Size, weight, height, letter spacing, and font features are
/// unchanged from the handoff tokens.
abstract final class VenuzaTypography {
  static TextStyle _token({
    required double size,
    required FontWeight weight,
    required double height,
    double letterSpacing = 0,
    List<FontFeature>? fontFeatures,
  }) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      height: height / size,
      letterSpacing: letterSpacing,
      fontFeatures: fontFeatures,
    );
  }

  // Display / headlines
  static TextStyle get displayLg => _token(
    size: 40,
    weight: FontWeight.w700,
    height: 44,
    letterSpacing: -0.75,
  );

  static TextStyle get displayLgMobile => _token(
    size: 28,
    weight: FontWeight.w700,
    height: 34,
    letterSpacing: -0.5,
  );

  static TextStyle get headlineLgMobile => _token(
    size: 24,
    weight: FontWeight.w600,
    height: 30,
    letterSpacing: -0.25,
  );

  static TextStyle get headlineMd => _token(
    size: 20,
    weight: FontWeight.w600,
    height: 26,
    letterSpacing: -0.2,
  );

  static TextStyle get titleLg => _token(
    size: 18,
    weight: FontWeight.w600,
    height: 24,
    letterSpacing: -0.1,
  );

  static TextStyle get titleMd =>
      _token(size: 16, weight: FontWeight.w600, height: 22);

  // Body
  static const FontWeight medium = FontWeight.w500;

  static TextStyle get bodyLg =>
      _token(size: 16, weight: FontWeight.w400, height: 24);

  static TextStyle get bodyMd =>
      _token(size: 14, weight: FontWeight.w400, height: 20);

  static TextStyle get bodySm =>
      _token(size: 12, weight: FontWeight.w400, height: 16, letterSpacing: 0.1);

  // Labels
  static TextStyle get labelLg =>
      _token(size: 14, weight: FontWeight.w600, height: 20, letterSpacing: 0.1);

  static TextStyle get labelMd => _token(
    size: 12,
    weight: FontWeight.w600,
    height: 16,
    letterSpacing: 0.25,
  );

  static TextStyle get labelSm =>
      _token(size: 11, weight: FontWeight.w600, height: 14, letterSpacing: 0.4);

  /// Splash loading label tracking from the splash reference (`tracking-wider`).
  static const double splashLoadingTracking = 0.55;

  /// Uppercase eyebrow tracking from the auth reference (`tracking-wider`).
  static const double authEyebrowTracking = 0.8;

  /// Recovery-code tracking from the forgot-password reference.
  static const double authRecoveryTracking = 4;

  // Mono
  static TextStyle get monoMd => _token(
    size: 14,
    weight: FontWeight.w500,
    height: 20,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  static TextStyle get monoSm => _token(
    size: 12,
    weight: FontWeight.w500,
    height: 16,
    letterSpacing: 0.1,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  /// Maps Venuza tokens onto Material [TextTheme] roles.
  static TextTheme get textTheme {
    return TextTheme(
      displayLarge: displayLgMobile,
      displayMedium: displayLgMobile,
      displaySmall: headlineLgMobile,
      headlineLarge: headlineLgMobile,
      headlineMedium: headlineMd,
      headlineSmall: titleLg,
      titleLarge: titleLg,
      titleMedium: titleMd,
      titleSmall: labelLg,
      bodyLarge: bodyLg,
      bodyMedium: bodyMd,
      bodySmall: bodySm,
      labelLarge: labelLg,
      labelMedium: labelMd,
      labelSmall: labelSm,
    );
  }
}

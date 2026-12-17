import 'package:flutter/material.dart';

/// Exact Venuza design-freeze color tokens (`v2.4.0`).
///
/// Dark-first palette. Never use pure `#000000` for backgrounds.
abstract final class VenuzaColors {
  // Surfaces
  static const Color background = Color(0xFF111319);
  static const Color surface = Color(0xFF111319);
  static const Color surfaceDim = Color(0xFF0C0E14);
  static const Color surfaceContainerLowest = Color(0xFF0C0E14);
  static const Color surfaceContainerLow = Color(0xFF191B21);
  static const Color surfaceContainer = Color(0xFF1D1F26);
  static const Color surfaceContainerHigh = Color(0xFF282A30);
  static const Color surfaceContainerHighest = Color(0xFF33353B);

  // Content
  static const Color onSurface = Color(0xFFE2E2EA);
  static const Color onBackground = Color(0xFFE2E2EA);
  static const Color onSurfaceVariant = Color(0xFFC5C6CE);
  static const Color outline = Color(0xFF9C8F7D);
  static const Color outlineVariant = Color(0xFF2E3037);

  // Brand — Burnished Champagne Gold
  static const Color primary = Color(0xFFF7BF59);
  static const Color onPrimary = Color(0xFF422C00);
  static const Color primaryContainer = Color(0xFFD9A441);

  // Brand — Verdigris Teal
  static const Color secondary = Color(0xFF66D8D2);
  static const Color onSecondary = Color(0xFF003735);

  // Accents
  static const Color tertiary = Color(0xFFA7CAFF);
  static const Color onTertiary = Color(0xFF002E69);

  // Error / destructive
  static const Color error = Color(0xFFFFB3B0);
  static const Color onError = Color(0xFF68000F);
  static const Color errorContainer = Color(0xFF92011A);
  static const Color onErrorContainer = Color(0xFFFFDAD8);

  // Seat & status semantics
  static const Color available = Color(0xFF4AE176);
  static const Color availableContainer = Color(0xFF005321);
  static const Color onAvailableContainer = Color(0xFF6BFF8F);
  static const Color reserved = Color(0xFFFFB95F);
  static const Color occupied = Color(0xFFA2C9FF);
  static const Color premium = Color(0xFFDDB7FF);
  static const Color unavailable = Color(0xFF45464D);
  static const Color onUnavailable = Color(0xFFB3B3BB);

  // Shell / chrome
  static const Color bottomNavBackground = Color(0xF2191B21); // #191B21 @ 95%
  static const Color scrim = Color(0xB3000000); // #000000 @ 70%
  static const Color notificationDot = primary;

  // Splash reference translucency
  static const double splashRingOuterOpacity = 0.40;
  static const double splashRingInnerOpacity = 0.25;
  static const double splashLogoBorderOpacity = 0.40;
  static const double splashGlowOpacity = 0.10;
  static const double onboardingProgressInactiveOpacity = 0.35;

  static Color get splashRingOuter =>
      outlineVariant.withValues(alpha: splashRingOuterOpacity);

  static Color get splashRingInner =>
      secondary.withValues(alpha: splashRingInnerOpacity);

  static Color get splashLogoBorder =>
      primary.withValues(alpha: splashLogoBorderOpacity);

  static Color get splashGlowPrimary =>
      primary.withValues(alpha: splashGlowOpacity);

  static Color get splashGlowSecondary =>
      secondary.withValues(alpha: splashGlowOpacity);

  static Color get transparent => background.withValues(alpha: 0);

  static Color get splashGlowClear => transparent;

  static Color get onboardingProgressInactive =>
      primary.withValues(alpha: onboardingProgressInactiveOpacity);

  /// Material 3 [ColorScheme] for the dark-first Venuza theme.
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimary,
    secondary: secondary,
    onSecondary: onSecondary,
    secondaryContainer: Color(0xFF004F4C),
    onSecondaryContainer: secondary,
    tertiary: tertiary,
    onTertiary: onTertiary,
    tertiaryContainer: Color(0xFF004493),
    onTertiaryContainer: tertiary,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: surface,
    onSurface: onSurface,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    shadow: Color(0xFF000000),
    scrim: scrim,
    inverseSurface: onSurface,
    onInverseSurface: surface,
    inversePrimary: primaryContainer,
    surfaceDim: surfaceDim,
    surfaceBright: surfaceContainerHighest,
    surfaceContainerLowest: surfaceContainerLowest,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
  );
}

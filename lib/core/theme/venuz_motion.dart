import 'package:flutter/animation.dart';

/// Motion tokens from the design freeze (`v2.4.0`).
abstract final class VenuzaMotion {
  static const Duration stateChange = Duration(milliseconds: 120);
  static const Duration surfaceEnter = Duration(milliseconds: 260);
  static const Duration surfaceExit = Duration(milliseconds: 180);

  static const Curve stateChangeCurve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve surfaceEnterCurve = Cubic(0.16, 1.0, 0.3, 1.0);
  static const Curve surfaceExitCurve = Cubic(0.3, 0.0, 1.0, 1.0);

  /// Interactive press scale for buttons.
  static const double pressScale = 0.95;

  /// Splash emblem pulse from the design reference.
  static const Duration splashPulse = Duration(milliseconds: 2800);
  static const double splashPulseScale = 1.035;
  static const double splashPulseMinOpacity = 0.92;
}

import 'package:flutter/material.dart';

import 'venuz_theme.dart';

/// Back-compat entry point — prefer [VenuzaTheme] for new code.
abstract final class AppTheme {
  static ThemeData get light => VenuzaTheme.light;

  static ThemeData get dark => VenuzaTheme.dark;
}

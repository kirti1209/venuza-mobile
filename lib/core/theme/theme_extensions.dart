import 'package:flutter/material.dart';

import 'venuz_seat_colors.dart';

extension VenuzaThemeContext on BuildContext {
  VenuzaSeatColors get seatColors =>
      Theme.of(this).extension<VenuzaSeatColors>() ?? VenuzaSeatColors.dark;
}

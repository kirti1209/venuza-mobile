import 'package:flutter/painting.dart';

/// Corner radii from the design freeze (`v2.4.0`).
abstract final class VenuzaRadii {
  static const double sm = 6;

  /// Design-token `DEFAULT` radius (10dp).
  static const double base = 10;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double full = 9999;

  static const BorderRadius borderSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius borderBase = BorderRadius.all(
    Radius.circular(base),
  );
  static const BorderRadius borderMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius borderLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius borderXl = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius borderFull = BorderRadius.all(
    Radius.circular(full),
  );

  /// Bottom sheets / modals — top corners only.
  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
}

/// Spacing scale on a 4dp / 8dp grid (design freeze `v2.4.0`).
abstract final class VenuzaSpacing {
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterLg = 16;
  static const double gutterXl = 24;
  static const double section = 32;
  static const double pageMargin = 16;

  /// Reserved scroll padding above the 5-tab bottom navigation.
  static const double bottomNavContentInset = 96;

  /// Sticky top header vertical padding.
  static const double headerVertical = 12;

  /// Bottom nav horizontal / vertical padding (before safe area).
  static const double bottomNavHorizontal = 8;
  static const double bottomNavVertical = 8;
}

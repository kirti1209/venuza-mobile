import 'package:flutter/material.dart';

import 'venuz_colors.dart';

/// Seat / status semantic colors exposed via [ThemeExtension].
@immutable
class VenuzaSeatColors extends ThemeExtension<VenuzaSeatColors> {
  const VenuzaSeatColors({
    required this.available,
    required this.availableContainer,
    required this.onAvailableContainer,
    required this.reserved,
    required this.occupied,
    required this.premium,
    required this.unavailable,
    required this.onUnavailable,
  });

  final Color available;
  final Color availableContainer;
  final Color onAvailableContainer;
  final Color reserved;
  final Color occupied;
  final Color premium;
  final Color unavailable;
  final Color onUnavailable;

  static const VenuzaSeatColors dark = VenuzaSeatColors(
    available: VenuzaColors.available,
    availableContainer: VenuzaColors.availableContainer,
    onAvailableContainer: VenuzaColors.onAvailableContainer,
    reserved: VenuzaColors.reserved,
    occupied: VenuzaColors.occupied,
    premium: VenuzaColors.premium,
    unavailable: VenuzaColors.unavailable,
    onUnavailable: VenuzaColors.onUnavailable,
  );

  @override
  VenuzaSeatColors copyWith({
    Color? available,
    Color? availableContainer,
    Color? onAvailableContainer,
    Color? reserved,
    Color? occupied,
    Color? premium,
    Color? unavailable,
    Color? onUnavailable,
  }) {
    return VenuzaSeatColors(
      available: available ?? this.available,
      availableContainer: availableContainer ?? this.availableContainer,
      onAvailableContainer: onAvailableContainer ?? this.onAvailableContainer,
      reserved: reserved ?? this.reserved,
      occupied: occupied ?? this.occupied,
      premium: premium ?? this.premium,
      unavailable: unavailable ?? this.unavailable,
      onUnavailable: onUnavailable ?? this.onUnavailable,
    );
  }

  @override
  VenuzaSeatColors lerp(ThemeExtension<VenuzaSeatColors>? other, double t) {
    if (other is! VenuzaSeatColors) {
      return this;
    }

    return VenuzaSeatColors(
      available: Color.lerp(available, other.available, t)!,
      availableContainer: Color.lerp(
        availableContainer,
        other.availableContainer,
        t,
      )!,
      onAvailableContainer: Color.lerp(
        onAvailableContainer,
        other.onAvailableContainer,
        t,
      )!,
      reserved: Color.lerp(reserved, other.reserved, t)!,
      occupied: Color.lerp(occupied, other.occupied, t)!,
      premium: Color.lerp(premium, other.premium, t)!,
      unavailable: Color.lerp(unavailable, other.unavailable, t)!,
      onUnavailable: Color.lerp(onUnavailable, other.onUnavailable, t)!,
    );
  }
}

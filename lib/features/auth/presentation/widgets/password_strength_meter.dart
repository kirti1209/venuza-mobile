import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../../domain/entities/password_strength.dart';

/// Three-bar password strength meter from the registration reference.
class PasswordStrengthMeter extends StatelessWidget {
  const PasswordStrengthMeter({super.key, required this.strength});

  final PasswordStrength strength;

  @override
  Widget build(BuildContext context) {
    if (strength == PasswordStrength.empty) {
      return const SizedBox.shrink();
    }

    final filled = switch (strength) {
      PasswordStrength.empty => 0,
      PasswordStrength.weak => 1,
      PasswordStrength.medium => 2,
      PasswordStrength.strong => 3,
    };
    final color = switch (strength) {
      PasswordStrength.strong => VenuzaColors.available,
      PasswordStrength.medium => VenuzaColors.reserved,
      _ => VenuzaColors.error,
    };
    final label = switch (strength) {
      PasswordStrength.strong => t.auth.passwordStrong,
      PasswordStrength.medium => t.auth.passwordMedium,
      _ => t.auth.passwordWeak,
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(VenuzaSpacing.gutterSm),
      decoration: BoxDecoration(
        color: VenuzaColors.surfaceContainer,
        borderRadius: VenuzaRadii.borderMd,
        border: Border.all(
          color: VenuzaColors.outlineVariant,
          width: VenuzaSpacing.hairline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) const SizedBox(width: VenuzaSpacing.gutterXs),
                Expanded(
                  child: Container(
                    height: VenuzaSpacing.authStrengthBarHeight,
                    decoration: BoxDecoration(
                      color: i < filled
                          ? color
                          : VenuzaColors.surfaceContainerHighest,
                      borderRadius: VenuzaRadii.borderFull,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: VenuzaSpacing.gutterXs),
          Row(
            children: [
              Icon(
                strength == PasswordStrength.strong
                    ? Icons.check_circle
                    : Icons.info_outline,
                size: VenuzaSpacing.gutterMd,
                color: color,
              ),
              const SizedBox(width: VenuzaSpacing.gutterXs),
              Expanded(
                child: Text(
                  label,
                  style: VenuzaTypography.labelSm.copyWith(color: color),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

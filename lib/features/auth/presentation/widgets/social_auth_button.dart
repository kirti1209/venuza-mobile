import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';

/// Secondary social sign-in button.
class SocialAuthButton extends StatelessWidget {
  const SocialAuthButton({
    super.key,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: VenuzaSpacing.authButtonHeight,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: VenuzaColors.surfaceContainerLow,
          foregroundColor: VenuzaColors.onSurface,
          side: const BorderSide(color: VenuzaColors.outlineVariant),
          shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderMd),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: VenuzaSpacing.authIcon, color: iconColor),
            const SizedBox(width: VenuzaSpacing.gutterSm),
            Text(
              label,
              style: VenuzaTypography.labelMd.copyWith(
                color: VenuzaColors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

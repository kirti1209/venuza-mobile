import 'package:flutter/material.dart';

import '../../theme/venuz_colors.dart';
import '../../theme/venuz_radii.dart';
import '../../theme/venuz_spacing.dart';
import '../../theme/venuz_typography.dart';

/// Full-width primary action used on authentication screens.
class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;

  bool get _isTrailingIcon =>
      icon == Icons.arrow_forward ||
      icon == Icons.verified ||
      icon == Icons.check;

  bool get _isLeadingIcon => icon != null && !_isTrailingIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: VenuzaSpacing.authButtonHeight,
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: VenuzaColors.primary,
          foregroundColor: VenuzaColors.onPrimary,
          disabledBackgroundColor: VenuzaColors.unavailable,
          disabledForegroundColor: VenuzaColors.onUnavailable,
          textStyle: VenuzaTypography.labelLg,
          shape: RoundedRectangleBorder(borderRadius: VenuzaRadii.borderMd),
        ),
        child: loading
            ? const SizedBox(
                width: VenuzaSpacing.authIcon,
                height: VenuzaSpacing.authIcon,
                child: CircularProgressIndicator(
                  strokeWidth: VenuzaSpacing.hairline * 2,
                  color: VenuzaColors.onPrimary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_isLeadingIcon) ...[
                    Icon(icon, size: VenuzaSpacing.authIcon),
                    const SizedBox(width: VenuzaSpacing.gutterSm),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (_isTrailingIcon) ...[
                    const SizedBox(width: VenuzaSpacing.gutterSm),
                    Icon(icon, size: VenuzaSpacing.authIcon),
                  ],
                ],
              ),
      ),
    );
  }
}

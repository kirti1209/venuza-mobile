import 'package:flutter/material.dart';

import '../../theme/venuz_colors.dart';
import '../../theme/venuz_radii.dart';
import '../../theme/venuz_spacing.dart';
import '../../theme/venuz_typography.dart';

/// Inline error banner matching the login and OTP references.
class AuthErrorBanner extends StatelessWidget {
  const AuthErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(VenuzaSpacing.gutterMd),
        decoration: BoxDecoration(
          color: VenuzaColors.errorContainer,
          borderRadius: VenuzaRadii.borderLg,
          border: Border.all(
            color: VenuzaColors.authErrorBorder,
            width: VenuzaSpacing.hairline,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.error,
              size: VenuzaSpacing.authIcon,
              color: VenuzaColors.onErrorContainer,
            ),
            const SizedBox(width: VenuzaSpacing.gutterSm),
            Expanded(
              child: Text(
                message,
                style: VenuzaTypography.bodySm.copyWith(
                  color: VenuzaColors.onErrorContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

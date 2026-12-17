import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';

/// Venue category pills shown under the splash tagline.
class SplashVenuePills extends StatelessWidget {
  const SplashVenuePills({super.key});

  @override
  Widget build(BuildContext context) {
    final labels = [
      t.splash.venueStadiums,
      t.splash.venueConcerts,
      t.splash.venueCinema,
      t.splash.venueStage,
    ];

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: VenuzaSpacing.splashPillMaxWidth,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: VenuzaSpacing.gutterXs,
        runSpacing: VenuzaSpacing.gutterXs,
        children: [
          for (final label in labels)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: VenuzaSpacing.gutterSm,
                vertical: VenuzaSpacing.gutterXs,
              ),
              decoration: BoxDecoration(
                color: VenuzaColors.surfaceContainerLow,
                borderRadius: VenuzaRadii.borderFull,
                border: Border.all(
                  color: VenuzaColors.outlineVariant,
                  width: VenuzaSpacing.hairline,
                ),
              ),
              child: Text(
                label,
                style: VenuzaTypography.labelSm.copyWith(
                  color: VenuzaColors.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

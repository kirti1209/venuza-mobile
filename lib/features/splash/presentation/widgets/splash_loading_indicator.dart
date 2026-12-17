import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';

/// Gold progress bar and loading label from the splash reference.
class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: t.splash.loadingSemantics,
      value: t.splash.loadingLabel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: VenuzaSpacing.splashProgressWidth,
            height: VenuzaSpacing.splashProgressHeight,
            child: ClipRRect(
              borderRadius: VenuzaRadii.borderFull,
              child: ColoredBox(
                color: VenuzaColors.surfaceContainerHigh,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: VenuzaSpacing.splashProgressFill,
                    heightFactor: 1,
                    child: const ColoredBox(color: VenuzaColors.primary),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: VenuzaSpacing.gutterSm),
          Text(
            t.splash.loadingLabel,
            style: VenuzaTypography.labelSm.copyWith(
              color: VenuzaColors.onSurfaceVariant,
              letterSpacing: VenuzaTypography.splashLoadingTracking,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

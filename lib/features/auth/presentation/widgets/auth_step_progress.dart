import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';

/// Two-segment registration progress from the design reference.
class AuthStepProgress extends StatelessWidget {
  const AuthStepProgress({
    super.key,
    required this.currentStep,
    this.totalSteps = 2,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < totalSteps; i++) ...[
          if (i > 0) const SizedBox(width: VenuzaSpacing.gutterXs),
          Expanded(
            child: Container(
              height: VenuzaSpacing.authProgressHeight,
              decoration: BoxDecoration(
                color: i < currentStep
                    ? VenuzaColors.primary
                    : VenuzaColors.surfaceContainerHighest,
                borderRadius: VenuzaRadii.borderFull,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

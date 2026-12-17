import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../models/onboarding_step.dart';

/// Sightline-style preview card used on each onboarding page.
class OnboardingPreviewCard extends StatelessWidget {
  const OnboardingPreviewCard({
    super.key,
    required this.step,
    required this.height,
  });

  final OnboardingStep step;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: step.badge,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(
          painter: const _CornerBracketPainter(),
          child: Padding(
            padding: const EdgeInsets.all(VenuzaSpacing.gutterSm),
            child: ClipRRect(
              borderRadius: VenuzaRadii.borderLg,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    step.imagePath,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    filterQuality: FilterQuality.high,
                    excludeFromSemantics: true,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          VenuzaColors.scrim,
                          VenuzaColors.transparent,
                          VenuzaColors.scrim,
                        ],
                        stops: const [
                          0,
                          VenuzaSpacing.onboardingScrimMidStop,
                          1,
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(VenuzaSpacing.gutterMd),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: _PreviewBadge(
                                label: step.badge,
                                foreground: VenuzaColors.secondary,
                              ),
                            ),
                            const SizedBox(width: VenuzaSpacing.gutterSm),
                            Flexible(
                              child: Text(
                                step.status,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.end,
                                style: VenuzaTypography.labelSm.copyWith(
                                  color: VenuzaColors.available,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: VenuzaColors.scrim,
                            borderRadius: VenuzaRadii.borderMd,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: VenuzaSpacing.gutterMd,
                              vertical: VenuzaSpacing.gutterSm,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _Stat(
                                    label: step.stat1Label,
                                    value: step.stat1Value,
                                  ),
                                ),
                                Expanded(
                                  child: _Stat(
                                    label: step.stat2Label,
                                    value: step.stat2Value,
                                    valueColor: VenuzaColors.primary,
                                  ),
                                ),
                                Expanded(
                                  child: _Stat(
                                    label: step.stat3Label,
                                    value: step.stat3Value,
                                    valueColor: VenuzaColors.secondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PreviewBadge extends StatelessWidget {
  const _PreviewBadge({required this.label, required this.foreground});

  final String label;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: VenuzaSpacing.gutterSm,
        vertical: VenuzaSpacing.gutterXs,
      ),
      decoration: BoxDecoration(
        color: VenuzaColors.scrim,
        borderRadius: VenuzaRadii.borderFull,
        border: Border.all(
          color: VenuzaColors.secondary,
          width: VenuzaSpacing.hairline,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.visibility_outlined,
            size: VenuzaSpacing.gutterMd,
            color: foreground,
          ),
          const SizedBox(width: VenuzaSpacing.gutterXs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VenuzaTypography.labelSm.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    this.valueColor = VenuzaColors.onSurface,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: VenuzaTypography.labelSm.copyWith(
            color: VenuzaColors.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: VenuzaTypography.labelMd.copyWith(color: valueColor),
        ),
      ],
    );
  }
}

class _CornerBracketPainter extends CustomPainter {
  const _CornerBracketPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = VenuzaColors.secondary
      ..strokeWidth = VenuzaSpacing.onboardingCornerStroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const inset = VenuzaSpacing.onboardingBracketInset;
    const arm = VenuzaSpacing.onboardingCorner;
    const radius = VenuzaSpacing.onboardingCornerRadius;

    void corner(double x, double y, double dx, double dy) {
      final path = Path()
        ..moveTo(x + (dx * arm), y)
        ..lineTo(x + (dx * radius), y)
        ..quadraticBezierTo(x, y, x, y + (dy * radius))
        ..lineTo(x, y + (dy * arm));
      canvas.drawPath(path, paint);
    }

    corner(inset, inset, 1, 1);
    corner(size.width - inset, inset, -1, 1);
    corner(inset, size.height - inset, 1, -1);
    corner(size.width - inset, size.height - inset, -1, -1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

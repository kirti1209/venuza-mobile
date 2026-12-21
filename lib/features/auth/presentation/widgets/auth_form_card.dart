import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';

/// Elevated form card used on authentication screens.
class AuthFormCard extends StatelessWidget {
  const AuthFormCard({
    super.key,
    required this.child,
    this.padding = VenuzaSpacing.gutterLg,
  });

  final Widget child;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: VenuzaColors.surfaceContainerLow,
        borderRadius: VenuzaRadii.borderXl,
        border: Border.all(
          color: VenuzaColors.outlineVariant,
          width: VenuzaSpacing.hairline,
        ),
      ),
      child: child,
    );
  }
}

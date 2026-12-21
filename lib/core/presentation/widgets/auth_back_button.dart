import 'package:flutter/material.dart';

import '../../theme/venuz_colors.dart';
import '../../theme/venuz_spacing.dart';

/// Circular back control used across authentication screens.
class AuthBackButton extends StatelessWidget {
  const AuthBackButton({
    super.key,
    required this.onPressed,
    required this.semanticsLabel,
  });

  final VoidCallback onPressed;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticsLabel,
      child: SizedBox(
        width: VenuzaSpacing.minTapTarget,
        height: VenuzaSpacing.minTapTarget,
        child: Center(
          child: Material(
            color: VenuzaColors.surfaceContainerHigh,
            shape: CircleBorder(
              side: BorderSide(
                color: VenuzaColors.outlineVariant,
                width: VenuzaSpacing.hairline,
              ),
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: const SizedBox(
                width: VenuzaSpacing.authBackButton,
                height: VenuzaSpacing.authBackButton,
                child: Icon(
                  Icons.arrow_back,
                  size: VenuzaSpacing.authIcon,
                  color: VenuzaColors.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

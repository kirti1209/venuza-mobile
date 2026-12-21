import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/venuz_colors.dart';
import '../../theme/venuz_spacing.dart';

/// Dark auth shell with the reference ambient glows.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.child,
    this.primaryGlow = true,
    this.secondaryGlow = false,
    this.glowWidth = VenuzaSpacing.authGlowPrimaryWidth,
    this.glowHeight = VenuzaSpacing.authGlowPrimaryHeight,
  });

  final Widget child;
  final bool primaryGlow;
  final bool secondaryGlow;
  final double glowWidth;
  final double glowHeight;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: VenuzaColors.background,
        body: Stack(
          children: [
            IgnorePointer(
              child: Stack(
                children: [
                  if (primaryGlow)
                    Positioned(
                      top: -VenuzaSpacing.authGlowOffset,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: _GlowOrb(
                          width: glowWidth,
                          height: glowHeight,
                          color: VenuzaColors.authGlowPrimary,
                        ),
                      ),
                    ),
                  if (secondaryGlow && !primaryGlow)
                    Positioned(
                      top: -VenuzaSpacing.authGlowOffset,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: _GlowOrb(
                          width: glowWidth,
                          height: glowHeight,
                          color: VenuzaColors.authGlowSecondary,
                        ),
                      ),
                    ),
                  if (secondaryGlow && primaryGlow)
                    Align(
                      alignment: Alignment.bottomRight,
                      child: _GlowOrb(
                        width: VenuzaSpacing.authGlowSecondary,
                        height: VenuzaSpacing.authGlowSecondary,
                        color: VenuzaColors.authGlowSecondary,
                      ),
                    ),
                ],
              ),
            ),
            SafeArea(child: child),
          ],
        ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            VenuzaSpacing.authGlowPrimaryWidth,
          ),
          gradient: RadialGradient(colors: [color, VenuzaColors.transparent]),
        ),
      ),
    );
  }
}

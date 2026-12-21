import 'package:flutter/material.dart';

import '../../../../core/constants/asset_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import 'auth_brand_mark.dart';

/// Atmospheric login hero strip from the authentication reference.
class LoginHeroCard extends StatelessWidget {
  const LoginHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: VenuzaRadii.borderXl,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: VenuzaColors.surfaceContainerLow,
          borderRadius: VenuzaRadii.borderXl,
          border: Border.all(
            color: VenuzaColors.outlineVariant,
            width: VenuzaSpacing.hairline,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: VenuzaColors.authHeroImageOpacity,
                child: Image.asset(
                  AssetPaths.loginHeroVenue,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      VenuzaColors.authHeroScrimStart,
                      VenuzaColors.authHeroScrimMid,
                      VenuzaColors.authHeroScrimEnd,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(VenuzaSpacing.gutterMd),
              child: Row(
                children: [
                  Container(
                    width: VenuzaSpacing.authHeroLogo,
                    height: VenuzaSpacing.authHeroLogo,
                    decoration: BoxDecoration(
                      color: VenuzaColors.authLogoFill,
                      borderRadius: VenuzaRadii.borderLg,
                      border: Border.all(
                        color: VenuzaColors.authLogoBorder,
                        width: VenuzaSpacing.hairline,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const AuthBrandMark(
                      size: VenuzaSpacing.authHeroLogoIcon,
                    ),
                  ),
                  const SizedBox(width: VenuzaSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.auth.passAccess,
                          style: VenuzaTypography.labelSm.copyWith(
                            color: VenuzaColors.secondary,
                            letterSpacing: VenuzaTypography.authEyebrowTracking,
                          ),
                        ),
                        Text(
                          t.auth.loginTitle,
                          style: VenuzaTypography.headlineLgMobile.copyWith(
                            color: VenuzaColors.onSurface,
                          ),
                        ),
                        Text(
                          t.auth.loginSubtitle,
                          style: VenuzaTypography.bodySm.copyWith(
                            color: VenuzaColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

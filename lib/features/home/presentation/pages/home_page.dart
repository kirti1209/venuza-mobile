import 'package:flutter/material.dart';

import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';

/// Minimal home placeholder used to validate the application foundation.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(t.app.name)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(VenuzaSpacing.gutterXl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                t.app.tagline,
                style: VenuzaTypography.bodySm.copyWith(
                  color: colorScheme.outline,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: VenuzaSpacing.gutterMd),
              Text(
                t.home.welcome(name: t.app.name),
                style: VenuzaTypography.headlineLgMobile.copyWith(
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: VenuzaSpacing.gutterMd),
              Text(
                t.home.foundationReady,
                style: VenuzaTypography.bodyLg.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

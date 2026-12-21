import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/domain/use_cases/logout_use_case.dart';

/// Minimal home placeholder used to validate the application foundation.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.app.name),
        actions: [
          TextButton(
            onPressed: () async {
              final result = await getIt<LogoutUseCase>()();
              if (!context.mounted) {
                return;
              }
              if (result.isSuccess) {
                context.go(RoutePaths.login);
              } else {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(t.common.errorGeneric)));
              }
            },
            child: Text(t.home.logout),
          ),
        ],
      ),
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

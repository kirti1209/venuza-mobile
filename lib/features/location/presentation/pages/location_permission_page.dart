import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/presentation/widgets/auth_back_button.dart';
import '../../../../core/presentation/widgets/auth_error_banner.dart';
import '../../../../core/presentation/widgets/auth_primary_button.dart';
import '../../../../core/presentation/widgets/auth_scaffold.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/domain/use_cases/logout_use_case.dart';
import '../../domain/entities/venue_city.dart';
import '../bloc/location_permission_bloc.dart';
import '../bloc/location_permission_event.dart';
import '../bloc/location_permission_state.dart';

/// Post-auth location permission and city selection.
class LocationPermissionPage extends StatelessWidget {
  const LocationPermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<LocationPermissionBloc>()
            ..add(const LocationPermissionStarted()),
      child: const LocationPermissionView(),
    );
  }
}

/// Location permission layout. Permission and persistence stay in the BLoC.
class LocationPermissionView extends StatelessWidget {
  const LocationPermissionView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LocationPermissionBloc, LocationPermissionState>(
      listenWhen: (previous, current) =>
          previous.status != current.status && current.isCompleted,
      listener: (context, state) {
        context.go(RoutePaths.home);
      },
      builder: (context, state) {
        return AuthScaffold(
          primaryGlow: false,
          secondaryGlow: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              VenuzaSpacing.pageMargin,
              VenuzaSpacing.gutterLg,
              VenuzaSpacing.pageMargin,
              VenuzaSpacing.gutterLg,
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: AuthBackButton(
                    semanticsLabel: t.location.backSemantics,
                    onPressed: state.isBusy
                        ? () {}
                        : () async {
                            final result = await getIt<LogoutUseCase>()();
                            if (!context.mounted) {
                              return;
                            }
                            if (result.isSuccess) {
                              context.go(RoutePaths.login);
                            }
                          },
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: VenuzaSpacing.gutterMd),
                        const _LocationRadar(),
                        const SizedBox(height: VenuzaSpacing.gutterXl),
                        Text(
                          t.location.title,
                          style: VenuzaTypography.headlineLgMobile.copyWith(
                            color: VenuzaColors.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: VenuzaSpacing.gutterXs),
                        Text(
                          t.location.subtitle,
                          style: VenuzaTypography.bodyMd.copyWith(
                            color: VenuzaColors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (state.permissionDenied) ...[
                          const SizedBox(height: VenuzaSpacing.gutterLg),
                          _DeniedBanner(
                            permanentlyDenied: state.permanentlyDenied,
                          ),
                        ],
                        if (state.hasFailure) ...[
                          const SizedBox(height: VenuzaSpacing.gutterLg),
                          AuthErrorBanner(message: t.common.errorGeneric),
                        ],
                        const SizedBox(height: VenuzaSpacing.gutterXl),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            t.location.selectCity,
                            style: VenuzaTypography.labelSm.copyWith(
                              color: VenuzaColors.outline,
                              letterSpacing:
                                  VenuzaTypography.authEyebrowTracking,
                            ),
                          ),
                        ),
                        const SizedBox(height: VenuzaSpacing.gutterSm),
                        Row(
                          children: [
                            for (final city in VenueCity.catalog) ...[
                              if (city != VenueCity.catalog.first)
                                const SizedBox(width: VenuzaSpacing.gutterSm),
                              Expanded(
                                child: _CityChip(
                                  city: city,
                                  selected: state.selectedCityId == city.id,
                                  onTap: state.isBusy
                                      ? null
                                      : () {
                                          context
                                              .read<LocationPermissionBloc>()
                                              .add(
                                                LocationPermissionCitySelected(
                                                  city.id,
                                                ),
                                              );
                                        },
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                AuthPrimaryButton(
                  label: t.location.allowLocation,
                  icon: Icons.my_location,
                  loading: state.isBusy,
                  onPressed: () {
                    context.read<LocationPermissionBloc>().add(
                      const LocationPermissionAllowPressed(),
                    );
                  },
                ),
                TextButton(
                  onPressed: state.isBusy
                      ? null
                      : () {
                          context.read<LocationPermissionBloc>().add(
                            const LocationPermissionSkipPressed(),
                          );
                        },
                  child: Text(
                    t.location.skip,
                    style: VenuzaTypography.labelMd.copyWith(
                      color: VenuzaColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LocationRadar extends StatelessWidget {
  const _LocationRadar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(VenuzaSpacing.gutterLg),
      decoration: BoxDecoration(
        color: VenuzaColors.surfaceContainerLow,
        borderRadius: VenuzaRadii.borderXl,
        border: Border.all(color: VenuzaColors.outlineVariant),
      ),
      child: Center(
        child: SizedBox(
          width: VenuzaSpacing.locationRadar,
          height: VenuzaSpacing.locationRadar,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: VenuzaColors.authRadarOuter),
                ),
              ),
              CustomPaint(
                size: const Size.square(
                  VenuzaSpacing.locationRadar -
                      (VenuzaSpacing.locationPinInset * 2),
                ),
                painter: const _DashedRadarRingPainter(),
              ),
              Container(
                margin: const EdgeInsets.all(
                  VenuzaSpacing.locationPinInsetLarge,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: VenuzaColors.authRadarInnerFill,
                  border: Border.all(color: VenuzaColors.authRadarInnerBorder),
                ),
              ),
              Positioned(
                top: VenuzaSpacing.gutterMd,
                left: VenuzaSpacing.gutterXl,
                child: _VenuePin(
                  label: t.location.pinStadium,
                  color: VenuzaColors.primary,
                ),
              ),
              Positioned(
                bottom: VenuzaSpacing.gutterLg,
                right: VenuzaSpacing.gutterSm,
                child: _VenuePin(
                  label: t.location.pinImax,
                  color: VenuzaColors.secondary,
                ),
              ),
              Container(
                width: VenuzaSpacing.locationRadarMark,
                height: VenuzaSpacing.locationRadarMark,
                decoration: BoxDecoration(
                  color: VenuzaColors.surfaceContainerHigh,
                  borderRadius: VenuzaRadii.borderLg,
                  border: Border.all(color: VenuzaColors.authSecondaryBorder),
                ),
                child: const Icon(
                  Icons.location_on,
                  color: VenuzaColors.secondary,
                  size: VenuzaSpacing.authDisplayIcon,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedRadarRingPainter extends CustomPainter {
  const _DashedRadarRingPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = VenuzaColors.authRadarMid
      ..style = PaintingStyle.stroke
      ..strokeWidth = VenuzaSpacing.hairline;
    final radius = (size.shortestSide - VenuzaSpacing.hairline) / 2;
    final path = Path()
      ..addOval(
        Rect.fromCircle(center: size.center(Offset.zero), radius: radius),
      );
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = distance + VenuzaSpacing.locationRadarDash;
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + VenuzaSpacing.locationRadarDash;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRadarRingPainter oldDelegate) => false;
}

class _VenuePin extends StatelessWidget {
  const _VenuePin({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: VenuzaSpacing.gutterXs,
        vertical: VenuzaSpacing.hairline,
      ),
      decoration: BoxDecoration(
        color: VenuzaColors.surfaceContainerHigh,
        borderRadius: VenuzaRadii.borderFull,
        border: Border.all(color: VenuzaColors.outlineVariant),
      ),
      child: Text(
        label,
        style: VenuzaTypography.labelSm.copyWith(color: color),
      ),
    );
  }
}

class _DeniedBanner extends StatelessWidget {
  const _DeniedBanner({required this.permanentlyDenied});

  final bool permanentlyDenied;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(VenuzaSpacing.gutterMd),
      decoration: BoxDecoration(
        color: VenuzaColors.surfaceContainerLow,
        borderRadius: VenuzaRadii.borderLg,
        border: Border.all(color: VenuzaColors.authErrorBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.location_off,
            color: VenuzaColors.error,
            size: VenuzaSpacing.authIcon,
          ),
          const SizedBox(width: VenuzaSpacing.gutterSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  permanentlyDenied
                      ? t.location.permanentlyDeniedTitle
                      : t.location.deniedTitle,
                  style: VenuzaTypography.labelMd.copyWith(
                    color: VenuzaColors.error,
                  ),
                ),
                const SizedBox(height: VenuzaSpacing.gutterXs),
                Text(
                  permanentlyDenied
                      ? t.location.permanentlyDeniedBody
                      : t.location.deniedBody,
                  style: VenuzaTypography.bodySm.copyWith(
                    color: VenuzaColors.onSurfaceVariant,
                  ),
                ),
                if (permanentlyDenied) ...[
                  const SizedBox(height: VenuzaSpacing.gutterSm),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 48),
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                    onPressed: openAppSettings,
                    child: Text(t.location.openSettings),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CityChip extends StatelessWidget {
  const _CityChip({
    required this.city,
    required this.selected,
    required this.onTap,
  });

  final VenueCity city;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final name = switch (city.id) {
      VenueCity.bengaluru => t.location.cityBengaluru,
      VenueCity.mumbai => t.location.cityMumbai,
      _ => t.location.cityDelhiNcr,
    };
    return Semantics(
      button: true,
      selected: selected,
      label: selected
          ? t.location.citySelectedSemantics(city: name)
          : t.location.cityUnselectedSemantics(city: name),
      child: Material(
        color: selected
            ? VenuzaColors.primary
            : VenuzaColors.surfaceContainerLow,
        borderRadius: VenuzaRadii.borderLg,
        child: InkWell(
          onTap: onTap,
          borderRadius: VenuzaRadii.borderLg,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: VenuzaSpacing.gutterSm,
                vertical: VenuzaSpacing.gutterSm,
              ),
              decoration: BoxDecoration(
                borderRadius: VenuzaRadii.borderLg,
                border: selected
                    ? null
                    : Border.all(color: VenuzaColors.outlineVariant),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: VenuzaTypography.labelMd.copyWith(
                      color: selected
                          ? VenuzaColors.onPrimary
                          : VenuzaColors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    t.location.venuesCount(count: '${city.venueCount}'),
                    style: VenuzaTypography.monoSm.copyWith(
                      color: selected
                          ? VenuzaColors.onPrimary.withValues(
                              alpha: VenuzaColors.authCityMetaOpacity,
                            )
                          : VenuzaColors.onSurfaceVariant.withValues(
                              alpha: VenuzaColors.authCityMetaMutedOpacity,
                            ),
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

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../bloc/splash_bloc.dart';
import '../bloc/splash_event.dart';
import '../bloc/splash_state.dart';
import '../widgets/splash_brand_mark.dart';
import '../widgets/splash_loading_indicator.dart';
import '../widgets/splash_venue_pills.dart';

/// Branded splash screen shown after the blank native launch frame.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SplashBloc>(),
      child: const SplashView(),
    );
  }
}

/// Splash layout and navigation. Business logic stays in [SplashBloc].
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  bool _didNavigate = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      FlutterNativeSplash.remove();
      context.read<SplashBloc>().add(const SplashStarted());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SplashBloc, SplashState>(
      listenWhen: (previous, current) =>
          previous.status != current.status && current.isCompleted,
      listener: (context, state) {
        context.go(
          state.onboardingCompleted ? RoutePaths.home : RoutePaths.onboarding,
        );
      },
      builder: (context, state) {
        if (state.isCompleted && !_didNavigate) {
          _didNavigate = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) {
              return;
            }
            context.go(
              state.onboardingCompleted
                  ? RoutePaths.home
                  : RoutePaths.onboarding,
            );
          });
        }
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: VenuzaColors.background,
            body: Stack(
              children: [
                const _SplashAmbientGlow(),
                SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final compact =
                          constraints.maxHeight <
                          VenuzaSpacing.splashCompactHeight;

                      return Padding(
                        padding: const EdgeInsets.fromLTRB(
                          VenuzaSpacing.pageMargin,
                          VenuzaSpacing.gutterXl,
                          VenuzaSpacing.pageMargin,
                          VenuzaSpacing.gutterXl,
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: VenuzaSpacing.gutterSm,
                                    vertical: VenuzaSpacing.gutterXs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: VenuzaColors.surfaceContainerLow,
                                    borderRadius: VenuzaRadii.borderFull,
                                    border: Border.all(
                                      color: VenuzaColors.outlineVariant,
                                      width: VenuzaSpacing.hairline,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: VenuzaSpacing.splashBadgeDot,
                                        height: VenuzaSpacing.splashBadgeDot,
                                        decoration: const BoxDecoration(
                                          color: VenuzaColors.secondary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: VenuzaSpacing.gutterXs,
                                      ),
                                      Text(
                                        t.splash.badge,
                                        style: VenuzaTypography.labelSm
                                            .copyWith(
                                              color: VenuzaColors.secondary,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  t.splash.version(
                                    version: AppConstants.designVersion,
                                  ),
                                  style: VenuzaTypography.monoSm.copyWith(
                                    color: VenuzaColors.outline,
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Center(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth:
                                        VenuzaSpacing.splashContentMaxWidth,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SplashBrandMark(compact: compact),
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterXl,
                                      ),
                                      Text(
                                        t.splash.title,
                                        style:
                                            (compact
                                                    ? VenuzaTypography
                                                          .displayLgMobile
                                                    : VenuzaTypography
                                                          .displayLg)
                                                .copyWith(
                                                  color: VenuzaColors.onSurface,
                                                ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterSm,
                                      ),
                                      ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: VenuzaSpacing
                                              .splashTaglineMaxWidth,
                                        ),
                                        child: Text.rich(
                                          TextSpan(
                                            children: [
                                              TextSpan(
                                                text: t.splash.taglineLead,
                                                style: VenuzaTypography.bodyLg
                                                    .copyWith(
                                                      color: VenuzaColors
                                                          .onSurfaceVariant,
                                                    ),
                                              ),
                                              TextSpan(
                                                text: t.splash.taglineAccent,
                                                style: VenuzaTypography.bodyLg
                                                    .copyWith(
                                                      color:
                                                          VenuzaColors.primary,
                                                      fontWeight:
                                                          VenuzaTypography
                                                              .medium,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterXl,
                                      ),
                                      const SplashVenuePills(),
                                      const SizedBox(
                                        height: VenuzaSpacing.gutterXl,
                                      ),
                                      const SplashLoadingIndicator(),
                                      if (state.hasFailure) ...[
                                        const SizedBox(
                                          height: VenuzaSpacing.gutterLg,
                                        ),
                                        Text(
                                          t.common.errorGeneric,
                                          style: VenuzaTypography.bodySm
                                              .copyWith(
                                                color: VenuzaColors.error,
                                              ),
                                          textAlign: TextAlign.center,
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            context.read<SplashBloc>().add(
                                              const SplashStarted(),
                                            );
                                          },
                                          child: Text(t.common.retry),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              t.splash.footer,
                              style: VenuzaTypography.bodySm.copyWith(
                                color: VenuzaColors.outline,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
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

class _SplashAmbientGlow extends StatelessWidget {
  const _SplashAmbientGlow();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -VenuzaSpacing.splashGlowPrimaryOffset,
            left: 0,
            right: 0,
            child: Center(
              child: _GlowOrb(
                size: VenuzaSpacing.splashGlowPrimary,
                color: VenuzaColors.splashGlowPrimary,
              ),
            ),
          ),
          Align(
            alignment: const Alignment(0, -0.33),
            child: _GlowOrb(
              size: VenuzaSpacing.splashGlowSecondary,
              color: VenuzaColors.splashGlowSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, VenuzaColors.transparent]),
        ),
      ),
    );
  }
}

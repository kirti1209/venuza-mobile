import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_motion.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';
import '../../../../core/theme/venuz_typography.dart';
import '../../../../i18n/strings.g.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../models/onboarding_step.dart';
import '../widgets/onboarding_preview_card.dart';

/// First-run onboarding carousel shown after splash.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OnboardingBloc>()..add(const OnboardingStarted()),
      child: const OnboardingView(),
    );
  }
}

/// Onboarding layout. Paging and completion stay in [OnboardingBloc].
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  Timer? _autoSwipeTimer;
  late final AnimationController _pageProgress;
  bool _didNavigateHome = false;

  @override
  void initState() {
    super.initState();
    _pageProgress = AnimationController(
      vsync: this,
      duration: AppConstants.onboardingAutoSwipeDuration,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final state = context.read<OnboardingBloc>().state;
      if (state.isReady) {
        _restartAutoSwipe(state);
      }
    });
  }

  @override
  void dispose() {
    _autoSwipeTimer?.cancel();
    _pageProgress.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _restartAutoSwipe(OnboardingState state) {
    _autoSwipeTimer?.cancel();
    if (!state.isReady) {
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _pageProgress.value = 1;
      return;
    }
    _pageProgress
      ..reset()
      ..forward();
    if (state.isLastPage) {
      return;
    }
    _autoSwipeTimer = Timer(AppConstants.onboardingAutoSwipeDuration, () {
      if (!mounted) {
        return;
      }
      context.read<OnboardingBloc>().add(const OnboardingAutoAdvanced());
    });
  }

  void _syncPage(int index) {
    if (!_pageController.hasClients) {
      return;
    }
    final current = _pageController.page?.round() ?? 0;
    if (current == index) {
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _pageController.jumpToPage(index);
      return;
    }
    _pageController.animateToPage(
      index,
      duration: VenuzaMotion.surfaceEnter,
      curve: VenuzaMotion.surfaceEnterCurve,
    );
  }

  @override
  Widget build(BuildContext context) {
    final steps = OnboardingStep.localized();

    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.pageIndex != current.pageIndex,
      listener: (context, state) {
        if (state.isCompleted) {
          context.go(RoutePaths.login);
          return;
        }
        _syncPage(state.pageIndex);
        _restartAutoSwipe(state);
      },
      builder: (context, state) {
        if (state.isCompleted && !_didNavigateHome) {
          _didNavigateHome = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              context.go(RoutePaths.login);
            }
          });
        }
        if (state.isLoading || state.isCompleted) {
          return const Scaffold(
            backgroundColor: VenuzaColors.background,
            body: SizedBox.expand(),
          );
        }

        if (state.hasLoadFailure) {
          return _OnboardingFailureView(
            onRetry: () {
              context.read<OnboardingBloc>().add(
                const OnboardingRetryPressed(),
              );
            },
          );
        }

        final compact =
            MediaQuery.sizeOf(context).height <
            VenuzaSpacing.onboardingCompactHeight;
        final reduceMotion = MediaQuery.disableAnimationsOf(context);
        final hint = state.isLastPage
            ? t.onboarding.finalPageHint
            : reduceMotion
            ? t.onboarding.manualSwipeHint
            : t.onboarding.autoSwipeHint;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: VenuzaColors.background,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  VenuzaSpacing.pageMargin,
                  VenuzaSpacing.gutterMd,
                  VenuzaSpacing.pageMargin,
                  VenuzaSpacing.gutterLg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _OnboardingProgress(
                      pageIndex: state.pageIndex,
                      pageCount: state.pageCount,
                      progress: _pageProgress,
                    ),
                    const SizedBox(height: VenuzaSpacing.gutterMd),
                    Row(
                      children: [
                        const _StepMark(),
                        const SizedBox(width: VenuzaSpacing.gutterXs),
                        Flexible(
                          child: Text(
                            t.onboarding.stepLabel(
                              current: _pad(state.pageIndex + 1),
                              total: _pad(state.pageCount),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: VenuzaTypography.labelMd.copyWith(
                              color: VenuzaColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        const Spacer(),
                        _SkipButton(
                          onPressed: state.isCompleting
                              ? null
                              : () {
                                  context.read<OnboardingBloc>().add(
                                    const OnboardingSkipPressed(),
                                  );
                                },
                        ),
                      ],
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: steps.length,
                        onPageChanged: (index) {
                          context.read<OnboardingBloc>().add(
                            OnboardingPageChanged(index),
                          );
                        },
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: index < steps.length - 1
                                ? () {
                                    context.read<OnboardingBloc>().add(
                                      const OnboardingNextPressed(),
                                    );
                                  }
                                : null,
                            child: _OnboardingSlide(
                              step: steps[index],
                              compact: compact,
                            ),
                          );
                        },
                      ),
                    ),
                    Row(
                      children: [
                        _PageDots(
                          pageIndex: state.pageIndex,
                          pageCount: state.pageCount,
                        ),
                        const SizedBox(width: VenuzaSpacing.gutterSm),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Icon(
                                Icons.swipe_outlined,
                                size: VenuzaSpacing.gutterLg,
                                color: VenuzaColors.secondary,
                              ),
                              const SizedBox(width: VenuzaSpacing.gutterXs),
                              Flexible(
                                child: Text(
                                  hint,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: VenuzaTypography.labelSm.copyWith(
                                    color: VenuzaColors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: VenuzaSpacing.gutterLg),
                    SizedBox(
                      width: double.infinity,
                      height: VenuzaSpacing.onboardingButtonHeight,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: VenuzaColors.primary,
                          foregroundColor: VenuzaColors.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: VenuzaRadii.borderLg,
                          ),
                        ),
                        onPressed: state.isCompleting
                            ? null
                            : () {
                                context.read<OnboardingBloc>().add(
                                  const OnboardingNextPressed(),
                                );
                              },
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.isLastPage
                                    ? t.onboarding.getStarted
                                    : t.onboarding.next,
                                style: VenuzaTypography.labelLg.copyWith(
                                  color: VenuzaColors.onPrimary,
                                ),
                              ),
                              const SizedBox(width: VenuzaSpacing.gutterSm),
                              const Icon(
                                Icons.arrow_forward,
                                size: VenuzaSpacing.gutterLg,
                                color: VenuzaColors.onPrimary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (state.hasFailure) ...[
                      const SizedBox(height: VenuzaSpacing.gutterSm),
                      Text(
                        t.common.errorGeneric,
                        style: VenuzaTypography.bodySm.copyWith(
                          color: VenuzaColors.error,
                        ),
                      ),
                      TextButton(
                        onPressed: state.isCompleting
                            ? null
                            : () {
                                context.read<OnboardingBloc>().add(
                                  const OnboardingRetryPressed(),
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
        );
      },
    );
  }

  String _pad(int value) => value.toString().padLeft(2, '0');
}

class _OnboardingFailureView extends StatelessWidget {
  const _OnboardingFailureView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VenuzaColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(VenuzaSpacing.pageMargin),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  t.common.errorGeneric,
                  style: VenuzaTypography.bodyLg.copyWith(
                    color: VenuzaColors.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: VenuzaSpacing.gutterMd),
                TextButton(onPressed: onRetry, child: Text(t.common.retry)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.step, required this.compact});

  final OnboardingStep step;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desired = compact
            ? VenuzaSpacing.onboardingPreviewHeightCompact
            : VenuzaSpacing.onboardingPreviewHeight;
        final available =
            constraints.maxHeight - VenuzaSpacing.onboardingSlideTextReserve;
        final previewHeight = available
            .clamp(VenuzaSpacing.onboardingPreviewMinHeight, desired)
            .toDouble();
        final largeText = MediaQuery.textScalerOf(context).scale(1) > 1;

        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!largeText) const Spacer(flex: 3),
            OnboardingPreviewCard(step: step, height: previewHeight),
            SizedBox(
              height: compact ? VenuzaSpacing.gutterLg : VenuzaSpacing.gutterXl,
            ),
            Row(
              children: [
                const Icon(
                  Icons.visibility_outlined,
                  size: VenuzaSpacing.gutterLg,
                  color: VenuzaColors.secondary,
                ),
                const SizedBox(width: VenuzaSpacing.gutterXs),
                Expanded(
                  child: Text(
                    step.eyebrow,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: VenuzaTypography.labelSm.copyWith(
                      color: VenuzaColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: VenuzaSpacing.gutterSm),
            Text(
              step.title,
              style: VenuzaTypography.displayLgMobile.copyWith(
                color: VenuzaColors.onSurface,
              ),
            ),
            const SizedBox(height: VenuzaSpacing.gutterSm),
            Text(
              step.body,
              style: VenuzaTypography.bodyLg.copyWith(
                color: VenuzaColors.onSurfaceVariant,
              ),
            ),
            if (!largeText) const Spacer(flex: 4),
          ],
        );

        if (!largeText) {
          return content;
        }
        return SingleChildScrollView(child: content);
      },
    );
  }
}

class _OnboardingProgress extends StatelessWidget {
  const _OnboardingProgress({
    required this.pageIndex,
    required this.pageCount,
    required this.progress,
  });

  final int pageIndex;
  final int pageCount;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: t.onboarding.progressLabel(
        current: '${pageIndex + 1}',
        total: '$pageCount',
      ),
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, child) {
          return Row(
            children: [
              for (var index = 0; index < pageCount; index++) ...[
                if (index > 0)
                  const SizedBox(width: VenuzaSpacing.onboardingProgressGap),
                Expanded(
                  child: ClipRRect(
                    borderRadius: VenuzaRadii.borderFull,
                    child: SizedBox(
                      height: VenuzaSpacing.onboardingProgressHeight,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          const ColoredBox(
                            color: VenuzaColors.surfaceContainerHigh,
                          ),
                          FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: index < pageIndex
                                ? 1
                                : index == pageIndex
                                ? progress.value
                                : 0,
                            child: const ColoredBox(
                              color: VenuzaColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _StepMark extends StatelessWidget {
  const _StepMark();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(
        VenuzaSpacing.onboardingStepMark,
        VenuzaSpacing.onboardingStepMark,
      ),
      painter: const _StepMarkPainter(),
    );
  }
}

class _StepMarkPainter extends CustomPainter {
  const _StepMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = VenuzaColors.primary
      ..strokeWidth = VenuzaSpacing.onboardingCornerStroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(size.width * 0.15, size.height * 0.2)
      ..lineTo(size.width * 0.5, size.height * 0.85)
      ..lineTo(size.width * 0.85, size.height * 0.2);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: t.onboarding.skip,
      child: SizedBox(
        height: VenuzaSpacing.minTapTarget,
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            minimumSize: const Size(
              VenuzaSpacing.minTapTarget,
              VenuzaSpacing.minTapTarget,
            ),
            padding: EdgeInsets.zero,
            foregroundColor: VenuzaColors.onSurface,
            tapTargetSize: MaterialTapTargetSize.padded,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: VenuzaColors.surfaceContainerHigh,
              borderRadius: VenuzaRadii.borderFull,
            ),
            child: SizedBox(
              height: VenuzaSpacing.onboardingSkipHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: VenuzaSpacing.gutterMd,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      t.onboarding.skip,
                      style: VenuzaTypography.labelMd.copyWith(
                        color: VenuzaColors.onSurface,
                      ),
                    ),
                    const SizedBox(width: VenuzaSpacing.gutterXs),
                    const Icon(
                      Icons.arrow_forward,
                      size: VenuzaSpacing.gutterMd,
                      color: VenuzaColors.onSurface,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.pageIndex, required this.pageCount});

  final int pageIndex;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : VenuzaMotion.stateChange;
    return ExcludeSemantics(
      child: Row(
        children: [
          for (var index = 0; index < pageCount; index++) ...[
            if (index > 0) const SizedBox(width: VenuzaSpacing.gutterXs),
            AnimatedContainer(
              duration: duration,
              curve: VenuzaMotion.stateChangeCurve,
              width: index == pageIndex
                  ? VenuzaSpacing.onboardingDotActive
                  : VenuzaSpacing.onboardingDot,
              height: VenuzaSpacing.onboardingDot,
              decoration: BoxDecoration(
                color: index == pageIndex
                    ? VenuzaColors.primary
                    : VenuzaColors.surfaceContainerHighest,
                borderRadius: VenuzaRadii.borderFull,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

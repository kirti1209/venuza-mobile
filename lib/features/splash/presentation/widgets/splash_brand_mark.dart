import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/asset_paths.dart';
import '../../../../core/theme/venuz_colors.dart';
import '../../../../core/theme/venuz_motion.dart';
import '../../../../core/theme/venuz_radii.dart';
import '../../../../core/theme/venuz_spacing.dart';

/// App icon framed by concentric sightline rings.
class SplashBrandMark extends StatefulWidget {
  const SplashBrandMark({super.key, required this.compact});

  final bool compact;

  @override
  State<SplashBrandMark> createState() => _SplashBrandMarkState();
}

class _SplashBrandMarkState extends State<SplashBrandMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: VenuzaMotion.splashPulse,
    );
    _pulse = CurvedAnimation(
      parent: _pulseController,
      curve: VenuzaMotion.surfaceEnterCurve,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulseController
        ..stop()
        ..value = 1;
      return;
    }
    if (!_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tileSize = widget.compact
        ? VenuzaSpacing.splashLogoTileCompact
        : VenuzaSpacing.splashLogoTile;
    final innerRing = widget.compact
        ? VenuzaSpacing.splashRingInnerCompact
        : VenuzaSpacing.splashRingInner;
    final outerRing = widget.compact
        ? VenuzaSpacing.splashRingOuterCompact
        : VenuzaSpacing.splashRingOuter;
    final iconSize = tileSize - (VenuzaSpacing.splashLogoBorder * 2);

    return SizedBox(
      width: outerRing,
      height: outerRing,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: outerRing,
            height: outerRing,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: VenuzaColors.splashRingOuter,
                width: VenuzaSpacing.splashRingStroke,
              ),
            ),
          ),
          Container(
            width: innerRing,
            height: innerRing,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: VenuzaColors.splashRingInner,
                width: VenuzaSpacing.splashRingStroke,
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, child) {
              final t = _pulse.value;
              final scale = 1 + ((VenuzaMotion.splashPulseScale - 1) * t);
              final opacity =
                  VenuzaMotion.splashPulseMinOpacity +
                  ((1 - VenuzaMotion.splashPulseMinOpacity) * t);
              return Opacity(
                opacity: opacity,
                child: Transform.scale(scale: scale, child: child),
              );
            },
            child: Container(
              width: tileSize,
              height: tileSize,
              decoration: BoxDecoration(
                color: VenuzaColors.surfaceContainerLow,
                borderRadius: VenuzaRadii.borderXl,
                border: Border.all(
                  color: VenuzaColors.splashLogoBorder,
                  width: VenuzaSpacing.splashLogoBorder,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: _AppIconFace(size: iconSize),
            ),
          ),
        ],
      ),
    );
  }
}

/// Crops the launcher artwork to the app-icon face.
class _AppIconFace extends StatelessWidget {
  const _AppIconFace({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final imageSide = size / AppConstants.launcherIconCropSizeFraction;

    return ClipRRect(
      borderRadius: VenuzaRadii.borderXl,
      child: SizedBox(
        width: size,
        height: size,
        child: OverflowBox(
          alignment: Alignment.topLeft,
          minWidth: imageSide,
          maxWidth: imageSide,
          minHeight: imageSide,
          maxHeight: imageSide,
          child: Transform.translate(
            offset: Offset(
              -AppConstants.launcherIconCropLeftFraction * imageSide,
              -AppConstants.launcherIconCropTopFraction * imageSide,
            ),
            child: Image.asset(
              AssetPaths.launcherIcon,
              width: imageSide,
              height: imageSide,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),
        ),
      ),
    );
  }
}

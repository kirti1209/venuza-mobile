import '../../../../core/constants/asset_paths.dart';
import '../../../../i18n/strings.g.dart';

/// Localized content for one onboarding page.
final class OnboardingStep {
  const OnboardingStep({
    required this.imagePath,
    required this.badge,
    required this.status,
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.stat1Label,
    required this.stat1Value,
    required this.stat2Label,
    required this.stat2Value,
    required this.stat3Label,
    required this.stat3Value,
  });

  final String imagePath;
  final String badge;
  final String status;
  final String eyebrow;
  final String title;
  final String body;
  final String stat1Label;
  final String stat1Value;
  final String stat2Label;
  final String stat2Value;
  final String stat3Label;
  final String stat3Value;

  /// Builds the three onboarding pages from the active locale.
  static List<OnboardingStep> localized() {
    return [
      OnboardingStep(
        imagePath: AssetPaths.onboardingLiveEvent,
        badge: t.onboarding.step1Badge,
        status: t.onboarding.step1Status,
        eyebrow: t.onboarding.step1Eyebrow,
        title: t.onboarding.step1Title,
        body: t.onboarding.step1Body,
        stat1Label: t.onboarding.step1Stat1Label,
        stat1Value: t.onboarding.step1Stat1Value,
        stat2Label: t.onboarding.step1Stat2Label,
        stat2Value: t.onboarding.step1Stat2Value,
        stat3Label: t.onboarding.step1Stat3Label,
        stat3Value: t.onboarding.step1Stat3Value,
      ),
      OnboardingStep(
        imagePath: AssetPaths.onboardingSeatEntry,
        badge: t.onboarding.step2Badge,
        status: t.onboarding.step2Status,
        eyebrow: t.onboarding.step2Eyebrow,
        title: t.onboarding.step2Title,
        body: t.onboarding.step2Body,
        stat1Label: t.onboarding.step2Stat1Label,
        stat1Value: t.onboarding.step2Stat1Value,
        stat2Label: t.onboarding.step2Stat2Label,
        stat2Value: t.onboarding.step2Stat2Value,
        stat3Label: t.onboarding.step2Stat3Label,
        stat3Value: t.onboarding.step2Stat3Value,
      ),
      OnboardingStep(
        imagePath: AssetPaths.onboardingSightlineStadium,
        badge: t.onboarding.step3Badge,
        status: t.onboarding.step3Status,
        eyebrow: t.onboarding.step3Eyebrow,
        title: t.onboarding.step3Title,
        body: t.onboarding.step3Body,
        stat1Label: t.onboarding.step3Stat1Label,
        stat1Value: t.onboarding.step3Stat1Value,
        stat2Label: t.onboarding.step3Stat2Label,
        stat2Value: t.onboarding.step3Stat2Value,
        stat3Label: t.onboarding.step3Stat3Label,
        stat3Value: t.onboarding.step3Stat3Value,
      ),
    ];
  }
}

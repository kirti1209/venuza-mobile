import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/router/onboarding_completion_reader.dart';
import 'package:venuza/core/router/onboarding_redirect.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/core/utils/result.dart';

class _FakeReader implements OnboardingCompletionReader {
  _FakeReader(this.result);

  Result<bool> result;
  int reads = 0;

  @override
  Future<Result<bool>> readCompleted() async {
    reads += 1;
    return result;
  }
}

void main() {
  test(
    'direct /home access is blocked when onboarding is incomplete',
    () async {
      final reader = _FakeReader(const Success(false));

      expect(
        await resolveOnboardingRedirect(path: RoutePaths.home, reader: reader),
        RoutePaths.onboarding,
      );
      expect(
        await resolveOnboardingRedirect(
          path: RoutePaths.onboarding,
          reader: reader,
        ),
        isNull,
      );
    },
  );

  test('completed user relaunch is not sent through onboarding', () async {
    final reader = _FakeReader(const Success(true));

    expect(
      await resolveOnboardingRedirect(
        path: RoutePaths.onboarding,
        reader: reader,
      ),
      RoutePaths.home,
    );
    expect(
      await resolveOnboardingRedirect(path: RoutePaths.home, reader: reader),
      isNull,
    );
  });

  test('redirects do not loop after a blocked destination is chosen', () async {
    final incomplete = _FakeReader(const Success(false));
    final completed = _FakeReader(const Success(true));

    final incompleteHome = await resolveOnboardingRedirect(
      path: RoutePaths.home,
      reader: incomplete,
    );
    expect(incompleteHome, RoutePaths.onboarding);
    expect(
      await resolveOnboardingRedirect(
        path: incompleteHome!,
        reader: incomplete,
      ),
      isNull,
    );

    final completedOnboarding = await resolveOnboardingRedirect(
      path: RoutePaths.onboarding,
      reader: completed,
    );
    expect(completedOnboarding, RoutePaths.home);
    expect(
      await resolveOnboardingRedirect(
        path: completedOnboarding!,
        reader: completed,
      ),
      isNull,
    );
  });

  test('storage failure never grants home or onboarding', () async {
    final reader = _FakeReader(const ResultFailure(UnexpectedFailure()));

    expect(
      await resolveOnboardingRedirect(path: RoutePaths.splash, reader: reader),
      isNull,
    );
    expect(reader.reads, 0);
    expect(
      await resolveOnboardingRedirect(path: RoutePaths.home, reader: reader),
      RoutePaths.splash,
    );
    expect(
      await resolveOnboardingRedirect(
        path: RoutePaths.onboarding,
        reader: reader,
      ),
      RoutePaths.splash,
    );
    expect(
      await resolveOnboardingRedirect(path: RoutePaths.splash, reader: reader),
      isNull,
    );
  });
}

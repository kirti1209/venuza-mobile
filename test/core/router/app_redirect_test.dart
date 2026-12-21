import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/router/app_redirect.dart';
import 'package:venuza/core/router/auth_session_reader.dart';
import 'package:venuza/core/router/location_setup_reader.dart';
import 'package:venuza/core/router/onboarding_completion_reader.dart';
import 'package:venuza/core/router/pending_registration_reader.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/core/utils/result.dart';

class _OnboardingReader implements OnboardingCompletionReader {
  _OnboardingReader(this.result);

  Result<bool> result;

  @override
  Future<Result<bool>> readCompleted() async => result;
}

class _AuthReader implements AuthSessionReader {
  _AuthReader(this.result);

  Result<bool> result;

  @override
  Future<Result<bool>> readAuthenticated() async => result;
}

class _LocationReader implements LocationSetupReader {
  _LocationReader(this.result);

  Result<bool> result;

  @override
  Future<Result<bool>> readCompleted() async => result;
}

class _PendingReader implements PendingRegistrationReader {
  _PendingReader(this.result);

  Result<bool> result;

  @override
  Future<Result<bool>> hasPending() async => result;
}

Future<String?> _redirect({
  required String path,
  Result<bool> onboarding = const Success(true),
  Result<bool> auth = const Success(false),
  Result<bool> location = const Success(false),
  Result<bool> pending = const Success(false),
}) {
  return resolveAppRedirect(
    path: path,
    onboardingReader: _OnboardingReader(onboarding),
    authSessionReader: _AuthReader(auth),
    locationSetupReader: _LocationReader(location),
    pendingRegistrationReader: _PendingReader(pending),
  );
}

void main() {
  test('incomplete onboarding keeps the user on onboarding', () async {
    expect(
      await _redirect(path: RoutePaths.home, onboarding: const Success(false)),
      RoutePaths.onboarding,
    );
    expect(
      await _redirect(
        path: RoutePaths.onboarding,
        onboarding: const Success(false),
      ),
      isNull,
    );
  });

  test('completed onboarding without a session opens login', () async {
    expect(await _redirect(path: RoutePaths.home), RoutePaths.login);
    expect(await _redirect(path: RoutePaths.login), isNull);
    expect(await _redirect(path: RoutePaths.onboarding), RoutePaths.login);
  });

  test('verify-phone requires pending registration', () async {
    expect(await _redirect(path: RoutePaths.verifyPhone), RoutePaths.register);
    expect(
      await _redirect(
        path: RoutePaths.verifyPhone,
        pending: const Success(true),
      ),
      isNull,
    );
  });

  test('authenticated users without location setup open location', () async {
    expect(
      await _redirect(path: RoutePaths.home, auth: const Success(true)),
      RoutePaths.locationPermission,
    );
    expect(
      await _redirect(
        path: RoutePaths.locationPermission,
        auth: const Success(true),
      ),
      isNull,
    );
  });

  test('location back path does not loop when unauthenticated', () async {
    expect(await _redirect(path: RoutePaths.login), isNull);
    expect(
      await _redirect(path: RoutePaths.locationPermission),
      RoutePaths.login,
    );
  });

  test('fully set up users are sent home from auth routes', () async {
    expect(
      await _redirect(
        path: RoutePaths.login,
        auth: const Success(true),
        location: const Success(true),
      ),
      RoutePaths.home,
    );
    expect(
      await _redirect(
        path: RoutePaths.home,
        auth: const Success(true),
        location: const Success(true),
      ),
      isNull,
    );
  });

  test('a failed status read never grants a later destination', () async {
    expect(
      await _redirect(
        path: RoutePaths.home,
        onboarding: const ResultFailure(UnexpectedFailure()),
      ),
      RoutePaths.splash,
    );
    expect(
      await _redirect(
        path: RoutePaths.home,
        auth: const ResultFailure(UnexpectedFailure()),
      ),
      RoutePaths.splash,
    );
  });
}

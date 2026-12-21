import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/app/app.dart';
import 'package:venuza/core/config/env_config.dart';
import 'package:venuza/core/constants/app_constants.dart';
import 'package:venuza/core/di/injection.dart';
import 'package:venuza/core/router/app_router.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/i18n/strings.g.dart';

void main() {
  Future<void> configureApp() async {
    EnvConfig.resetForTest();
    EnvConfig.initialize(AppEnvironment.dev);
    await getIt.reset();
    await configureDependencies();
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  }

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    await configureApp();
  });

  tearDown(EnvConfig.resetForTest);

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const App());
    await tester.pump();
  }

  Future<void> finishSplash(WidgetTester tester) async {
    await tester.pump(AppConstants.splashInitializationDuration);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('Splash then onboarding can skip through to login', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text(t.splash.title), findsOneWidget);
    expect(find.text(t.splash.badge), findsOneWidget);
    expect(find.text(t.splash.loadingLabel), findsOneWidget);

    await finishSplash(tester);

    expect(find.text(t.onboarding.step1Title), findsOneWidget);

    await tester.tap(find.text(t.onboarding.skip));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text(t.auth.loginTitle), findsOneWidget);
    expect(find.text(t.auth.continueAction), findsOneWidget);
  });

  testWidgets('completed user relaunch goes to login without a session', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({
      AppConstants.onboardingCompletedKey: 'true',
    });
    await configureApp();

    await pumpApp(tester);
    await finishSplash(tester);

    expect(find.text(t.onboarding.step1Title), findsNothing);
    expect(find.text(t.auth.loginTitle), findsOneWidget);
  });

  testWidgets(
    'direct /home access is redirected when onboarding is incomplete',
    (tester) async {
      await pumpApp(tester);
      await finishSplash(tester);

      getIt<AppRouter>().router.go(RoutePaths.home);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text(t.home.welcome(name: t.app.name)), findsNothing);
      expect(find.text(t.onboarding.step1Title), findsOneWidget);
    },
  );

  testWidgets('authenticated user can finish location setup and reach home', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({
      AppConstants.onboardingCompletedKey: 'true',
      AppConstants.authSessionKey: jsonEncode({
        'accessToken': 'test-token',
        'refreshToken': 'test-refresh',
        'user': {
          'id': '1',
          'fullName': 'Aarav Mehta',
          'email': 'aarav.mehta@venuza.example',
          'phone': '+91 98450 12345',
        },
      }),
    });
    await configureApp();

    await pumpApp(tester);
    await finishSplash(tester);

    expect(find.text(t.location.title), findsOneWidget);
    await tester.tap(find.text(t.location.skip));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text(t.home.welcome(name: t.app.name)), findsOneWidget);
  });
}

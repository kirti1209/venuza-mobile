import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:venuza/core/error/failures.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/core/theme/venuz_spacing.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:venuza/features/onboarding/domain/use_cases/check_onboarding_status_use_case.dart';
import 'package:venuza/features/onboarding/domain/use_cases/complete_onboarding_use_case.dart';
import 'package:venuza/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:venuza/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:venuza/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:venuza/i18n/strings.g.dart';

class _MemoryOnboardingRepository implements OnboardingRepository {
  bool completed = false;
  bool failRead = false;
  bool failWrite = false;

  @override
  Future<Result<bool>> isCompleted() async {
    if (failRead) {
      return const ResultFailure(UnexpectedFailure());
    }
    return Success(completed);
  }

  @override
  Future<Result<void>> complete() async {
    if (failWrite) {
      return const ResultFailure(UnexpectedFailure());
    }
    completed = true;
    return const Success(null);
  }
}

void main() {
  setUp(() {
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  });

  Future<OnboardingBloc> pumpOnboarding(
    WidgetTester tester, {
    required _MemoryOnboardingRepository repository,
    bool routeToHome = false,
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    final bloc = OnboardingBloc(
      CheckOnboardingStatusUseCase(repository),
      CompleteOnboardingUseCase(repository),
    )..add(const OnboardingStarted());
    addTearDown(() {
      bloc.close();
    });

    if (routeToHome) {
      final router = GoRouter(
        initialLocation: RoutePaths.onboarding,
        routes: [
          GoRoute(
            path: RoutePaths.onboarding,
            builder: (context, state) =>
                BlocProvider.value(value: bloc, child: const OnboardingView()),
          ),
          GoRoute(
            path: RoutePaths.login,
            builder: (context, state) => const Text('login'),
          ),
        ],
      );
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp.router(
            theme: VenuzaTheme.dark,
            routerConfig: router,
          ),
        ),
      );
    } else {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            theme: VenuzaTheme.dark,
            home: BlocProvider.value(
              value: bloc,
              child: const OnboardingView(),
            ),
          ),
        ),
      );
    }
    await tester.pump();
    await tester.pump();
    return bloc;
  }

  testWidgets('renders the first onboarding page and can skip to login', (
    tester,
  ) async {
    final repository = _MemoryOnboardingRepository();
    await pumpOnboarding(tester, repository: repository, routeToHome: true);

    expect(find.text(t.onboarding.step1Title), findsOneWidget);
    expect(find.text(t.onboarding.skip), findsOneWidget);
    expect(find.text(t.onboarding.next), findsOneWidget);
    expect(find.text(t.onboarding.autoSwipeHint), findsOneWidget);

    await tester.tap(find.text(t.onboarding.skip));
    await tester.pump();
    await tester.pump();

    expect(find.text('login'), findsOneWidget);
    expect(repository.completed, isTrue);
  });

  testWidgets('Get Started on the last page completes onboarding', (
    tester,
  ) async {
    final repository = _MemoryOnboardingRepository();
    await pumpOnboarding(tester, repository: repository, routeToHome: true);

    await tester.tap(find.text(t.onboarding.next));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(t.onboarding.next));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(t.onboarding.getStarted), findsOneWidget);
    await tester.tap(find.text(t.onboarding.getStarted));
    await tester.pump();
    await tester.pump();

    expect(find.text('login'), findsOneWidget);
    expect(repository.completed, isTrue);
  });

  testWidgets('last onboarding page matches the sightline reference', (
    tester,
  ) async {
    await pumpOnboarding(tester, repository: _MemoryOnboardingRepository());

    await tester.tap(find.text(t.onboarding.next));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(t.onboarding.next));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(t.onboarding.step3Title), findsOneWidget);
    expect(find.text(t.onboarding.step3Body), findsOneWidget);
    expect(find.text(t.onboarding.step3Eyebrow), findsOneWidget);
    expect(find.text(t.onboarding.step3Badge), findsOneWidget);
    expect(find.text(t.onboarding.step3Status), findsOneWidget);
    expect(find.text(t.onboarding.step3Stat1Value), findsOneWidget);
    expect(find.text(t.onboarding.step3Stat2Value), findsOneWidget);
    expect(find.text(t.onboarding.step3Stat3Value), findsOneWidget);
    expect(find.text(t.onboarding.getStarted), findsOneWidget);
    expect(find.text(t.onboarding.finalPageHint), findsOneWidget);
    expect(find.text(t.onboarding.autoSwipeHint), findsNothing);
    expect(
      find.text(t.onboarding.stepLabel(current: '03', total: '03')),
      findsOneWidget,
    );
  });

  testWidgets('storage read failure shows retry instead of onboarding', (
    tester,
  ) async {
    final repository = _MemoryOnboardingRepository()..failRead = true;
    await pumpOnboarding(tester, repository: repository);

    expect(find.text(t.common.errorGeneric), findsOneWidget);
    expect(find.text(t.common.retry), findsOneWidget);
    expect(find.text(t.onboarding.skip), findsNothing);

    repository.failRead = false;
    await tester.tap(find.text(t.common.retry));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.onboarding.step1Title), findsOneWidget);
  });

  testWidgets('storage write failure keeps onboarding usable and retryable', (
    tester,
  ) async {
    final repository = _MemoryOnboardingRepository()..failWrite = true;
    await pumpOnboarding(tester, repository: repository, routeToHome: true);

    await tester.tap(find.text(t.onboarding.skip));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.common.errorGeneric), findsOneWidget);
    expect(find.text(t.common.retry), findsOneWidget);
    expect(find.text(t.onboarding.skip), findsOneWidget);
    expect(repository.completed, isFalse);

    repository.failWrite = false;
    await tester.tap(find.text(t.common.retry));
    await tester.pump();
    await tester.pump();

    expect(find.text('login'), findsOneWidget);
    expect(repository.completed, isTrue);
  });

  testWidgets('already-completed startup leaves onboarding immediately', (
    tester,
  ) async {
    final repository = _MemoryOnboardingRepository()..completed = true;
    await pumpOnboarding(tester, repository: repository, routeToHome: true);
    await tester.pump();

    expect(find.text('login'), findsOneWidget);
    expect(find.text(t.onboarding.skip), findsNothing);
  });

  testWidgets('skip control has at least a 48dp accessible hit area', (
    tester,
  ) async {
    await pumpOnboarding(tester, repository: _MemoryOnboardingRepository());

    final skipButton = tester.getSize(
      find.ancestor(
        of: find.text(t.onboarding.skip),
        matching: find.byType(TextButton),
      ),
    );
    expect(skipButton.height, greaterThanOrEqualTo(VenuzaSpacing.minTapTarget));
    expect(skipButton.width, greaterThanOrEqualTo(VenuzaSpacing.minTapTarget));
  });

  testWidgets('large text does not overflow the onboarding layout', (
    tester,
  ) async {
    await pumpOnboarding(
      tester,
      repository: _MemoryOnboardingRepository(),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    expect(find.text(t.onboarding.step1Title), findsOneWidget);
    expect(find.text(t.onboarding.skip), findsOneWidget);
    expect(find.text(t.onboarding.next), findsOneWidget);
  });
}

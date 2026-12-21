import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:venuza/core/router/route_paths.dart';
import 'package:venuza/core/theme/venuz_theme.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/location/domain/entities/location_permission_status.dart';
import 'package:venuza/features/location/domain/repositories/location_repository.dart';
import 'package:venuza/features/location/domain/use_cases/complete_location_setup_use_case.dart';
import 'package:venuza/features/location/domain/use_cases/request_location_permission_use_case.dart';
import 'package:venuza/features/location/presentation/bloc/location_permission_bloc.dart';
import 'package:venuza/features/location/presentation/bloc/location_permission_event.dart';
import 'package:venuza/features/location/presentation/pages/location_permission_page.dart';
import 'package:venuza/i18n/strings.g.dart';

class _LocationRepository implements LocationRepository {
  LocationPermissionStatus permission = LocationPermissionStatus.granted;
  bool completed = false;

  @override
  Future<Result<LocationPermissionStatus>> requestPermission() async =>
      Success(permission);

  @override
  Future<Result<void>> completeSetup({required bool permissionGranted}) async {
    completed = true;
    return const Success(null);
  }

  @override
  Future<Result<bool>> isSetupCompleted() async => Success(completed);

  @override
  Future<Result<void>> clearSetup() async => const Success(null);

  @override
  Future<Result<void>> saveSelectedCity(String cityId) async =>
      const Success(null);

  @override
  Future<Result<String?>> selectedCity() async => const Success(null);
}

void main() {
  setUp(() {
    if (LocaleSettings.currentLocale != AppLocale.en) {
      LocaleSettings.setLocale(AppLocale.en);
    }
  });

  Future<void> pumpLocation(
    WidgetTester tester,
    _LocationRepository repository,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final bloc = LocationPermissionBloc(
      RequestLocationPermissionUseCase(repository),
      CompleteLocationSetupUseCase(repository),
    )..add(const LocationPermissionStarted());
    addTearDown(() {
      bloc.close();
    });

    final router = GoRouter(
      initialLocation: RoutePaths.locationPermission,
      routes: [
        GoRoute(
          path: RoutePaths.locationPermission,
          builder: (context, state) => BlocProvider.value(
            value: bloc,
            child: const LocationPermissionView(),
          ),
        ),
        GoRoute(
          path: RoutePaths.home,
          builder: (context, state) => const Text('home'),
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
    await tester.pump();
  }

  testWidgets('renders the location permission reference', (tester) async {
    await pumpLocation(tester, _LocationRepository());

    expect(find.text(t.location.title), findsOneWidget);
    expect(find.text(t.location.subtitle), findsOneWidget);
    expect(find.text(t.location.selectCity), findsOneWidget);
    expect(find.text(t.location.cityBengaluru), findsOneWidget);
    expect(find.text(t.location.cityMumbai), findsOneWidget);
    expect(find.text(t.location.cityDelhiNcr), findsOneWidget);
    expect(find.text(t.location.allowLocation), findsOneWidget);
    expect(find.text(t.location.skip), findsOneWidget);
  });

  testWidgets('denied permission shows the recovery banner', (tester) async {
    await pumpLocation(
      tester,
      _LocationRepository()..permission = LocationPermissionStatus.denied,
    );

    await tester.tap(find.text(t.location.allowLocation));
    await tester.pump();
    await tester.pump();

    expect(find.text(t.location.deniedTitle), findsOneWidget);
    expect(find.text(t.location.deniedBody), findsOneWidget);
  });

  testWidgets('skip completes setup and opens home', (tester) async {
    final repository = _LocationRepository();
    await pumpLocation(tester, repository);

    await tester.tap(find.text(t.location.skip));
    await tester.pump();
    await tester.pump();

    expect(find.text('home'), findsOneWidget);
    expect(repository.completed, isTrue);
  });
}

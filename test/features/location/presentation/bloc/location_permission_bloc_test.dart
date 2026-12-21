import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/utils/result.dart';
import 'package:venuza/features/location/domain/entities/location_permission_status.dart';
import 'package:venuza/features/location/domain/entities/venue_city.dart';
import 'package:venuza/features/location/domain/repositories/location_repository.dart';
import 'package:venuza/features/location/domain/use_cases/complete_location_setup_use_case.dart';
import 'package:venuza/features/location/domain/use_cases/request_location_permission_use_case.dart';
import 'package:venuza/features/location/presentation/bloc/location_permission_bloc.dart';
import 'package:venuza/features/location/presentation/bloc/location_permission_event.dart';
import 'package:venuza/features/location/presentation/bloc/location_permission_state.dart';

class _LocationRepository implements LocationRepository {
  LocationPermissionStatus permission = LocationPermissionStatus.granted;
  String? city;
  bool completed = false;
  bool granted = false;

  @override
  Future<Result<LocationPermissionStatus>> requestPermission() async {
    return Success(permission);
  }

  @override
  Future<Result<void>> saveSelectedCity(String cityId) async {
    city = cityId;
    return const Success(null);
  }

  @override
  Future<Result<String?>> selectedCity() async => Success(city);

  @override
  Future<Result<void>> completeSetup({required bool permissionGranted}) async {
    completed = true;
    granted = permissionGranted;
    return const Success(null);
  }

  @override
  Future<Result<bool>> isSetupCompleted() async => Success(completed);

  @override
  Future<Result<void>> clearSetup() async => const Success(null);
}

void main() {
  late _LocationRepository repository;

  setUp(() {
    repository = _LocationRepository();
  });

  LocationPermissionBloc buildBloc() {
    return LocationPermissionBloc(
      RequestLocationPermissionUseCase(repository),
      CompleteLocationSetupUseCase(repository),
    );
  }

  blocTest<LocationPermissionBloc, LocationPermissionState>(
    'selects a city and completes setup after permission is granted',
    build: buildBloc,
    act: (bloc) {
      bloc
        ..add(const LocationPermissionStarted())
        ..add(const LocationPermissionCitySelected(VenueCity.mumbai))
        ..add(const LocationPermissionAllowPressed());
    },
    verify: (bloc) {
      expect(bloc.state.isCompleted, isTrue);
      expect(repository.city, VenueCity.mumbai);
      expect(repository.granted, isTrue);
    },
  );

  blocTest<LocationPermissionBloc, LocationPermissionState>(
    'shows the denied state when permission is refused',
    build: () {
      repository.permission = LocationPermissionStatus.denied;
      return buildBloc();
    },
    act: (bloc) {
      bloc
        ..add(const LocationPermissionStarted())
        ..add(const LocationPermissionAllowPressed());
    },
    verify: (bloc) {
      expect(bloc.state.permissionDenied, isTrue);
      expect(bloc.state.permanentlyDenied, isFalse);
      expect(bloc.state.isCompleted, isFalse);
      expect(repository.completed, isFalse);
    },
  );

  blocTest<LocationPermissionBloc, LocationPermissionState>(
    'marks permanently denied when the OS reports it',
    build: () {
      repository.permission = LocationPermissionStatus.permanentlyDenied;
      return buildBloc();
    },
    act: (bloc) {
      bloc
        ..add(const LocationPermissionStarted())
        ..add(const LocationPermissionAllowPressed());
    },
    verify: (bloc) {
      expect(bloc.state.permissionDenied, isTrue);
      expect(bloc.state.permanentlyDenied, isTrue);
      expect(bloc.state.isCompleted, isFalse);
    },
  );

  blocTest<LocationPermissionBloc, LocationPermissionState>(
    'skip completes setup without granting permission',
    build: buildBloc,
    act: (bloc) {
      bloc
        ..add(const LocationPermissionStarted())
        ..add(const LocationPermissionSkipPressed());
    },
    verify: (bloc) {
      expect(bloc.state.isCompleted, isTrue);
      expect(repository.granted, isFalse);
    },
  );
}

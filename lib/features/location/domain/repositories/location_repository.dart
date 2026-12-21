import '../../../../core/utils/result.dart';
import '../entities/location_permission_status.dart';

/// Location setup contract used by use cases.
abstract interface class LocationRepository {
  Future<Result<LocationPermissionStatus>> requestPermission();

  Future<Result<void>> saveSelectedCity(String cityId);

  Future<Result<String?>> selectedCity();

  Future<Result<void>> completeSetup({required bool permissionGranted});

  Future<Result<bool>> isSetupCompleted();

  /// Clears city selection and location-setup completion flags.
  Future<Result<void>> clearSetup();
}

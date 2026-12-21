import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../domain/entities/location_permission_status.dart';

/// Platform boundary for requesting location permission.
abstract interface class LocationPermissionGateway {
  Future<LocationPermissionStatus> request();
}

/// Uses [permission_handler] so the OS prompt and denial states are real.
@LazySingleton(as: LocationPermissionGateway)
class LocationPermissionGatewayImpl implements LocationPermissionGateway {
  @override
  Future<LocationPermissionStatus> request() async {
    final current = await Permission.locationWhenInUse.status;
    if (current.isGranted) {
      return LocationPermissionStatus.granted;
    }
    if (current.isPermanentlyDenied || current.isRestricted) {
      return LocationPermissionStatus.permanentlyDenied;
    }

    final result = await Permission.locationWhenInUse.request();
    if (result.isGranted) {
      return LocationPermissionStatus.granted;
    }
    if (result.isPermanentlyDenied || result.isRestricted) {
      return LocationPermissionStatus.permanentlyDenied;
    }
    if (result.isDenied) {
      return LocationPermissionStatus.denied;
    }
    return LocationPermissionStatus.unavailable;
  }
}

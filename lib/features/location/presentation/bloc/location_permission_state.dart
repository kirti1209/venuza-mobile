import '../../../../core/error/failures.dart';
import '../../domain/entities/venue_city.dart';

enum LocationPermissionUiStatus {
  initial,
  ready,
  requesting,
  completing,
  completed,
  failure,
}

/// Immutable location-permission presentation state.
final class LocationPermissionState {
  const LocationPermissionState({
    this.status = LocationPermissionUiStatus.initial,
    this.selectedCityId = VenueCity.bengaluru,
    this.permissionDenied = false,
    this.permanentlyDenied = false,
    this.failure,
  });

  final LocationPermissionUiStatus status;
  final String selectedCityId;
  final bool permissionDenied;
  final bool permanentlyDenied;
  final Failure? failure;

  bool get isBusy =>
      status == LocationPermissionUiStatus.requesting ||
      status == LocationPermissionUiStatus.completing;

  bool get isCompleted => status == LocationPermissionUiStatus.completed;

  bool get hasFailure => failure != null;

  LocationPermissionState copyWith({
    LocationPermissionUiStatus? status,
    String? selectedCityId,
    bool? permissionDenied,
    bool? permanentlyDenied,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return LocationPermissionState(
      status: status ?? this.status,
      selectedCityId: selectedCityId ?? this.selectedCityId,
      permissionDenied: permissionDenied ?? this.permissionDenied,
      permanentlyDenied: permanentlyDenied ?? this.permanentlyDenied,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LocationPermissionState &&
        other.status == status &&
        other.selectedCityId == selectedCityId &&
        other.permissionDenied == permissionDenied &&
        other.permanentlyDenied == permanentlyDenied &&
        other.failure?.runtimeType == failure?.runtimeType &&
        other.failure?.message == failure?.message;
  }

  @override
  int get hashCode => Object.hash(
    status,
    selectedCityId,
    permissionDenied,
    permanentlyDenied,
    failure?.runtimeType,
    failure?.message,
  );
}

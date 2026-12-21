/// Events processed by [LocationPermissionBloc].
sealed class LocationPermissionEvent {
  const LocationPermissionEvent();
}

final class LocationPermissionStarted extends LocationPermissionEvent {
  const LocationPermissionStarted();
}

final class LocationPermissionCitySelected extends LocationPermissionEvent {
  const LocationPermissionCitySelected(this.cityId);

  final String cityId;
}

final class LocationPermissionAllowPressed extends LocationPermissionEvent {
  const LocationPermissionAllowPressed();
}

final class LocationPermissionSkipPressed extends LocationPermissionEvent {
  const LocationPermissionSkipPressed();
}

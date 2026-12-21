import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/location_permission_status.dart';
import '../../domain/use_cases/complete_location_setup_use_case.dart';
import '../../domain/use_cases/request_location_permission_use_case.dart';
import 'location_permission_event.dart';
import 'location_permission_state.dart';

/// Coordinates city selection, permission requests, and setup completion.
@injectable
class LocationPermissionBloc
    extends Bloc<LocationPermissionEvent, LocationPermissionState> {
  LocationPermissionBloc(this._requestPermission, this._completeSetup)
    : super(const LocationPermissionState()) {
    on<LocationPermissionStarted>(_onStarted);
    on<LocationPermissionCitySelected>(_onCitySelected);
    on<LocationPermissionAllowPressed>(
      _onAllowPressed,
      transformer: droppable(),
    );
    on<LocationPermissionSkipPressed>(_onSkipPressed, transformer: droppable());
  }

  final RequestLocationPermissionUseCase _requestPermission;
  final CompleteLocationSetupUseCase _completeSetup;

  void _onStarted(
    LocationPermissionStarted event,
    Emitter<LocationPermissionState> emit,
  ) {
    emit(
      state.copyWith(
        status: LocationPermissionUiStatus.ready,
        clearFailure: true,
      ),
    );
  }

  void _onCitySelected(
    LocationPermissionCitySelected event,
    Emitter<LocationPermissionState> emit,
  ) {
    if (state.isBusy || state.isCompleted) {
      return;
    }
    emit(state.copyWith(selectedCityId: event.cityId, clearFailure: true));
  }

  Future<void> _onAllowPressed(
    LocationPermissionAllowPressed event,
    Emitter<LocationPermissionState> emit,
  ) async {
    if (state.isBusy || state.isCompleted) {
      return;
    }
    emit(
      state.copyWith(
        status: LocationPermissionUiStatus.requesting,
        clearFailure: true,
      ),
    );
    final permission = await _requestPermission();
    await permission.fold(
      onFailure: (failure) async {
        emit(
          state.copyWith(
            status: LocationPermissionUiStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (status) async {
        if (status != LocationPermissionStatus.granted) {
          emit(
            state.copyWith(
              status: LocationPermissionUiStatus.ready,
              permissionDenied: true,
              permanentlyDenied:
                  status == LocationPermissionStatus.permanentlyDenied,
              clearFailure: true,
            ),
          );
          return;
        }
        await _complete(emit, permissionGranted: true);
      },
    );
  }

  Future<void> _onSkipPressed(
    LocationPermissionSkipPressed event,
    Emitter<LocationPermissionState> emit,
  ) async {
    if (state.isBusy || state.isCompleted) {
      return;
    }
    await _complete(emit, permissionGranted: false);
  }

  Future<void> _complete(
    Emitter<LocationPermissionState> emit, {
    required bool permissionGranted,
  }) async {
    emit(
      state.copyWith(
        status: LocationPermissionUiStatus.completing,
        clearFailure: true,
      ),
    );
    final result = await _completeSetup(
      cityId: state.selectedCityId,
      permissionGranted: permissionGranted,
    );
    result.fold(
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: LocationPermissionUiStatus.failure,
            failure: failure,
          ),
        );
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            status: LocationPermissionUiStatus.completed,
            permissionDenied: permissionGranted
                ? false
                : state.permissionDenied,
            clearFailure: true,
          ),
        );
      },
    );
  }
}

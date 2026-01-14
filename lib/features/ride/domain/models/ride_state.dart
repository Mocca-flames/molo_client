import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../google_maps/domain/models/map_location.dart';

part 'ride_state.freezed.dart';

enum RideStatus {
  idle,
  searchingPickup,
  searchingDropoff,
  calculatingRoute,
  creatingOrder,
  success,
  error,
}

enum RideUIFlow {
  idle,               // initial UI
  selectingPickup,    // user editing pickup
  selectingDropoff,   // user editing dropoff
  searching,          // autocomplete overlay open
  routePreview,       // both locations selected
}

@freezed
sealed class RideState with _$RideState {
  const factory RideState({
    @Default(null) MapLocation? pickupLocation,
    @Default(null) MapLocation? dropoffLocation,
    @Default(null) MapLocation? currentLocation,

    // BUSINESS FLOW
    @Default(RideStatus.idle) RideStatus status,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,

    // UI FLOW
    @Default(RideUIFlow.idle) RideUIFlow flow,
    @Default(false) bool isDraggingMap,

    // UI-only fields
    @Default(1) int passengerCount,
    @Default('standard') String vehicleType,
    @Default('') String specialInstructions,

    // Backend
    @Default(null) String? clientId,
  }) = _RideState;
}

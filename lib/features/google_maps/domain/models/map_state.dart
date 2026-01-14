import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'map_location.dart';

part 'map_state.freezed.dart';

enum MapMode {
  idle,
  selectingPickup,
  selectingDropoff,
  trackingDriver,
  liveTracking,
}

@freezed
sealed class MapState with _$MapState {
  const factory MapState({
    GoogleMapController? controller,
    @Default(MapMode.idle) MapMode mode,
    MapLocation? currentLocation,
    MapLocation? pickupLocation,
    MapLocation? dropoffLocation,
    MapLocation? driverLocation,
    @Default({}) Set<Marker> markers,
    @Default({}) Set<Polyline> polylines,
    @Default({}) Set<Circle> circles,
    CameraPosition? currentCameraPosition,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _MapState;
}

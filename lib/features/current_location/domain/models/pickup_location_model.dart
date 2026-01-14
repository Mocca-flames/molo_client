import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';

part 'pickup_location_model.freezed.dart';
part 'pickup_location_model.g.dart';

@freezed
sealed class PickupLocation with _$PickupLocation {
  const PickupLocation._(); // <-- REQUIRED FOR CUSTOM METHODS

  const factory PickupLocation({
    required double latitude,
    required double longitude,
    required String formattedAddress,
  }) = _PickupLocation;

  factory PickupLocation.fromJson(Map<String, dynamic> json) =>
      _$PickupLocationFromJson(json);

  MapLocation toMapLocation() => MapLocation(
        latitude: latitude,
        longitude: longitude,
        address: formattedAddress,
        placeName: formattedAddress,
      );
}

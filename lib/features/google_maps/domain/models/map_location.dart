import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'map_location.freezed.dart';
part 'map_location.g.dart';

@freezed
sealed class MapLocation with _$MapLocation {
  const MapLocation._();
  
  const factory MapLocation({
    required double latitude,
    required double longitude,
    String? address,
    String? placeName,
    @Default(false) bool isCurrentLocation,
  }) = _MapLocation;

  factory MapLocation.fromJson(Map<String, dynamic> json) => 
      _$MapLocationFromJson(json);

  LatLng toLatLng() => LatLng(latitude, longitude);
  
  factory MapLocation.fromLatLng(LatLng latLng, {String? address, String? placeName}) =>
      MapLocation(
        latitude: latLng.latitude,
        longitude: latLng.longitude,
        address: address,
        placeName: placeName,
      );
}
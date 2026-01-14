import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';

extension LatLngExtensions on LatLng {
  MapLocation toMapLocation({String? address, String? placeName}) {
    return MapLocation(
      latitude: latitude,
      longitude: longitude,
      address: address,
      placeName: placeName,
    );
  }
}
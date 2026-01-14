import 'dart:math';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';

/// Calculates the geodesic distance between two MapLocation points using the Haversine formula.
/// Returns the distance in kilometers.
double calculateDistanceKm(MapLocation p1, MapLocation p2) {
  const double earthRadiusKm = 6371; // Radius of the Earth in kilometers

  double lat1Rad = _degreesToRadians(p1.latitude);
  double lon1Rad = _degreesToRadians(p1.longitude);
  double lat2Rad = _degreesToRadians(p2.latitude);
  double lon2Rad = _degreesToRadians(p2.longitude);

  double dLat = lat2Rad - lat1Rad;
  double dLon = lon2Rad - lon1Rad;

  double a = sin(dLat / 2) * sin(dLat / 2) +
      cos(lat1Rad) * cos(lat2Rad) *
          sin(dLon / 2) * sin(dLon / 2);
  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  return earthRadiusKm * c;
}

double _degreesToRadians(double degrees) {
  return degrees * pi / 180;
}
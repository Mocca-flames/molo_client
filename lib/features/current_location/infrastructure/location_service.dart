import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart'; // Assuming geocoding package is available
import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:molo_client/features/current_location/domain/models/pickup_location_model.dart';

part 'location_service.g.dart';

/// A service to handle all location-related infrastructure tasks:
/// permission, service status, coordinate fetching, and reverse geocoding.
class LocationService {
  var logger = Logger(printer: PrettyPrinter());

  /// Checks if location services are enabled.
  Future<bool> isServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Checks the current location permission status.
  Future<LocationPermission> checkPermissionStatus() async {
    return await Geolocator.checkPermission();
  }

  /// Requests location permission from the user.
  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }

  /// Fetches the current device coordinates and performs reverse geocoding.
  Future<PickupLocation> fetchAndGeocodeCurrentLocation() async {
    // 1. Get raw position
    logger.e("Fetching current position with high accuracy.");
    final Position position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    // 2. Perform reverse geocoding
    final List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isEmpty) {
      logger.e("Could not reverse geocode coordinates.");
      throw Exception("Could not reverse geocode coordinates.");
    }

    final Placemark placemark = placemarks.first;

    // 3. Format address string
    final formattedAddress = [
      placemark.street,
      placemark.subLocality,
      placemark.locality,
      placemark.country,
    ].where((element) => element != null && element.isNotEmpty).join(', ');

    // 4. Return PickupLocation model
    return PickupLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      formattedAddress: formattedAddress,
    );
  }

  /// Fetches a stream of current device coordinates.
  /// This method does not perform permission checks itself, assuming they are handled
  /// by the caller (e.g., LocationController).
  Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    );
  }
}

@Riverpod(keepAlive: true)
LocationService locationService(Ref ref) {
  return LocationService();
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:geolocator/geolocator.dart';
import '../domain/models/map_location.dart';

part 'location_service.g.dart';

@riverpod
class LocationService extends _$LocationService {
  @override
  Stream<MapLocation> build() async* {
    final permission = await _checkPermission();
    if (!permission) {
      throw Exception('Location permission denied');
    }

    await for (final position in Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    )) {
      yield MapLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        isCurrentLocation: true,
      );
    }
  }

  Future<bool> _checkPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
           permission != LocationPermission.deniedForever;
  }

  Future<MapLocation?> getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition();
      return MapLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        isCurrentLocation: true,
      );
    } catch (e) {
      return null;
    }
  }
}
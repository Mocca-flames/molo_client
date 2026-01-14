import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:molo_client/features/current_location/application/location_controller.dart';
import 'package:molo_client/features/current_location/infrastructure/location_service.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';

part 'map_location_provider.g.dart';

/// A stream provider that emits the user's current location as a MapLocation.
/// It uses the robust LocationController to handle permissions and initial fetch,
/// then listens to a stream of position updates from the LocationService.
@riverpod
Stream<MapLocation> mapLocationStream(Ref ref) async* {
  // Watch the LocationController. This will handle the initial permission checks
  // and fetch the first location. If it fails, the stream will not start.
  final initialLocation = await ref.watch(locationControllerProvider.future);
  
  // Yield the initial location obtained by LocationController
  yield MapLocation(
    latitude: initialLocation.latitude,
    longitude: initialLocation.longitude,
    address: initialLocation.formattedAddress,
    isCurrentLocation: true,
  );

  // Get the location service instance
  final locationService = ref.read(locationServiceProvider);

  // Listen to the position stream and convert to MapLocation
  await for (final position in locationService.getPositionStream()) {
    yield MapLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      isCurrentLocation: true,
    );
  }
}
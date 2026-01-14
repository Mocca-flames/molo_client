import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../google_maps/application/google_map_notifier.dart';
import '../../../google_maps/domain/models/map_state.dart';
import '../../../google_maps/domain/models/map_location.dart';
import '../../../google_maps/presentation/widgets/reusable_google_map.dart';
import '../../../google_maps/application/map_service.dart';
import '../../application/ride_notifier.dart';
import '../../application/bottom_sheet_height_provider.dart';

class RideMapWidget extends ConsumerWidget {
  const RideMapWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rideState = ref.watch(rideProvider);
    final bottomSheetHeight = ref.watch(bottomSheetHeightProvider);

    // Create markers from ride state
    final Set<Marker> markers = {};

    if (rideState.pickupLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('pickup'),
          position: rideState.pickupLocation!.toLatLng(),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: InfoWindow(
            title: 'Pickup',
            snippet: rideState.pickupLocation!.address,
          ),
        ),
      );
    }

    if (rideState.dropoffLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('dropoff'),
          position: rideState.dropoffLocation!.toLatLng(),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(
            title: 'Dropoff',
            snippet: rideState.dropoffLocation!.address,
          ),
        ),
      );
    }

    // Use user's location from MapService if available, otherwise use pickup location or default
    final userLocation = ref.watch(mapServiceProvider).getUserLocation();
    final initialPosition =
        rideState.pickupLocation?.toLatLng() ??
        userLocation ??
        const LatLng(-33.8688, 151.2093);

    return ReusableGoogleMap(
      initialPosition: initialPosition,
      initialZoom:
          5.0, // Setting to a global view zoom to ensure wide initial view
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      initialMode: MapMode.idle,
      onMapReady: () {
        if (markers.length > 1) {
          // Only fit bounds if there are multiple markers
          final locations = markers.map((m) => m.position).toList();
          ref
              .read(googleMapProvider.notifier)
              .fitToLocations(locations, paddingBottom: bottomSheetHeight);
        } else if (markers.length == 1) {
          // Single marker - use fixed zoom
          final location = MapLocation.fromLatLng(markers.first.position);
          ref
              .read(googleMapProvider.notifier)
              .moveToLocation(
                location,
                zoom: 16.0,
                paddingBottom: bottomSheetHeight,
              );
        } else if (userLocation != null) {
          // No markers - center on user with fixed zoom
          final location = MapLocation(
            latitude: userLocation.latitude,
            longitude: userLocation.longitude,
            address: 'Your Location',
          );
          ref
              .read(googleMapProvider.notifier)
              .moveToLocation(
                location,
                zoom: 14.0,
                paddingBottom: bottomSheetHeight,
              );
        }
      },
    );
  }
}

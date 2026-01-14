import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../application/google_map_notifier.dart';
import '../../domain/models/map_state.dart';

class ReusableGoogleMap extends ConsumerWidget {
  final LatLng initialPosition;
  final double initialZoom;
  final bool myLocationEnabled;
  final bool myLocationButtonEnabled;
  final MapMode initialMode;
  final VoidCallback? onMapReady;

  const ReusableGoogleMap({
    super.key,
    this.initialPosition = const LatLng(-33.8688, 151.2093),
    this.initialZoom = 12.0,
    this.myLocationEnabled = true,
    this.myLocationButtonEnabled = true,
    this.initialMode = MapMode.idle,
    this.onMapReady,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mapState = ref.watch(googleMapProvider);

    return GoogleMap(
      onMapCreated: (controller) {
        ref.read(googleMapProvider.notifier).onMapCreated(controller);
        ref.read(googleMapProvider.notifier).setMode(initialMode);
        onMapReady?.call();
      },
      initialCameraPosition: CameraPosition(
        target: initialPosition,
        zoom: initialZoom,
      ),
      markers: mapState.markers,
      polylines: mapState.polylines,
      circles: mapState.circles,
      myLocationEnabled: myLocationEnabled,
      myLocationButtonEnabled: myLocationButtonEnabled,
      onTap: (position) {
        ref.read(googleMapProvider.notifier).onMapTap(position);
      },
      mapType: MapType.normal,
      compassEnabled: true,
      zoomControlsEnabled: false,
    );
  }
}
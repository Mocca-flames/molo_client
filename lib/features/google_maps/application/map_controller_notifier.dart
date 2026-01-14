import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';
import 'map_service.dart';

part 'map_controller_notifier.g.dart';

@riverpod
class MapControllerNotifier extends _$MapControllerNotifier {
  @override
  void build() {
    // Read the service BEFORE setting up onDispose
    final mapService = ref.read(mapServiceProvider);

    ref.onDispose(() {
      // Now use the stored reference, not ref.read()
      mapService.dispose();
    });
  }

  void setController(GoogleMapController controller) {
    ref.read(mapServiceProvider).setController(controller);
  }

  Future<void> animateCamera(CameraUpdate update) async {
    final controller = ref.read(mapServiceProvider).getController();
    await controller?.animateCamera(update);
  }

  Future<void> moveTo(LatLng position, {double zoom = 15.0}) async {
    await animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: position, zoom: zoom),
      ),
    );
  }

  Future<void> fitBounds(LatLngBounds bounds, {double padding = 50}) async {
    await animateCamera(CameraUpdate.newLatLngBounds(bounds, padding));
  }
}

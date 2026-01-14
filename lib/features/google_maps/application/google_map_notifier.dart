import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../domain/models/map_state.dart';
import '../domain/models/map_location.dart';
import 'map_controller_notifier.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import '../infrastructure/google_maps_repository.dart';

part 'google_map_notifier.g.dart';

@riverpod
class GoogleMapNotifier extends _$GoogleMapNotifier {
  @override
  MapState build() {
    return const MapState();
  }

  // ===== Map Controller =====
  void onMapCreated(GoogleMapController controller) {
    ref.read(mapControllerProvider.notifier).setController(controller);
    state = state.copyWith(controller: controller);
  }

  // ===== Mode Management =====
  void setMode(MapMode mode) {
    state = state.copyWith(mode: mode);
  }

  // ===== Location Management =====
  void setCurrentLocation(MapLocation location) {
    state = state.copyWith(
      currentLocation: location.copyWith(isCurrentLocation: true),
    );
    _updateMarkers();
  }

  void setPickupLocation(MapLocation location) {
    state = state.copyWith(pickupLocation: location);
    _updateMarkers();
    if (state.dropoffLocation != null) {
      _drawRoute();
    }
  }

  void setDropoffLocation(MapLocation location) {
    state = state.copyWith(dropoffLocation: location);
    _updateMarkers();
    if (state.pickupLocation != null) {
      _drawRoute();
    }
  }

  void setDriverLocation(MapLocation location) {
    state = state.copyWith(driverLocation: location);
    _updateMarkers();
  }

  void clearLocations() {
    state = state.copyWith(
      pickupLocation: null,
      dropoffLocation: null,
      driverLocation: null,
      markers: {},
      polylines: {},
      circles: {},
    );
  }

  // ===== Marker Management =====
  void _updateMarkers() {
    final markers = <Marker>{};

    // Current location marker
    if (state.currentLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('current_location'),
          position: state.currentLocation!.toLatLng(),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: InfoWindow(
            title: 'Your Location',
            snippet: state.currentLocation!.address,
          ),
        ),
      );
    }

    // Pickup location marker
    if (state.pickupLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('pickup'),
          position: state.pickupLocation!.toLatLng(),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: InfoWindow(
            title: 'Pickup',
            snippet: state.pickupLocation!.address,
          ),
        ),
      );
    }

    // Dropoff location marker
    if (state.dropoffLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('dropoff'),
          position: state.dropoffLocation!.toLatLng(),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(
            title: 'Dropoff',
            snippet: state.dropoffLocation!.address,
          ),
        ),
      );
    }

    // Driver location marker
    if (state.driverLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('driver'),
          position: state.driverLocation!.toLatLng(),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueOrange,
          ),
          infoWindow: const InfoWindow(title: 'Driver'),
          rotation: 0, // Update with actual bearing
        ),
      );
    }

    state = state.copyWith(markers: markers);
  }

  // ===== Route Drawing =====
  Future<void> _drawRoute() async {
    if (state.pickupLocation == null || state.dropoffLocation == null) return;

    state = state.copyWith(isLoading: true);

    final repository = ref.read(googleMapsRepositoryProvider);
    final encodedPolyline = await repository.getRouteCoordinates(
      state.pickupLocation!.toLatLng(),
      state.dropoffLocation!.toLatLng(),
    );

    if (encodedPolyline != null) {
      // decodePolyline is now a static method — call it with the class
      final result = PolylinePoints.decodePolyline(encodedPolyline);
      final routePoints = result
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();

      final polylines = <Polyline>{
        Polyline(
          polylineId: const PolylineId('route'),
          points: routePoints,
          color: const Color(0xFF2196F3),
          width: 5,
        ),
      };

      state = state.copyWith(polylines: polylines, isLoading: false);
    } else {
      // Fallback to straight line if API fails
      final polylines = <Polyline>{
        Polyline(
          polylineId: const PolylineId('route'),
          points: [
            state.pickupLocation!.toLatLng(),
            state.dropoffLocation!.toLatLng(),
          ],
          color: const Color(0xFF2196F3),
          width: 5,
        ),
      };
      state = state.copyWith(polylines: polylines, isLoading: false);
    }

    // Fit bounds to show both locations
    _fitBoundsToLocations([
      state.pickupLocation!.toLatLng(),
      state.dropoffLocation!.toLatLng(),
    ]);
  }

  Future<void> _fitBoundsToLocations(List<LatLng> locations) async {
    if (locations.isEmpty) return;

    double minLat = locations.first.latitude;
    double maxLat = locations.first.latitude;
    double minLng = locations.first.longitude;
    double maxLng = locations.first.longitude;

    for (final loc in locations) {
      if (loc.latitude < minLat) minLat = loc.latitude;
      if (loc.latitude > maxLat) maxLat = loc.latitude;
      if (loc.longitude < minLng) minLng = loc.longitude;
      if (loc.longitude > maxLng) maxLng = loc.longitude;
    }

    final bounds = LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );

    await ref.read(mapControllerProvider.notifier).fitBounds(bounds);
  }

  // ===== Camera Control =====
  Future<void> moveToLocation(
    MapLocation location, {
    double zoom = 12.0,
    double paddingBottom = 0.0,
  }) async {
    final mapController = state.controller;
    if (mapController == null) return;

    await mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: location.toLatLng(), zoom: zoom),
      ),
    );
  }

  Future<void> fitToLocations(
    List<LatLng> locations, {
    double padding = 50.0,
    double paddingBottom = 0.0,
  }) async {
    if (locations.isEmpty) return;

    double minLat = locations.first.latitude;
    double maxLat = locations.first.latitude;
    double minLng = locations.first.longitude;
    double maxLng = locations.first.longitude;

    for (final loc in locations) {
      if (loc.latitude < minLat) minLat = loc.latitude;
      if (loc.latitude > maxLat) maxLat = loc.latitude;
      if (loc.longitude < minLng) minLng = loc.longitude;
      if (loc.longitude > maxLng) maxLng = loc.longitude;
    }

    final bounds = LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );

    final mapController = state.controller;
    if (mapController == null) return;

    await mapController.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, padding),
    );
    // Since setPadding is not available, we rely solely on the CameraUpdate padding.
    // The previous implementation used paddingBottom for this.
    // We cannot adjust padding dynamically without changing the CameraUpdate.
    // We rely on the padding parameter in newLatLngBounds to include the bottom padding.
  }

  // ===== Tap Handler =====
  Future<void> onMapTap(LatLng position) async {
    // Fetch address for the tapped location
    final repository = ref.read(googleMapsRepositoryProvider);
    final address = await repository.getAddressFromLatLng(position);

    final location = MapLocation.fromLatLng(position, address: address);

    switch (state.mode) {
      case MapMode.selectingPickup:
        setPickupLocation(location);
        setMode(MapMode.idle);
        break;
      case MapMode.selectingDropoff:
        setDropoffLocation(location);
        setMode(MapMode.idle);
        break;
      default:
        break;
    }
  }

  // ===== Getters for Order Creation =====
}

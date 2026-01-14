// ==================== MODELS ====================
// lib/features/google_maps/domain/models/map_location.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'map_location.freezed.dart';
part 'map_location.g.dart';

@freezed
class MapLocation with _$MapLocation {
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

// ==================== MAP STATE ====================
// lib/features/google_maps/domain/models/map_state.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'map_location.dart';

part 'map_state.freezed.dart';

enum MapMode {
  idle,
  selectingPickup,
  selectingDropoff,
  trackingDriver,
  liveTracking,
}

@freezed
class MapState with _$MapState {
  const factory MapState({
    GoogleMapController? controller,
    @Default(MapMode.idle) MapMode mode,
    MapLocation? currentLocation,
    MapLocation? pickupLocation,
    MapLocation? dropoffLocation,
    MapLocation? driverLocation,
    @Default({}) Set<Marker> markers,
    @Default({}) Set<Polyline> polylines,
    @Default({}) Set<Circle> circles,
    CameraPosition? currentCameraPosition,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _MapState;
}

// ==================== MAP CONTROLLER NOTIFIER ====================
// lib/features/google_maps/application/map_controller_notifier.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';

part 'map_controller_notifier.g.dart';

@riverpod
class MapControllerNotifier extends _$MapControllerNotifier {
  GoogleMapController? _controller;
  
  @override
  GoogleMapController? build() {
    ref.onDispose(() {
      _controller?.dispose();
    });
    return null;
  }

  void setController(GoogleMapController controller) {
    _controller = controller;
    state = controller;
  }

  Future<void> animateCamera(CameraUpdate update) async {
    await _controller?.animateCamera(update);
  }

  Future<void> moveTo(LatLng position, {double zoom = 15.0}) async {
    await animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: position, zoom: zoom),
      ),
    );
  }

  Future<void> fitBounds(LatLngBounds bounds, {double padding = 50}) async {
    await animateCamera(
      CameraUpdate.newLatLngBounds(bounds, padding),
    );
  }
}

// ==================== MAIN MAP STATE NOTIFIER ====================
// lib/features/google_maps/application/google_map_notifier.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../domain/models/map_state.dart';
import '../domain/models/map_location.dart';
import 'map_controller_notifier.dart';

part 'google_map_notifier.g.dart';

@riverpod
class GoogleMapNotifier extends _$GoogleMapNotifier {
  @override
  MapState build() {
    return const MapState();
  }

  // ===== Map Controller =====
  void onMapCreated(GoogleMapController controller) {
    ref.read(mapControllerNotifierProvider.notifier).setController(controller);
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
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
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
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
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

    // TODO: Integrate with your routing service (Google Directions API, etc.)
    // For now, draw a simple straight line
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

    state = state.copyWith(polylines: polylines);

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

    await ref.read(mapControllerNotifierProvider.notifier).fitBounds(bounds);
  }

  // ===== Camera Control =====
  Future<void> moveToLocation(MapLocation location, {double zoom = 15.0}) async {
    await ref.read(mapControllerNotifierProvider.notifier)
        .moveTo(location.toLatLng(), zoom: zoom);
  }

  // ===== Tap Handler =====
  void onMapTap(LatLng position) {
    final location = MapLocation.fromLatLng(position);
    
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
}

// ==================== LOCATION SERVICE ====================
// lib/features/google_maps/infrastructure/location_service.dart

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

// ==================== REUSABLE MAP WIDGET ====================
// lib/features/google_maps/presentation/widgets/reusable_google_map.dart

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
    final mapState = ref.watch(googleMapNotifierProvider);

    return GoogleMap(
      onMapCreated: (controller) {
        ref.read(googleMapNotifierProvider.notifier).onMapCreated(controller);
        ref.read(googleMapNotifierProvider.notifier).setMode(initialMode);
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
        ref.read(googleMapNotifierProvider.notifier).onMapTap(position);
      },
      mapType: MapType.normal,
      compassEnabled: true,
      zoomControlsEnabled: false,
    );
  }
}

// ==================== MAP SCREEN EXAMPLE ====================
// lib/features/google_maps/presentation/screens/google_map_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/google_map_notifier.dart';
import '../../application/location_service.dart';
import '../../domain/models/map_state.dart';
import '../widgets/reusable_google_map.dart';

class GoogleMapScreen extends ConsumerWidget {
  const GoogleMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mapState = ref.watch(googleMapNotifierProvider);
    final locationStream = ref.watch(locationServiceProvider);

    // Listen to location updates
    locationStream.whenData((location) {
      ref.read(googleMapNotifierProvider.notifier).setCurrentLocation(location);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () async {
              final location = await ref
                  .read(locationServiceProvider.notifier)
                  .getCurrentLocation();
              if (location != null) {
                ref.read(googleMapNotifierProvider.notifier)
                    .moveToLocation(location);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              ref.read(googleMapNotifierProvider.notifier).clearLocations();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          ReusableGoogleMap(
            myLocationEnabled: true,
            onMapReady: () async {
              final location = await ref
                  .read(locationServiceProvider.notifier)
                  .getCurrentLocation();
              if (location != null) {
                ref.read(googleMapNotifierProvider.notifier)
                    .setCurrentLocation(location);
              }
            },
          ),
          
          // Mode indicator
          if (mapState.mode != MapMode.idle)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _getModeText(mapState.mode),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          
          // Bottom control panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomControlPanel(),
          ),
        ],
      ),
    );
  }

  String _getModeText(MapMode mode) {
    switch (mode) {
      case MapMode.selectingPickup:
        return 'Tap on map to select pickup location';
      case MapMode.selectingDropoff:
        return 'Tap on map to select dropoff location';
      case MapMode.trackingDriver:
        return 'Tracking driver...';
      case MapMode.liveTracking:
        return 'Live tracking enabled';
      default:
        return '';
    }
  }
}

class _BottomControlPanel extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mapState = ref.watch(googleMapNotifierProvider);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ref.read(googleMapNotifierProvider.notifier)
                            .setMode(MapMode.selectingPickup);
                      },
                      icon: const Icon(Icons.location_on),
                      label: const Text('Select Pickup'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ref.read(googleMapNotifierProvider.notifier)
                            .setMode(MapMode.selectingDropoff);
                      },
                      icon: const Icon(Icons.location_on),
                      label: const Text('Select Dropoff'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              
              if (mapState.pickupLocation != null || 
                  mapState.dropoffLocation != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (mapState.pickupLocation != null)
                        _LocationCard(
                          title: 'Pickup',
                          address: mapState.pickupLocation!.address ?? 
                                   'Lat: ${mapState.pickupLocation!.latitude.toStringAsFixed(4)}, '
                                   'Lng: ${mapState.pickupLocation!.longitude.toStringAsFixed(4)}',
                          color: Colors.green,
                        ),
                      if (mapState.dropoffLocation != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: _LocationCard(
                            title: 'Dropoff',
                            address: mapState.dropoffLocation!.address ?? 
                                     'Lat: ${mapState.dropoffLocation!.latitude.toStringAsFixed(4)}, '
                                     'Lng: ${mapState.dropoffLocation!.longitude.toStringAsFixed(4)}',
                            color: Colors.red,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  final String title;
  final String address;
  final Color color;

  const _LocationCard({
    required this.title,
    required this.address,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(Icons.location_on, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  address,
                  style: const TextStyle(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
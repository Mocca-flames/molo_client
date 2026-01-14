import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

final mapServiceProvider = Provider<MapService>((ref) => MapService());

class MapService {
  GoogleMapController? _controller;
  bool _isInitialized = false;
  Completer<void>? _initializationCompleter;
  LatLng? _userLocation;

  MapService();

  /// Initializes the map service
  Future<void> initialize() async {
    if (_isInitialized) return;

    _initializationCompleter = Completer<void>();
    _isInitialized = true;
    _initializationCompleter?.complete();
  }

  /// Waits for the service to be initialized
  Future<void> waitForInitialization() async {
    if (_isInitialized) return;
    await _initializationCompleter?.future;
  }

  /// Sets the GoogleMapController
  void setController(GoogleMapController controller) {
    _controller = controller;
  }

  /// Gets the current GoogleMapController
  GoogleMapController? getController() => _controller;

  /// Sets the user's current location
  void setUserLocation(LatLng location) {
    _userLocation = location;
  }

  /// Gets the user's current location
  LatLng? getUserLocation() => _userLocation;

  /// Pre-caches map tiles for a specific location
  Future<void> preCacheTiles(LatLng center, {double zoom = 15.0}) async {
    if (_controller == null) return;

    try {
      // Move camera to center to trigger tile loading
      await _controller!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: center, zoom: zoom),
        ),
      );

      // Add a small delay to allow tiles to load
      await Future.delayed(const Duration(milliseconds: 200));
    } catch (e) {
      if (kDebugMode) {
        print('Error pre-caching tiles: $e');
      }
    }
  }

  /// Disposes the controller
  void dispose() {
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
    _initializationCompleter = null;
  }
}

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/models/pickup_location_model.dart';
import '../infrastructure/denial_counter_service.dart';
import '../infrastructure/location_service.dart';

part 'location_controller.g.dart';

@riverpod
class LocationController extends _$LocationController {
  @override
  FutureOr<PickupLocation> build() async {
    // Attempt to fetch location on initialization
    return _fetchLocation();
  }

  Future<PickupLocation> _fetchLocation() async {
    final locationService = ref.read(locationServiceProvider);
    final denialService = ref.read(denialCounterServiceProvider);

    // 0. Check strict denial limit
    if (denialService.getDenialCount() >= 4) {
      await _exitApp();
      throw const LocationPermissionDeniedException();
    }

    // 1. Check Service Status
    final isServiceEnabled = await locationService.isServiceEnabled();
    if (!isServiceEnabled) {
      throw const LocationServiceDisabledException();
    }

    // 2. Check Permission Status
    LocationPermission permission = await locationService.checkPermissionStatus();

    if (permission == LocationPermission.denied) {
      permission = await locationService.requestPermission();

      if (permission == LocationPermission.denied) {
        // Increment denial count
        final newCount = await denialService.incrementDenialCount();
        
        if (newCount >= 4) {
          await _exitApp();
        }
        
        throw const LocationPermissionDeniedException();
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw const LocationPermissionPermanentlyDeniedException();
    }

    // 3. Fetch and Geocode
    return await locationService.fetchAndGeocodeCurrentLocation();
  }

  /// Public method to retry fetching the location (e.g., after enabling service)
  Future<void> retry() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchLocation());
  }

  Future<void> _exitApp() async {
    if (Platform.isAndroid) {
      await SystemNavigator.pop();
    } else {
      exit(0);
    }
  }
}

// Custom Exceptions
class LocationServiceDisabledException implements Exception {
  const LocationServiceDisabledException();
  @override
  String toString() => 'Location services are disabled. Please enable them to proceed.';
}

class LocationPermissionDeniedException implements Exception {
  const LocationPermissionDeniedException();
  @override
  String toString() => 'Location permissions are denied.';
}

class LocationPermissionPermanentlyDeniedException implements Exception {
  const LocationPermissionPermanentlyDeniedException();
  @override
  String toString() => 'Location permissions are permanently denied. Please enable them in settings.';
}
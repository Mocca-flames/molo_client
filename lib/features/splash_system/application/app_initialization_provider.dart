import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

import '../../../config/api/api_config_provider.dart';
import '../../auth/application/auth_notifier.dart';
import '../../google_maps/application/map_service.dart';
import '../../notification/application/notification_provider.dart';

/// Provider that orchestrates all app initialization tasks
/// This ensures all necessary resources are loaded before the app proceeds
final appInitializationProvider = FutureProvider<void>((ref) async {
  // Introduce a minimum delay to ensure the splash screen is visible
  // Wait for API configuration to be loaded
  await ref.watch(apiBaseUrlProvider.future);

  // Auth check: Wait for the AuthNotifier to complete its initial build/check
  await ref.watch(authNotifierProvider.future);

  // Initialize FCM and update token
  await ref
      .read(notificationNotifierProvider.notifier)
      .initializeNotifications();

  // Initialize map service
  await ref.read(mapServiceProvider).initialize();

  // Get user's current location and pre-cache tiles
  try {
    // Check if location services are enabled
    final isServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isServiceEnabled) {
      if (kDebugMode) {
        print('Location services are disabled, using default location');
      }
      final defaultLocation = const LatLng(-33.8688, 151.2093); // Sydney coordinates
      await ref.read(mapServiceProvider).preCacheTiles(defaultLocation);
    } else {
      // Check and request permission if needed
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      // Store and pre-cache tiles for user's current location
      final currentLocation = LatLng(position.latitude, position.longitude);
      ref.read(mapServiceProvider).setUserLocation(currentLocation);
      await ref.read(mapServiceProvider).preCacheTiles(currentLocation);

      if (kDebugMode) {
        print('Pre-cached tiles for user location: ${position.latitude}, ${position.longitude}');
      }
    }
  } catch (e) {
    if (kDebugMode) {
      print('Error getting user location or pre-caching map tiles: $e');
    }
    // Fallback to default location if there's an error
    final defaultLocation = const LatLng(-33.8688, 151.2093); // Sydney coordinates
    await ref.read(mapServiceProvider).preCacheTiles(defaultLocation);
  }

  // - Other async setup tasks
});

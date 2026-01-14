import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../google_maps/domain/models/map_location.dart';
import '../../google_maps/infrastructure/google_maps_repository.dart';

part 'ride_search_provider.g.dart';

/// Provider for the address string shown in MapPickerScreen
/// Modern approach: Use @riverpod instead of StateProvider for consistency
/// FIX: Changed from @riverpod.autoDispose to @riverpod (it is autoDispose by default)
@riverpod
class MapPickerAddress extends _$MapPickerAddress {
  @override
  String build() => '';

  void setAddress(String address) {
    state = address;
  }

  void clear() {
    state = '';
  }
}

/// Search notifier for autocomplete suggestions and reverse geocoding
@riverpod
class RideSearch extends _$RideSearch {
  @override
  List<Map<String, dynamic>> build() => [];

  /// Search for location suggestions based on query
  Future<void> searchLocations(String query) async {
    if (query.isEmpty) {
      state = [];
      return;
    }

    final repo = ref.read(googleMapsRepositoryProvider);
    final results = await repo.getAutocompleteSuggestions(query);
    state = results;
  }

  /// Get detailed location info from a place ID
  Future<MapLocation?> selectLocation(String placeId) async {
    final repo = ref.read(googleMapsRepositoryProvider);
    return await repo.getPlaceDetails(placeId);
  }

  /// Convert LatLng coordinates to a MapLocation with address
  Future<MapLocation?> reverseGeocode(
    LatLng position, {
    bool updateAddressProvider = true,
  }) async {
    // Set loading state
    if (updateAddressProvider) {
      ref.read(mapPickerAddressProvider.notifier).setAddress('Searching...');
    }

    final repo = ref.read(googleMapsRepositoryProvider);
    final address = await repo.getAddressFromLatLng(position);

    if (address == null) {
      if (updateAddressProvider) {
        ref
            .read(mapPickerAddressProvider.notifier)
            .setAddress('Address not found');
      }
      return null;
    }

    if (updateAddressProvider) {
      ref.read(mapPickerAddressProvider.notifier).setAddress(address);
    }

    return MapLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      address: address,
      placeName: address, // Using address as place name for reverse geocoding
    );
  }

  /// Clear search results
  void clearSearchResults() {
    state = [];
  }

  /// Clear map picker address (delegates to MapPickerAddress provider)
  void clearMapPickerAddress() {
    ref.read(mapPickerAddressProvider.notifier).clear();
  }
}

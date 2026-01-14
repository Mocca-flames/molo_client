import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:molo_client/features/google_maps/infrastructure/location_service.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';
import '../../ride/application/ride_search_provider.dart';
import '../application/ride_notifier.dart';
import 'search/location_search_screen.dart';

class MapPickerScreen extends ConsumerStatefulWidget {
  final bool isPickup;

  const MapPickerScreen({required this.isPickup, super.key});

  @override
  ConsumerState<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends ConsumerState<MapPickerScreen> {
  LatLng? _center;
  bool _loading = true;
  Timer? _debounce;
  @override
  void initState() {
    super.initState();
    _loadInitialLocation();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadInitialLocation() async {
    final loc = await ref
        .read(locationServiceProvider.notifier)
        .getCurrentLocation();
    if (!mounted) return;

    setState(() {
      _center = LatLng(loc!.latitude, loc.longitude);
      _loading = false;
    });

    // Reverse geocode the initial location
    if (_center != null) {
      // Use reverseGeocode without updating address provider initially,
      // as we expect the map to move and trigger the debounced logic.
      // However, for immediate feedback, let's trigger the update.
      await _reverseGeocodeLocation(_center!);
    }
  }

  void _onCameraMove(CameraPosition pos) {
    _center = pos.target;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (_center != null) {
        _reverseGeocodeLocation(_center!);
      }
    });
  }

  Future<void> _reverseGeocodeLocation(LatLng position) async {
    await ref
        .read(rideSearchProvider.notifier)
        .reverseGeocode(position, updateAddressProvider: true);
  }

  Future<void> _confirm() async {
    if (_center == null) return;

    // Use reverseGeocode but disable address provider update since we are about to pop
    final details = await ref
        .read(rideSearchProvider.notifier)
        .reverseGeocode(_center!, updateAddressProvider: false);

    if (details == null) return;

    if (!mounted) return;
    Navigator.pop(context, details);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: _center!, zoom: 16),
            onCameraMove: _onCameraMove,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
          ),

          const Center(
            child: Icon(Icons.location_pin, size: 45, color: Colors.red),
          ),

          Positioned(
            top: 55,
            left: 20,
            right: 20,
            child: Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(40),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: InkWell(
                  onTap: _navigateToSearch,
                  child: _LocationText(isPickup: widget.isPickup),
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: _confirm,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text("Confirm Location"),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _navigateToSearch() async {
    final result = await Navigator.push<MapLocation>(
      context,
      MaterialPageRoute(
        builder: (context) => LocationSearchScreen(isPickup: widget.isPickup),
      ),
    );

    if (result != null && mounted) {
      // Handle result from LocationSearchScreen
      if (widget.isPickup) {
        ref.read(rideProvider.notifier).setPickupLocation(result);
      } else {
        ref.read(rideProvider.notifier).setDropoffLocation(result);
      }
      // Navigate back to the previous screen (RideScreen), as the location is now set.
      Navigator.pop(context, result);
    }
  }
}

class _LocationText extends ConsumerWidget {
  final bool isPickup;

  const _LocationText({required this.isPickup});

  String _getInitialText() {
    return isPickup ? "Set pickup location" : "Set drop-off location";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final geocodedAddress = ref.watch(mapPickerAddressProvider);
    final text = geocodedAddress.isEmpty ? _getInitialText() : geocodedAddress;

    return Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(minHeight: 24),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black87, fontSize: 16),
      ),
    );
  }
}

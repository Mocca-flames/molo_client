import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/google_map_notifier.dart';
import '../../domain/models/map_state.dart';
import '../widgets/reusable_google_map.dart';
import '../../application/map_location_provider.dart';

class GoogleMapScreen extends ConsumerWidget {
  const GoogleMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mapState = ref.watch(googleMapProvider);
    final mapLocationAsyncValue = ref.watch(mapLocationStreamProvider);

    // Listen to location updates
    mapLocationAsyncValue.whenData((location) {
      ref.read(googleMapProvider.notifier).setCurrentLocation(location);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () async {
              // The mapLocationStreamProvider already handles current location.
              // We can trigger a move to the latest known location if needed,
              // or rely on the stream to update the map.
              // For now, this button's functionality is implicitly handled by the stream.
            },
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              ref.read(googleMapProvider.notifier).clearLocations();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          ReusableGoogleMap(
            myLocationEnabled: true,
            onMapReady: () async {
              // The initial location is handled by mapLocationStreamProvider,
              // so we don't need to fetch it here again.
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
    final mapState = ref.watch(googleMapProvider);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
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
                        ref.read(googleMapProvider.notifier)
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
                        ref.read(googleMapProvider.notifier)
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
        color: color.withValues(alpha:0.1),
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
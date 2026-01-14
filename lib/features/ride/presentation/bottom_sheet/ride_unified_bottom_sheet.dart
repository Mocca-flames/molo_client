import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/ride/application/bottom_sheet_height_provider.dart';
import 'package:molo_client/features/ride/application/ride_notifier.dart';
import 'package:molo_client/features/current_location/infrastructure/location_service.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';
import 'package:molo_client/features/ride/presentation/search/location_search_screen.dart';
import 'package:molo_client/delivery/order/domain/models/service_type.dart';
import 'package:molo_client/features/ride/presentation/bottom_sheet/cost_estimation_bottom_sheet.dart';
import 'widgets/location_card.dart';

class RideUnifiedBottomSheet extends ConsumerStatefulWidget {
  final ServiceType serviceType;
  const RideUnifiedBottomSheet({super.key, required this.serviceType});

  @override
  ConsumerState<RideUnifiedBottomSheet> createState() =>
      _RideUnifiedBottomSheetState();
}

class _RideUnifiedBottomSheetState
    extends ConsumerState<RideUnifiedBottomSheet> {
  bool _initialized = false;
  String _pickupAddress = 'Getting your location...';
  bool _isLoadingLocation = true;
  bool _hasShownEstimation = false;
  bool _isShowingEstimation = false;

  late final DraggableScrollableController _draggableScrollableController;

  @override
  void initState() {
    super.initState();
    _draggableScrollableController = DraggableScrollableController();
    _draggableScrollableController.addListener(_onBottomSheetChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeCurrentLocation();
    });
  }

  @override
  void dispose() {
    _draggableScrollableController.removeListener(_onBottomSheetChanged);
    // REMOVED: ref.read(bottomSheetHeightProvider.notifier).reset();
    super.dispose();
  }

  void _onBottomSheetChanged() {
    final currentHeight = _draggableScrollableController.pixels;
    ref.read(bottomSheetHeightProvider.notifier).setHeight(currentHeight);
  }

  @override
  void didUpdateWidget(RideUnifiedBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  Future<void> _initializeCurrentLocation() async {
    if (_initialized) return;
    _initialized = true;

    try {
      final location = await ref
          .read(locationServiceProvider)
          .fetchAndGeocodeCurrentLocation();

      if (!mounted) return;

      final mapLocation = MapLocation(
        latitude: location.latitude,
        longitude: location.longitude,
        address: location.formattedAddress,
        isCurrentLocation: true,
      );

      ref.read(rideProvider.notifier).setPickupLocation(mapLocation);
      ref.read(rideProvider.notifier).setCurrentLocation(mapLocation);

      setState(() {
        _pickupAddress = location.formattedAddress;
        _isLoadingLocation = false;
      });

      debugPrint('✅ Location fetched: ${location.formattedAddress}');
    } catch (e) {
      debugPrint('❌ Error getting location: $e');
      if (mounted) {
        setState(() {
          _pickupAddress = 'Could not fetch location';
          _isLoadingLocation = false;
        });
      }
    }
  }

  void _openPickup() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LocationSearchScreen(isPickup: true),
      ),
    );
    // Reset flag when user returns from pickup screen
    // This allows re-triggering estimation if locations change
    if (mounted) {
      setState(() {
        _hasShownEstimation = false;
      });
    }
  }

  void _openDropoff() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LocationSearchScreen(isPickup: false),
      ),
    );
    // Reset flag when user returns from dropoff screen
    if (mounted) {
      setState(() {
        _hasShownEstimation = false;
      });
    }
  }

  Future<void> _showEstimationSheet() async {
    final rideState = ref.read(rideProvider);

    if (rideState.pickupLocation == null || rideState.dropoffLocation == null) {
      debugPrint('❌ Cannot show estimation: missing locations');
      return;
    }

    // Prevent multiple simultaneous shows
    if (_isShowingEstimation) {
      debugPrint('⚠️ Estimation sheet already showing');
      return;
    }

    debugPrint('✅ Auto-navigating to estimation sheet');

    setState(() {
      _isShowingEstimation = true;
    });

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: true,
      builder: (context) => CostEstimationBottomSheet(
        serviceType: widget.serviceType,
        pickupLocation: rideState.pickupLocation!,
        dropoffLocation: rideState.dropoffLocation!,
      ),
    );

    // Reset flags after the bottom sheet is dismissed
    if (mounted) {
      setState(() {
        _isShowingEstimation = false;
        _hasShownEstimation = true; // Mark as shown after dismissal
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final rideState = ref.watch(rideProvider);

    final bool isReady =
        rideState.pickupLocation != null && rideState.dropoffLocation != null;

    // Auto-navigate to estimation as soon as both locations are set
    // Only trigger if not already shown and not currently showing
    if (isReady &&
        !_hasShownEstimation &&
        !_isLoadingLocation &&
        !_isShowingEstimation) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mounted && !_isShowingEstimation) {
          await _showEstimationSheet();
        }
      });
    }

    final displayPickupAddress =
        rideState.pickupLocation?.address ?? _pickupAddress;

    return DraggableScrollableSheet(
      controller: _draggableScrollableController,
      initialChildSize: 0.4,
      minChildSize: 0.25,
      maxChildSize: 0.85,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: _isLoadingLocation
              ? _buildLocationLoadingSkeleton()
              : ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    LocationCard(
                      icon: Icons.circle,
                      iconColor: Colors.blue,
                      label: 'Pickup',
                      address: displayPickupAddress,
                      onTap: _openPickup,
                    ),

                    const SizedBox(height: 12),

                    LocationCard(
                      icon: Icons.square,
                      iconColor: Colors.black,
                      label: 'Drop-off',
                      address:
                          rideState.dropoffLocation?.address ?? 'Where to?',
                      isEmpty: rideState.dropoffLocation == null,
                      onTap: _openDropoff,
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildLocationLoadingSkeleton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: Column(
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.5),
              ),
            ),
          ),
          const SizedBox(height: 20),

          _buildSkeletonCard(),
          const SizedBox(height: 12),
          _buildSkeletonCard(),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(Colors.blue[700]),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Fetching your location...',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

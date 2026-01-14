import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:molo_client/features/current_location/domain/models/pickup_location_model.dart';
import '../application/ride_notifier.dart';
import '../domain/models/ride_state.dart';
import 'package:molo_client/delivery/order/domain/models/service_type.dart';
import 'bottom_sheet/ride_unified_bottom_sheet.dart';
import 'package:molo_client/utils/extensions/lat_lng_extensions.dart';

import 'widgets/ride_map_widget.dart';
import 'widgets/skeletal_loader.dart';
import 'package:molo_client/features/auth/application/auth_notifier.dart';
import 'package:molo_client/features/auth/domain/models/auth_state.dart';
import 'package:molo_client/features/google_maps/application/map_service.dart';
import 'package:molo_client/features/ride/application/bottom_sheet_height_provider.dart';
import 'package:molo_client/features/google_maps/application/google_map_notifier.dart';

class RideOrderScreen extends ConsumerStatefulWidget {
  final bool preloaded;
  final ServiceType serviceType;
  final PickupLocation? initialLocation;

  const RideOrderScreen({
    super.key,
    this.preloaded = false,
    required this.serviceType,
    this.initialLocation,
  });

  @override
  ConsumerState<RideOrderScreen> createState() => _RideOrderScreenState();
}

class _RideOrderScreenState extends ConsumerState<RideOrderScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// Updates map camera based on current locations and bottom sheet height
  void _updateMapCamera(RideState rideState, double bottomSheetHeight) {
    final mapService = ref.read(mapServiceProvider);
    final controller = mapService.getController();

    if (controller == null) return;

    final List<LatLng> locations = [];

    // Collect all active locations
    if (rideState.pickupLocation != null) {
      locations.add(rideState.pickupLocation!.toLatLng());
    }
    if (rideState.dropoffLocation != null) {
      locations.add(rideState.dropoffLocation!.toLatLng());
    }

    // Fit map to show all locations with bottom sheet padding
    if (locations.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref
            .read(googleMapProvider.notifier)
            .fitToLocations(locations, paddingBottom: bottomSheetHeight);
      });
    }
    // Fallback to user location if no markers set
    else if (mapService.getUserLocation() != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref
            .read(googleMapProvider.notifier)
            .moveToLocation(
              mapService.getUserLocation()!.toMapLocation(),
              paddingBottom: bottomSheetHeight,
            );
      });
    }
  }

  @override
  void initState() {
    super.initState();
    // Use the initial location passed from the home screen immediately
    if (widget.initialLocation != null) {
      // We must read these providers in initState via ref.read() for immediate access.
      // This is safe because this widget is a ConsumerStatefulWidget.
      // Set initial pickup location in state immediately
      final pickupLocation = widget.initialLocation!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref
              .read(rideProvider.notifier)
              .setPickupLocation(pickupLocation.toMapLocation());
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin

    // Watch all necessary providers
    final rideState = ref.watch(rideProvider);
    final authState = ref.watch(authNotifierProvider);
    final mapReady = ref.watch(mapServiceProvider).getController() != null;
    final bottomSheetHeight = ref.watch(bottomSheetHeightProvider);

    // === LISTENERS ===

    // 0. Listen for map controller readiness if initialLocation is present
    if (widget.initialLocation != null) {
      ref.listen<
        GoogleMapController?
      >(mapServiceProvider.select((service) => service.getController()), (
        _,
        controller,
      ) {
        if (controller != null && mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              final pickupLocation = widget.initialLocation!;
              final bottomSheetHeight = ref.read(bottomSheetHeightProvider);
              ref
                  .read(googleMapProvider.notifier)
                  .moveToLocation(
                    pickupLocation.toMapLocation(),
                    paddingBottom: bottomSheetHeight,
                  );
            }
          });
        }
      });
    }

    // 1. Listen for bottom sheet height changes
    ref.listen<double>(bottomSheetHeightProvider, (previous, next) {
      if (previous != next) {
        _updateMapCamera(rideState, next);
      }
    });

    // 2. Listen for location changes (pickup/dropoff)
    ref.listen<RideState>(rideProvider, (previous, next) {
      final pickupChanged = previous?.pickupLocation != next.pickupLocation;
      final dropoffChanged = previous?.dropoffLocation != next.dropoffLocation;

      if (pickupChanged || dropoffChanged) {
        _updateMapCamera(next, bottomSheetHeight);
      }
    });

    // 3. Listen for errors
    ref.listen(rideProvider.select((s) => s.errorMessage), (previous, error) {
      if (error.isNotEmpty && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    });

    // 4. Listen for success status
    ref.listen(rideProvider.select((s) => s.status), (previous, status) {
      if (status == RideStatus.success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ride requested successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
        // Navigate back after successful ride creation
        Navigator.pop(context);
      }
    });

    // Show loading screen if map is not ready and we don't have a preloaded location to use.
    // If initialLocation is provided (meaning preloaded is true), we proceed immediately.
    final bool shouldWaitForMap = !mapReady && !widget.preloaded;

    if (shouldWaitForMap) {
      // Return a basic loader while we wait for the map to be initialized.
      // This path should rarely be hit now that location is preloaded.
      return const Scaffold(body: SkeletalLoader());
    }

    return _buildContent(context, rideState, authState);
  }

  Widget _buildContent(
    BuildContext context,
    RideState rideState,
    AsyncValue<AuthState> authState,
  ) {
    // Set client ID from authenticated user
    authState.whenData((authStateValue) {
      authStateValue.whenOrNull(
        authenticated: (user) {
          final clientId = user.clientProfile?.clientId;

          // Only set if we have a client ID and it's not already set
          if (clientId != null && rideState.clientId == null) {
            // Use addPostFrameCallback to avoid setState during build
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                ref.read(rideProvider.notifier).setClientId(clientId);
              }
            });
          }
        },
      );
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1. Full-screen map
          const Positioned.fill(child: RideMapWidget()),

          // 2. Back button (top-left)
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              child: BackButton(onPressed: () => Navigator.of(context).pop()),
            ),
          ),

          // 3. Unified bottom sheet
          Positioned.fill(
            child: RideUnifiedBottomSheet(serviceType: widget.serviceType),
          ),
        ],
      ),
    );
  }
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../google_maps/domain/models/map_location.dart';
import '../domain/models/ride_state.dart';
import '../../../delivery/order/domain/models/order_request.dart';
import '../../../delivery/order/domain/models/service_type.dart';
import '../../../delivery/order/infrastructure/orders_repository.dart';
import '../../../features/auth/application/auth_notifier.dart';
import '../../../features/auth/domain/models/auth_state.dart';
import 'package:geolocator/geolocator.dart';

part 'ride_notifier.g.dart';

@riverpod
class RideNotifier extends _$RideNotifier {
  @override
  RideState build() {
    // Fetch the user ID from AuthNotifier and set it in the state
    final authState = ref.read(authNotifierProvider);
    if (authState is AsyncData<AuthState>) {
      // Use the `when` method to handle the authenticated case
      return authState.value.when(
        initial: () => const RideState(),
        unauthenticated: () => const RideState(),
        authenticated: (user) => RideState(clientId: user.id),
        error: (_) => const RideState(),
      );
    }
    return const RideState();
  }

  // Location management
  void setPickupLocation(MapLocation location) {
    state = state.copyWith(
      pickupLocation: location,
      status: state.dropoffLocation != null
          ? RideStatus.calculatingRoute
          : RideStatus.searchingDropoff,
    );
  }

  void setDropoffLocation(MapLocation location) {
    state = state.copyWith(
      dropoffLocation: location,
      status: state.pickupLocation != null
          ? RideStatus.calculatingRoute
          : RideStatus.searchingPickup,
    );
  }

  void setCurrentLocation(MapLocation location) {
    state = state.copyWith(currentLocation: location);
    if (state.pickupLocation == null) {
      setPickupLocation(location);
    }
  }

  // Ride Customization
  void setPassengerCount(int count) {
    state = state.copyWith(passengerCount: count);
    _updateSpecialInstructions();
  }

  void setVehicleType(String type) {
    state = state.copyWith(vehicleType: type);
    _updateSpecialInstructions();
  }

  void _updateSpecialInstructions() {
    final instructions =
        'Passengers: ${state.passengerCount} | Vehicle: ${state.vehicleType}';
    state = state.copyWith(specialInstructions: instructions);
  }

  // Ride ordering
  Future<void> createRideOrder() async {
    if (state.pickupLocation == null || state.dropoffLocation == null) return;

    // Check if client_id is set
    if (state.clientId == null) {
      state = state.copyWith(
        isLoading: false,
        status: RideStatus.error,
        errorMessage: 'Client ID is missing. Please try again.',
      );
      return;
    }

    state = state.copyWith(
      isLoading: true,
      status: RideStatus.creatingOrder,
      errorMessage: '',
    );

    try {
      // Ensure special instructions are up to date
      _updateSpecialInstructions();

      // Calculate straight-line distance
      final double distanceInMeters = Geolocator.distanceBetween(
        state.pickupLocation!.latitude,
        state.pickupLocation!.longitude,
        state.dropoffLocation!.latitude,
        state.dropoffLocation!.longitude,
      );

      final request = OrderRequest(
        orderType: ServiceType.rideHailing,
        pickupAddress: state.pickupLocation!.address.toString(),
        pickupLatitude: state.pickupLocation!.latitude.toString(),
        pickupLongitude: state.pickupLocation!.longitude.toString(),
        dropoffAddress: state.dropoffLocation!.address.toString(),
        dropoffLatitude: state.dropoffLocation!.latitude.toString(),
        dropoffLongitude: state.dropoffLocation!.longitude.toString(),
        specialInstructions: state.specialInstructions,
        distanceKm: distanceInMeters.toString(),
        clientId: state.clientId, // Required for API requests
      );

      final repository = ref.read(ordersRepositoryProvider);
      await repository.createOrder(request);

      state = state.copyWith(isLoading: false, status: RideStatus.success);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        status: RideStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  void resetRideState() {
    state = const RideState();
  }

  void setClientId(String clientId) {
    state = state.copyWith(clientId: clientId);
  }

  void startPickupSelection() {
    state = state.copyWith(flow: RideUIFlow.selectingPickup);
  }

  void startDropoffSelection() {
    state = state.copyWith(flow: RideUIFlow.selectingDropoff);
  }

  void openSearch() {
    state = state.copyWith(flow: RideUIFlow.searching);
  }

  void closeSearch() {
    if (state.pickupLocation != null && state.dropoffLocation != null) {
      state = state.copyWith(flow: RideUIFlow.routePreview);
    } else {
      state = state.copyWith(
        flow: state.pickupLocation == null
            ? RideUIFlow.selectingPickup
            : RideUIFlow.selectingDropoff,
      );
    }
  }

  void finishSelectingLocations() {
    state = state.copyWith(flow: RideUIFlow.routePreview);
  }
}

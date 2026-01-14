import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:molo_client/delivery/delete/infrastracture/delete_orders_repository.dart';
import 'package:molo_client/delivery/order/domain/models/order_request.dart';
import 'package:molo_client/delivery/order/domain/models/service_type.dart';
import 'package:molo_client/delivery/order/infrastructure/orders_repository.dart';
import 'package:molo_client/features/auth/data/firebase_auth_repository.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';
import 'package:molo_client/utils/location_utils.dart';

class OrderCreationService {
  final Ref _ref;
  final Logger _logger = Logger(printer: PrettyPrinter());

  OrderCreationService(this._ref);

  Future<void> deleteOrders() async {
    try {
      await _ref.read(deleteOrdersRepositoryProvider).deleteAllOrders();
      _logger.i('Existing orders deleted successfully.');
    } catch (e, st) {
      _logger.e('Failed to delete existing orders: $e', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<void> createOrder({
    required ServiceType serviceType,
    required MapLocation pickupLocation,
    required MapLocation dropoffLocation,
    required int passengerCount,
    required String vehicleType,
  }) async {
    try {
      final clientId = _ref.read(firebaseAuthRepositoryProvider).currentUser?.uid;

      if (clientId == null) {
        throw Exception('User is not logged in. Cannot create order.');
      }

      final calculatedDistanceKm = calculateDistanceKm(
        pickupLocation,
        dropoffLocation,
      );

      final orderRequest = OrderRequest(
        orderType: serviceType,
        pickupAddress: pickupLocation.address ?? 'Pickup Location',
        pickupLatitude: pickupLocation.latitude.toString(),
        pickupLongitude: pickupLocation.longitude.toString(),
        dropoffAddress: dropoffLocation.address ?? 'Dropoff Location',
        dropoffLatitude: dropoffLocation.latitude.toString(),
        dropoffLongitude: dropoffLocation.longitude.toString(),
        passengerCount: passengerCount,
        vehicleType: vehicleType,
        distanceKm: calculatedDistanceKm.toStringAsFixed(2),
        clientId: clientId,
      );

      await _ref.read(ordersRepositoryProvider).createOrder(orderRequest);
      _logger.i('Order created successfully.');
    } catch (e, st) {
      _logger.e('Failed to create order: $e', error: e, stackTrace: st);
      rethrow;
    }
  }
}

final orderCreationServiceProvider = Provider<OrderCreationService>((ref) {
  return OrderCreationService(ref);
});

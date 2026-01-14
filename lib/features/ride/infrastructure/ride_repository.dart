import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../delivery/order/domain/models/order_request.dart';
import '../../../delivery/order/infrastructure/orders_repository.dart';

part 'ride_repository.g.dart';

@Riverpod()
RideRepository rideRepository(Ref ref) {
  final ordersRepo = ref.watch(ordersRepositoryProvider);
  return RideRepository(ordersRepo);
}

class RideRepository {
  final OrdersRepository _ordersRepository;

  RideRepository(this._ordersRepository);

  Future<void> createRideOrder(OrderRequest request) async {
    await _ordersRepository.createOrder(request);
  }
}

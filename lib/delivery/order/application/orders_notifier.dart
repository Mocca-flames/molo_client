import 'dart:async';
import 'package:logger/logger.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/models/order.dart';
import '../domain/models/order_request.dart';
import '../infrastructure/orders_repository.dart';

part 'orders_notifier.g.dart';

@riverpod
class OrdersNotifier extends _$OrdersNotifier {
  late final OrdersRepository _repository;

  @override
  FutureOr<List<Order>> build() async {
    _repository = ref.watch(ordersRepositoryProvider);
    return _fetchOrders();
  }

  Logger get _logger => Logger(printer: PrettyPrinter());

  Future<List<Order>> _fetchOrders() async {
    try {
      _logger.i('Fetching orders...');
      final orders = await _repository.getOrders();
      _logger.i('Fetched ${orders.length} orders.');
      return orders;
    } catch (e, st) {
      _logger.e('Failed to fetch orders', error: e, stackTrace: st);
      throw Exception('Failed to fetch orders: $e');
    }
  }

  Future<void> createOrder(OrderRequest request) async {
    state = const AsyncValue.loading();
    try {
      _logger.i('Creating order...');
      final newOrder = await _repository.createOrder(request);
      _logger.i('Order created: ${newOrder.id}');
      
      // Refresh the list of orders
      ref.invalidateSelf();
      // Wait for the new state to be built instead of accessing potentially invalid future
      await Future.delayed(const Duration(milliseconds: 100));
    } catch (e, st) {
      _logger.e('Failed to create order', error: e, stackTrace: st);
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refreshOrders() async {
    state = const AsyncValue.loading();
    try {
      final orders = await _fetchOrders();
      state = AsyncValue.data(orders);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
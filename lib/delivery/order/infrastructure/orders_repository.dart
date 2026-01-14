import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:molo_client/config/api/http_client_provider.dart';
import 'package:molo_client/features/auth/data/firebase_auth_repository.dart';
import 'package:molo_client/features/auth/domain/exceptions/auth_exceptions.dart';
import 'package:molo_client/delivery/order/domain/models/order.dart';
import 'package:molo_client/delivery/order/domain/models/order_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'orders_repository.g.dart';

class OrdersRepository {
  final Logger _logger = Logger(printer: PrettyPrinter());
  final Dio _dio;
  final FirebaseAuthRepository _authRepository;

  OrdersRepository(this._dio, this._authRepository);

  /// Handles authenticated requests with automatic token refresh
  Future<T> _authenticatedRequest<T>(
    Future<T> Function() request, {
    bool forceRefresh = false,
  }) async {
    String? token = await _authRepository.getIdToken(
      forceRefresh: forceRefresh,
    );

    if (token == null) {
      throw FirebaseTokenException('Firebase ID Token not available.');
    }

    // Set token in Dio headers
    _dio.options.headers['Authorization'] = 'Bearer $token';

    try {
      return await request();
    } on DioException catch (e) {
      // Handle token expiration (401/403)
      if ((e.response?.statusCode == 401 || e.response?.statusCode == 403) &&
          !forceRefresh) {
        _logger.w('Token expired/invalid. Attempting refresh and retry.');

        token = await _authRepository.getIdToken(forceRefresh: true);
        if (token == null) {
          _logger.e('Firebase ID Token refresh failed.');
          throw FirebaseTokenException('Firebase ID Token refresh failed.');
        }

        // Update token and retry
        _dio.options.headers['Authorization'] = 'Bearer $token';
        return await request();
      }
      rethrow;
    }
  }

  Future<Order> createOrder(OrderRequest orderRequest) async {
    _logger.i('Creating order: ${orderRequest.orderType}');

    // DEBUG: Log the request JSON
    _logger.d('📤 Request JSON: ${orderRequest.toJson()}');

    try {
      return await _authenticatedRequest(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          '/api/client/orders',
          data: orderRequest.toJson(),
        );

        _logger.i('Order created successfully.');

        // DEBUG: Log the response
        _logger.d('📥 Response Status: ${response.statusCode}');
        _logger.d('📥 Response Data: ${response.data}');
        _logger.d('📥 Response Data Type: ${response.data.runtimeType}');

        // DEBUG: Log each field in response
        if (response.data != null) {
          _logger.d('📋 Response Fields:');
          response.data!.forEach((key, value) {
            _logger.d('   $key: $value (${value.runtimeType})');
          });
        }

        // Now parse with detailed error catching
        try {
          _logger.d('🔍 About to parse response.data: ${response.data}');
          _logger.d('🔍 response.data is null? ${response.data == null}');
          final order = Order.fromJson(response.data!);
          _logger.i('✅ Order parsed successfully: ${order.id}');
          return order;
        } catch (parseError, stackTrace) {
          _logger.e('❌ JSON Parsing Error: $parseError');
          _logger.e('📍 Stack Trace: $stackTrace');
          _logger.e('🔍 Failed JSON: ${response.data}');
          rethrow;
        }
      });
    } on DioException catch (e) {
      _logger.e('Failed to create order. Status: ${e.response?.statusCode}');
      _logger.e('Response Body: ${e.response?.data}');
      throw BackendApiException(
        'Failed to create order.',
        statusCode: e.response?.statusCode,
        responseBody: e.response?.data?.toString(),
      );
    } catch (e, stackTrace) {
      _logger.e('Unexpected error creating order: $e');
      _logger.e('Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<List<Order>> getOrders() async {
    _logger.i('Fetching client orders.');

    try {
      return await _authenticatedRequest(() async {
        final response = await _dio.get<List<dynamic>>('/api/client/orders');

        _logger.i('Orders fetched successfully.');
        return response.data!.map((json) => Order.fromJson(json)).toList();
      });
    } on DioException catch (e) {
      _logger.e('Failed to fetch orders. Status: ${e.response?.statusCode}');
      throw BackendApiException(
        'Failed to fetch orders.',
        statusCode: e.response?.statusCode,
        responseBody: e.response?.data?.toString(),
      );
    }
  }

  Future<Order> getOrder(String orderId) async {
    _logger.i('Fetching order details: $orderId');

    try {
      return await _authenticatedRequest(() async {
        final response = await _dio.get<Map<String, dynamic>>(
          '/api/client/orders/$orderId',
        );

        _logger.i('Order details fetched successfully.');
        return Order.fromJson(response.data!);
      });
    } on DioException catch (e) {
      _logger.e(
        'Failed to fetch order details. Status: ${e.response?.statusCode}',
      );
      throw BackendApiException(
        'Failed to fetch order details.',
        statusCode: e.response?.statusCode,
        responseBody: e.response?.data?.toString(),
      );
    }
  }
}

@Riverpod(keepAlive: true)
OrdersRepository ordersRepository(Ref ref) {
  final dio = ref.watch(authenticatedDioProvider);
  final authRepo = ref.watch(firebaseAuthRepositoryProvider);

  return OrdersRepository(dio, authRepo);
}

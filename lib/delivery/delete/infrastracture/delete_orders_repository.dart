import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/api/http_client_provider.dart';
import '../../../features/auth/data/firebase_auth_repository.dart';
import '../../../features/auth/domain/exceptions/auth_exceptions.dart';
import '../domain/models/delete_response.dart';

part 'delete_orders_repository.g.dart';

class DeleteOrdersRepository {
  final Logger logger = Logger(printer: PrettyPrinter());
  final Dio _dio;
  final FirebaseAuthRepository _authRepository;

  DeleteOrdersRepository(this._dio, this._authRepository);

  /// Handles authenticated requests with auto refresh + retry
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

    _dio.options.headers['Authorization'] = 'Bearer $token';

    try {
      return await request();
    } on DioException catch (e) {
      // Token expired — attempt refresh
      if ((e.response?.statusCode == 401 || e.response?.statusCode == 403) &&
          !forceRefresh) {
        logger.w('Token invalid. Refreshing and retrying...');

        token = await _authRepository.getIdToken(forceRefresh: true);

        if (token == null) {
          logger.e('Token refresh failed.');
          throw FirebaseTokenException('Firebase ID Token refresh failed.');
        }

        _dio.options.headers['Authorization'] = 'Bearer $token';

        return await request();
      }

      rethrow;
    }
  }

  /// 🔥 DELETE ALL CLIENT ORDERS
  Future<DeleteResponse> deleteAllOrders() async {
    logger.i('Deleting all client orders...');

    try {
      return await _authenticatedRequest(() async {
        final response = await _dio.delete<Map<String, dynamic>>(
          '/api/orders/delete_all',
        );

        logger.i('Orders deleted successfully.');
        return DeleteResponse.fromJson(response.data!);
      });
    } on DioException catch (e) {
      logger.e(
        'Failed to delete orders. Status: ${e.response?.statusCode}',
      );

      throw BackendApiException(
        'Failed to delete orders.',
        statusCode: e.response?.statusCode,
        responseBody: e.response?.data?.toString(),
      );
    }
  }
}

@Riverpod(keepAlive: true)
DeleteOrdersRepository deleteOrdersRepository(Ref ref) {
  final dio = ref.watch(authenticatedDioProvider);
  final authRepo = ref.watch(firebaseAuthRepositoryProvider);

  return DeleteOrdersRepository(dio, authRepo);
}

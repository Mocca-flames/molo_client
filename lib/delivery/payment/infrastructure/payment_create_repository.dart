import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../../config/api/http_client_provider.dart';
import '../../../features/auth/data/firebase_auth_repository.dart';
import '../../../features/auth/domain/exceptions/auth_exceptions.dart';
import '../domain/models/payment_create_request.dart';
import '../domain/models/payment_create.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payment_create_repository.g.dart';

class PaymentCreateRepository {
  var logger = Logger(printer: PrettyPrinter());
  final Dio _dio;
  final FirebaseAuthRepository _authRepository;

  PaymentCreateRepository(this._dio, this._authRepository);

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
        logger.w('Token expired/invalid. Attempting refresh and retry.');

        token = await _authRepository.getIdToken(forceRefresh: true);
        if (token == null) {
          logger.e('Firebase ID Token refresh failed.');
          throw FirebaseTokenException('Firebase ID Token refresh failed.');
        }

        // Update token and retry
        _dio.options.headers['Authorization'] = 'Bearer $token';
        return await request();
      }
      rethrow;
    }
  }

  Future<PaymentCreate> createPayment(PaymentCreateRequest request) async {
    logger.i('Creating payment...');

    try {
      return await _authenticatedRequest(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          '/api/payments/create',
          data: request.toJson(),
        );

        logger.i('Payment created successfully.');
        return PaymentCreate.fromJson(response.data!);
      });
    } on DioException catch (e) {
      logger.e('Failed to create payment. Status: ${e.response?.statusCode}');
      throw BackendApiException(
        'Failed to create payment.',
        statusCode: e.response?.statusCode,
        responseBody: e.response?.data?.toString(),
      );
    }
  }
}

@Riverpod(keepAlive: true)
PaymentCreateRepository paymentCreateRepository(Ref ref) {
  final dio = ref.watch(authenticatedDioProvider);
  final authRepo = ref.watch(firebaseAuthRepositoryProvider);

  return PaymentCreateRepository(dio, authRepo);
}
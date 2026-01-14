import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:molo_client/config/api/api_config_provider.dart';
import 'package:molo_client/config/api/auth_interceptor.dart';

final _logger = Logger(printer: PrettyPrinter());

/// Provider for the base API URL (resolved from FutureProvider)
final resolvedApiBaseUrlProvider = Provider<String>((ref) {
  return ref
      .watch(apiBaseUrlProvider)
      .maybeWhen(
        data: (url) => url,
        orElse: () =>
            'http://localhost:8000', // Fallback during development/loading
      );
});

/// Provider for the base Dio client.
/// This client is configured with the base URL.
final baseDioProvider = Provider<Dio>((ref) {
  final baseUrlAsyncValue = ref.watch(apiBaseUrlProvider);
  final baseUrl = baseUrlAsyncValue.maybeWhen(
    data: (url) {
      _logger.d('API Base URL from apiBaseUrlProvider: $url');
      return url;
    },
    loading: () {
      _logger.d(
        'API Base URL is still loading. Using fallback: http://localhost:8000',
      );
      return 'http://localhost:8000';
    },
    error: (err, st) {
      _logger.e(
        'Error fetching API Base URL: $err. Using fallback: http://localhost:8000',
        error: err,
        stackTrace: st,
      );
      return 'http://localhost:8000';
    },
    orElse: () {
      _logger.d(
        'API Base URL provider in unknown state. Using fallback: http://localhost:8000',
      );
      return 'http://localhost:8000';
    },
  );
  _logger.d('Initializing Dio with resolved base URL: $baseUrl');
  return Dio(BaseOptions(baseUrl: baseUrl));
});

/// Provider for an authenticated Dio client.
/// This client is configured with the base URL and automatically injects the
/// Firebase ID Token into the Authorization header.
final authenticatedDioProvider = Provider<Dio>((ref) {
  final dio = ref.watch(baseDioProvider);
  final firebaseAuth = FirebaseAuth.instance;
  dio.interceptors.clear(); // Clear existing interceptors to prevent duplicates
  dio.interceptors.add(AuthInterceptor(firebaseAuth));
  return dio;
});

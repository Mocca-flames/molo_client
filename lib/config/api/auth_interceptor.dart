import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';

class AuthInterceptor extends Interceptor {
  final FirebaseAuth _firebaseAuth;
  final Logger _logger;

  AuthInterceptor(this._firebaseAuth)
      : _logger = Logger(printer: PrettyPrinter());

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      _logger.w('No Firebase user found. Skipping token injection.');
      return handler.next(options);
    }

    try {
      final idToken = await user.getIdToken();
      if (idToken != null) {
        options.headers['Authorization'] = 'Bearer $idToken';
        _logger.d('Injected Firebase ID Token into request headers.');
      } else {
        _logger.w('Firebase ID Token is null. Skipping token injection.');
      }
    } catch (e) {
      _logger.e('Failed to get Firebase ID Token: $e');
    }

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 || err.response?.statusCode == 403) {
      _logger.w('API call returned 401/403. Attempting to refresh token.');
      try {
        final user = _firebaseAuth.currentUser;
        if (user != null) {
          // Force token refresh
          await user.getIdToken(true);
          _logger.i('Firebase ID Token refreshed successfully. Retrying request.');
          // You might want to retry the request here with the new token
          // This example doesn't implement a full retry mechanism within the interceptor
          // as it might lead to infinite loops if the refresh itself fails repeatedly.
          // A more robust solution might involve a custom Dio `RetryInterceptor`.
        }
      } catch (e) {
        _logger.e('Failed to refresh Firebase ID Token: $e');
      }
    }
    return handler.next(err);
  }
}
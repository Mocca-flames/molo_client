import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:molo_client/config/api/http_client_provider.dart';
import 'package:molo_client/features/auth/data/firebase_auth_repository.dart';
import 'package:molo_client/features/auth/domain/exceptions/auth_exceptions.dart';
import 'package:molo_client/features/auth/domain/models/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'client_api_repository.g.dart';

class ClientApiRepository {
  var logger = Logger(printer: PrettyPrinter());
  final Dio _dio;
  final FirebaseAuthRepository _authRepository;

  ClientApiRepository(this._dio, this._authRepository);

  /// Executes an authenticated Dio request, handling token refresh and retry on 401/403.
  Future<Response<T>> _authenticatedRequest<T>(
    Future<Response<T>> Function(String token) request, {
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
      Response<T> response = await request(token);
      logger.d('API Request Status: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      // Check for unauthorized/forbidden status (stale token)
      if ((e.response?.statusCode == 401 || e.response?.statusCode == 403) &&
          !forceRefresh) {
        logger.w('Token expired/invalid. Attempting refresh and retry.');
        token = await _authRepository.getIdToken(forceRefresh: true);
        if (token == null) {
          logger.e('Firebase ID Token refresh failed.');
          throw FirebaseTokenException('Firebase ID Token refresh failed.');
        }

        _dio.options.headers['Authorization'] = 'Bearer $token';
        Response<T> response = await request(token);
        logger.d('API Request Retry Status: ${response.statusCode}');
        return response;
      }
      rethrow;
    }
  }

  /// Registers the user on the backend after successful Firebase sign-in.
  /// Endpoint: POST /api/auth/register
  Future<UserModel> registerUser(String firebaseUid) async {
    logger.i('Attempting to register user with UID: $firebaseUid');
    final path = '/api/auth/register';
    final queryParameters = {
      'firebase_uid': firebaseUid,
      'user_type': 'client',
    };

    final response = await _authenticatedRequest<Map<String, dynamic>>(
      (token) => _dio.post(path, queryParameters: queryParameters),
    );

    logger.d('Register User Response Data: ${response.data}'); // Added log
    if (response.statusCode == 200) {
      logger.i('User registered successfully.');
      return UserModel.fromJson(response.data!);
    } else if (response.statusCode == 409) {
      logger.w('Registration failed: User already exists.');
      throw BackendApiException(
        'User already exists. Please try logging in instead.',
        statusCode: response.statusCode,
        responseBody: response.data.toString(),
      );
    } else if (response.statusCode == 400) {
      logger.e('Registration failed: Bad request.');
      throw BackendApiException(
        'Invalid registration data. Please check your information.',
        statusCode: response.statusCode,
        responseBody: response.data.toString(),
      );
    } else {
      logger.e('Registration failed. Status: ${response.statusCode}');
      throw BackendApiException(
        'Failed to register user.',
        statusCode: response.statusCode,
        responseBody: response.data.toString(),
      );
    }
  }

  /// Internal method to fetch the current user's profile.
  /// Returns UserModel if found, throws UserNotFoundException if 404 (not found).
  /// Throws specific AuthException subclasses for other errors.
  Future<UserModel> _fetchUserInternal() async {
    logger.i('Attempting to fetch current user profile.');
    final path = '/api/auth/me';

    try {
      final response = await _authenticatedRequest<Map<String, dynamic>>(
        (token) => _dio.get(path),
      );

      if (response.statusCode == 200) {
        logger.i('User profile fetched successfully.');
        return UserModel.fromJson(response.data!);
      } else {
        // This else block should ideally not be reached if _authenticatedRequest rethrows DioException for non-200 status
        logger.e(
          'Fetch user failed with unexpected status: ${response.statusCode}',
        );
        throw BackendApiException(
          'Failed to fetch user profile with unexpected status.',
          statusCode: response.statusCode,
          responseBody: response.data.toString(),
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        logger.w('User not found on backend (404).');
        throw UserNotFoundException(
          'User not found on backend. Registration may be required.',
          statusCode: 404,
        );
      } else if (e.response?.statusCode == 401 ||
          e.response?.statusCode == 403) {
        logger.e('Fetch user failed: Unauthorized/Forbidden after retry.');
        throw UnauthorizedException(
          'Unauthorized access. Token is invalid or user is not registered.',
          statusCode: e.response?.statusCode,
        );
      } else {
        logger.e('Fetch user failed with DioException: ${e.message}');
        throw BackendApiException(
          'Failed to fetch user profile.',
          statusCode: e.response?.statusCode,
          responseBody: e.response?.data?.toString(),
        );
      }
    } catch (e) {
      logger.e('An unexpected error occurred while fetching user: $e');
      rethrow;
    }
  }

  /// Optimized method to authenticate with backend: attempts login, registers if user not found.
  /// This method provides precise loading state management and robust error handling.
  /// Returns UserModel on success, throws specific AuthException subclasses on failure.
  Future<UserModel> loginOrRegister() async {
    logger.i('Starting optimized backend authentication flow.');

    // Ensure Firebase user is available
    final firebaseUid = _authRepository.currentUser?.uid;
    if (firebaseUid == null) {
      logger.e(
        'Firebase user is null, cannot proceed with backend authentication.',
      );
      throw FirebaseTokenException(
        'Firebase user is not available. Please sign in again.',
      );
    }

    try {
      // Step 1: Attempt to fetch user (login)
      logger.d('Step 1: Attempting to fetch user profile (login).');
      final user = await _fetchUserInternal();
      logger.i('Login successful: User already exists on backend.');
      return user;
    } on UserNotFoundException catch (_) {
      // Step 2: User not found, attempt registration
      logger.i('Step 2: User not found, attempting registration.');
      try {
        await registerUser(firebaseUid);
        logger.i('Registration successful.');

        // Step 3: Fetch user again after registration
        logger.d('Step 3: Fetching user profile after registration.');
        final user = await _fetchUserInternal();
        logger.i('Post-registration fetch successful.');
        return user;
      } catch (e) {
        logger.e('Registration failed: $e');
        rethrow; // Re-throw registration errors
      }
    } on DioException catch (e) {
      logger.e('Login attempt failed: ${e.message}');
      throw BackendApiException(
        'Login attempt failed.',
        statusCode: e.response?.statusCode,
        responseBody: e.response?.data?.toString(),
      );
    } catch (e) {
      logger.e('Login attempt failed: $e');
      rethrow; // Re-throw other login errors
    }
  }

  /// Fetches the current user's profile from the backend.
  /// Endpoint: GET /api/auth/me
  /// If user not found (404), registers the user and fetches again.
  @Deprecated('Use loginOrRegister() instead for better error handling and UX.')
  Future<UserModel> fetchCurrentUser() async {
    // First attempt to fetch the user
    final user = await _fetchUserInternal();
    return user;
  }
}

@Riverpod(keepAlive: true)
ClientApiRepository clientApiRepository(Ref ref) {
  final dio = ref.watch(authenticatedDioProvider);
  final authRepo = ref.watch(firebaseAuthRepositoryProvider);

  return ClientApiRepository(dio, authRepo);
}

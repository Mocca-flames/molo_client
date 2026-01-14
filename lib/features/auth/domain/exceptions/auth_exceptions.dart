/// Base exception for all authentication-related errors.
abstract class AuthException implements Exception {
  final String message;
  final int? statusCode;

  const AuthException(this.message, {this.statusCode});

  @override
  String toString() {
    return 'AuthException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
  }
}

/// Exception thrown when the backend API returns an error status code (e.g., 400, 500).
class BackendApiException extends AuthException {
  final String? responseBody;

  const BackendApiException(super.message, {super.statusCode, this.responseBody});

  @override
  String toString() {
    return 'BackendApiException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}${responseBody != null ? '\nResponse: $responseBody' : ''}';
  }
}

/// Exception thrown when the user is not found on the backend (404 status).
class UserNotFoundException extends AuthException {
  const UserNotFoundException(super.message, {super.statusCode});
}

/// Exception thrown when Firebase ID token is not available.
class FirebaseTokenException extends AuthException {
  const FirebaseTokenException(super.message);
}

/// Exception thrown when authentication fails due to unauthorized access.
class UnauthorizedException extends AuthException {
  const UnauthorizedException(super.message, {super.statusCode});
}
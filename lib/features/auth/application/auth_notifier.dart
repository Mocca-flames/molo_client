import 'dart:async';
import 'package:logger/logger.dart';
import 'package:molo_client/features/auth/data/client_api_repository.dart';
import 'package:molo_client/features/auth/data/firebase_auth_repository.dart';
import 'package:molo_client/features/auth/domain/exceptions/auth_exceptions.dart';
import 'package:molo_client/features/auth/domain/models/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

final authNotifierProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthNotifier extends AsyncNotifier<AuthState> {
  // ignore: avoid_public_notifier_properties
  var logger = Logger(printer: PrettyPrinter());
  late final FirebaseAuthRepository _firebaseAuthRepository;
  late final ClientApiRepository _clientApiRepository;

  @override
  @override
  FutureOr<AuthState> build() async {
    logger.i('AuthNotifier build started.');
    _firebaseAuthRepository = ref.watch(firebaseAuthRepositoryProvider);
    _clientApiRepository = ref.watch(clientApiRepositoryProvider);

    // Initialize Google Sign-In with the serverClientId (Web Client ID)
    // This is required for Firebase Authentication to work correctly with Google Sign-In on mobile platforms.
    // The ID below was extracted from android/app/google-services.json (client_type: 3).
    await _firebaseAuthRepository.initialize(
      serverClientId:
          '109093360597-ve594kgtui18vc4tsenmkda9o808n9jn.apps.googleusercontent.com',
    );
    logger.d('Google Sign-In initialized with serverClientId.');

    // Listen to Firebase Auth state changes
    ref.listen<AsyncValue<User?>>(authStateChangesProvider, (previous, next) async {
      if (next.hasValue && next.value != null) {
        logger.i('Firebase Auth state changed: User signed in (${next.value!.uid}).');
        // Firebase user is signed in, now check/register with backend
        // We must update the state here, as the initial state was set to loading in signInWithGoogle
        state = await AsyncValue.guard(() => _handleBackendAuthentication());
      } else if (next.hasValue && next.value == null) {
        logger.i('Firebase Auth state changed: User signed out.');
        // Firebase user is signed out
        state = const AsyncValue.data(AuthState.unauthenticated());
      }
    });

    // Return unauthenticated state initially - the stream listener will handle any existing user
    logger.i('AuthNotifier initialized. Awaiting Firebase auth state changes.');
    return const AuthState.unauthenticated();
  }

  /// Handles registration and profile fetching with the backend API using optimized flow.
  Future<AuthState> _handleBackendAuthentication() async {
    logger.i('Starting optimized backend authentication flow.');
    try {
      final firebaseUser = _firebaseAuthRepository.currentUser;
      if (firebaseUser == null) {
        logger.w('Backend auth failed: No Firebase user found.');
        return const AuthState.unauthenticated();
      }

      // Use the optimized loginOrRegister method for better UX and error handling
      logger.d('Calling optimized loginOrRegister method.');
      final user = await _clientApiRepository.loginOrRegister();

      logger.i('Backend authentication successful. User: ${user.id}');
      return AuthState.authenticated(user: user);
    } on FirebaseTokenException catch (e) {
      logger.e('Firebase token error: $e');
      await _firebaseAuthRepository.signOut();
      return AuthState.error(
        message: 'Authentication session expired. Please sign in again.',
      );
    } on UnauthorizedException catch (e) {
      logger.e('Unauthorized access: $e');
      await _firebaseAuthRepository.signOut();
      return AuthState.error(
        message: 'Access denied. Please sign in again.',
      );
    } on BackendApiException catch (e) {
      logger.e('Backend API error: $e');
      // For registration conflicts or other API errors, don't sign out
      // as the user might be able to retry or the issue might be temporary
      return AuthState.error(
        message: _mapBackendErrorToUserMessage(e),
      );
    } on UserNotFoundException catch (e) {
      // This should not happen with the new flow, but handle it just in case
      logger.e('Unexpected user not found error: $e');
      await _firebaseAuthRepository.signOut();
      return AuthState.error(
        message: 'Account setup incomplete. Please try signing in again.',
      );
    } catch (e, st) {
      logger.e('Unexpected authentication error: ${e.runtimeType}: $e', error: e, stackTrace: st);
      await _firebaseAuthRepository.signOut();
      return AuthState.error(
        message: 'An unexpected error occurred. Please try again.',
      );
    }
  }

  /// Maps BackendApiException to user-friendly error messages based on status code.
  String _mapBackendErrorToUserMessage(BackendApiException e) {
    switch (e.statusCode) {
      case 400:
        return 'Invalid request. Please check your information and try again.';
      case 409:
        return 'Account already exists. Please try signing in instead.';
      case 429:
        return 'Too many requests. Please wait a moment and try again.';
      case 500:
      case 502:
      case 503:
      case 504:
        return 'Server temporarily unavailable. Please try again later.';
      default:
        return 'Connection failed. Please check your internet and try again.';
    }
  }

  Future<void> signInWithGoogle() async {
    logger.i('Starting Google Sign-In process.');
    state = const AsyncValue.loading();
    try {
      final user = await _firebaseAuthRepository.signInWithGoogle();
      if (user == null) {
        logger.w('Google Sign-In cancelled by user.');
        // Sign-in cancelled by user
        state = const AsyncValue.data(AuthState.unauthenticated());
        return;
      }
      logger.i('Google Sign-In successful. Firebase user obtained.');
      // The listener will catch the authStateChanges and trigger _handleBackendAuthentication
    } catch (e) {
      logger.e('Google Sign-In failed: $e');
      state = AsyncValue.error(e, StackTrace.current);
      state = AsyncValue.data(AuthState.error(message: e.toString()));
    }
  }

  Future<void> signOut() async {
    logger.i('Signing out user.');
    await _firebaseAuthRepository.signOut();
    // The listener will update the state to AuthState.unauthenticated()
  }
}

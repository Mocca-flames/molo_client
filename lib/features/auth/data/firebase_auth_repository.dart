import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';

class FirebaseAuthRepository {
  var logger = Logger(printer: PrettyPrinter());
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthRepository(this._firebaseAuth, this._googleSignIn);

  // Stream of Firebase authentication events
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Get the current Firebase User
  User? get currentUser => _firebaseAuth.currentUser;

  // Get the current Firebase ID Token
  Future<String?> getIdToken({bool forceRefresh = false}) async {
    return await _firebaseAuth.currentUser?.getIdToken(forceRefresh);
  }

  // Initialize Google Sign-In (MUST be called before using)
  Future<void> initialize({String? clientId, String? serverClientId}) async {
    await _googleSignIn.initialize(
      clientId: clientId,
      serverClientId: serverClientId,
    );
  }

  // Google Sign-In implementation using v7+ API
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Set up the listener for the sign-in event before initiating authentication.
      final Future<GoogleSignInAccount?> googleUserFuture = _googleSignIn
          .authenticationEvents
          .firstWhere(
            (event) => event is GoogleSignInAuthenticationEventSignIn,
            orElse: () => throw Exception('Sign-in was cancelled'),
          )
          .timeout(
            const Duration(seconds: 15), // Add a generous timeout to prevent indefinite hang
            onTimeout: () {
              logger.e('Google Sign-In event listener timed out.');
              throw TimeoutException('Google Sign-In event listener timed out.');
            },
          )
          .then((event) {
        if (event is GoogleSignInAuthenticationEventSignIn) {
          return event.user;
        }
        return null;
      });

      // Check if platform supports authenticate method
      if (_googleSignIn.supportsAuthenticate()) {
        // Authenticate user (this shows the Google Sign-In UI)
        await _googleSignIn.authenticate();
      } else {
        // For platforms that don't support authenticate(),
        // you'll need platform-specific handling (like web renderButton)
        logger.e('Platform does not support authenticate().');
        throw UnsupportedError(
          'This platform does not support authenticate(). '
          'Use platform-specific sign-in methods.',
        );
      }

      // Wait for the event to be received
      final GoogleSignInAccount? googleUser = await googleUserFuture;

      if (googleUser == null) {
        logger.w('Google Sign-In completed but user is null.');
        return null;
      }

      // Get authentication tokens
      // ignore: await_only_futures
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      logger.d('Google Auth ID Token: ${googleAuth.idToken}');

      // Create Firebase credential using the ID token
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: null,
      );

      // Sign in to Firebase
      return await _firebaseAuth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      logger.e('FirebaseAuthException during Google Sign-In: ${e.code}');
      // Handle specific Firebase auth errors
      switch (e.code) {
        case 'account-exists-with-different-credential':
          throw Exception('Account exists with different credential');
        case 'invalid-credential':
          throw Exception('Invalid credential');
        case 'operation-not-allowed':
          throw Exception('Operation not allowed');
        case 'user-disabled':
          throw Exception('User disabled');
        case 'user-not-found':
          throw Exception('User not found');
        case 'wrong-password':
          throw Exception('Wrong password');
        default:
          rethrow;
      }
    } on GoogleSignInException catch (e) {
      logger.e('GoogleSignInException: ${e.code}');
      // Handle Google Sign-In specific errors
      switch (e.code) {
        case GoogleSignInExceptionCode.canceled:
          throw Exception('Sign-in cancelled by user');
        case GoogleSignInExceptionCode.clientConfigurationError:
          throw Exception('Google Sign-In configuration error');
        default:
          rethrow;
      }
    } catch (e) {
      logger.e('Unknown error during Google Sign-In: $e');
      rethrow;
    }
  }

  // Attempt lightweight authentication (silent sign-in)
  Future<UserCredential?> attemptLightweightAuthentication() async {
    try {
      await _googleSignIn.attemptLightweightAuthentication();

      // Listen for successful authentication
      final GoogleSignInAccount? googleUser = await _googleSignIn
          .authenticationEvents
          .firstWhere((event) => event is GoogleSignInAuthenticationEventSignIn)
          .timeout(
            const Duration(seconds: 3),
            onTimeout: () => throw TimeoutException('Silent sign-in timeout'),
          )
          .then((event) {
            if (event is GoogleSignInAuthenticationEventSignIn) {
              return event.user;
            }
            return null;
          });

      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      logger.d('Google Auth ID Token (lightweight): ${googleAuth.idToken}');

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: null,
      );

      return await _firebaseAuth.signInWithCredential(credential);
    } catch (e) {
      // Silent sign-in failed, return null
      return null;
    }
  }

  // Sign out from both Google and Firebase
  Future<void> signOut() async {
    await _googleSignIn.disconnect();
    await _firebaseAuth.signOut();
  }
}

// Provider for the repository
final firebaseAuthRepositoryProvider = Provider<FirebaseAuthRepository>((ref) {
  return FirebaseAuthRepository(FirebaseAuth.instance, GoogleSignIn.instance);
});

// StreamProvider for auth state changes
final authStateChangesProvider = StreamProvider<User?>((ref) {
  return ref.watch(firebaseAuthRepositoryProvider).authStateChanges;
});

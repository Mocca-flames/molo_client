import 'package:molo_client/config/api/api_config_provider.dart';
import 'package:molo_client/features/notification/application/notification_provider.dart';
import 'package:logger/logger.dart';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../domain/fcm_notification.dart';

class NotificationService {
  final _logger = Logger(printer: PrettyPrinter());
  final FirebaseMessaging _firebaseMessaging;
  final String? authToken;
  final String baseUrl;

  NotificationService({required this.baseUrl, String? token})
    : _firebaseMessaging = FirebaseMessaging.instance,
      authToken = token;

  Future<String?> getFcmToken() async {
    try {
      // Request permissions
      final settings = await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        return await _firebaseMessaging.getToken();
      }
      return null;
    } catch (e) {
      _logger.e('Error getting FCM token: $e');
      return null;
    }
  }

  Future<void> updateFcmToken(String fcmToken) async {
    if (authToken == null) {
      throw Exception('Authentication token is required');
    }

    final response = await http.post(
      Uri.parse('$baseUrl/api/client/update-fcm-token'),
      headers: {
        'Authorization': 'Bearer $authToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(FcmTokenUpdateRequest(fcmToken: fcmToken).toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update FCM token: ${response.body}');
    }
  }

  Future<void> deleteFcmToken() async {
    try {
      await _firebaseMessaging.deleteToken();
    } catch (e) {
      _logger.e('Error deleting FCM token: $e');
    }
  }

  void configureFirebaseMessaging({
    required void Function(RemoteMessage) onMessage,
    required void Function(RemoteMessage?) onMessageOpenedApp,
    required void Function(RemoteMessage) onBackgroundMessage,
  }) {
    // Foreground messages
    FirebaseMessaging.onMessage.listen(onMessage);

    // When app is opened from terminated state
    FirebaseMessaging.onMessageOpenedApp.listen(onMessageOpenedApp);

    // Background messages are handled by the onBackgroundMessage callback
  }
}

// Riverpod Provider
final notificationServiceProvider = Provider<NotificationService>((ref) {
  final authToken = ref.watch(authTokenFutureProvider).value;
  final baseUrl = ref.watch(apiBaseUrlProvider).value;

  if (baseUrl == null) {
    // This should ideally not happen if app initialization waits for apiBaseUrlProvider
    throw Exception(
      'API Base URL is not available during NotificationService initialization.',
    );
  }

  return NotificationService(baseUrl: baseUrl, token: authToken);
});

import 'package:molo_client/config/api/api_config_provider.dart';
import 'package:logger/logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../domain/fcm_notification.dart';
import '../infrastructure/notification_service.dart';
import '../infrastructure/local_notification_service.dart';
import 'package:molo_client/features/auth/data/firebase_auth_repository.dart';

// Provider for auth token (asynchronously retrieved from Firebase)
final authTokenFutureProvider = FutureProvider<String?>((ref) async {
  final firebaseAuthRepository = ref.watch(firebaseAuthRepositoryProvider);
  return await firebaseAuthRepository.getIdToken();
});

// Provider for notification service
final notificationServiceProvider = Provider<NotificationService>((ref) {
  final authTokenAsync = ref.watch(authTokenFutureProvider);
  final baseUrlAsync = ref.watch(apiBaseUrlProvider);

  // We must wait for the base URL to be available
  final baseUrl = baseUrlAsync.value;

  if (baseUrl == null) {
    // If the base URL is not yet available, we cannot initialize the service.
    // This should be handled by app initialization waiting for apiBaseUrlProvider.
    // For now, we return a placeholder service instance, relying on the app init flow.
    return NotificationService(baseUrl: 'http://placeholder.com', token: null);
  }

  return authTokenAsync.maybeWhen(
    data: (authToken) =>
        NotificationService(baseUrl: baseUrl, token: authToken),
    orElse: () => NotificationService(baseUrl: baseUrl, token: null),
  );
});

// State for current notification
class CurrentNotificationNotifier extends Notifier<PushNotification?> {
  @override
  PushNotification? build() => null;
}

final currentNotificationProvider =
    NotifierProvider<CurrentNotificationNotifier, PushNotification?>(
      CurrentNotificationNotifier.new,
    );

// Provider for FCM token
class FcmTokenNotifier extends Notifier<String?> {
  @override
  String? build() => null;
}

final fcmTokenProvider = NotifierProvider<FcmTokenNotifier, String?>(
  FcmTokenNotifier.new,
);

// Notifier for handling notification operations
class NotificationNotifier extends AsyncNotifier<void> {
  final _logger = Logger(printer: PrettyPrinter());
  late final LocalNotificationService _localNotificationService;

  @override
  Future<void> build() async {
    _localNotificationService = ref.read(localNotificationServiceProvider);
    // Initial state is AsyncValue.data(null) implicitly
  }

  Future<void> initializeNotifications() async {
    state = const AsyncValue.loading();

    try {
      final notificationService = ref.read(notificationServiceProvider);

      // Configure message handlers
      notificationService.configureFirebaseMessaging(
        onMessage: _handleForegroundMessage,
        onMessageOpenedApp: _handleMessageOpenedApp,
        onBackgroundMessage: _handleBackgroundMessage,
      );

      // Get and update FCM token
      final fcmToken = await notificationService.getFcmToken();
      if (fcmToken != null) {
        ref.read(fcmTokenProvider.notifier).state = fcmToken;
        await notificationService.updateFcmToken(fcmToken);
      }

      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  void _handleForegroundMessage(RemoteMessage message) {
    final notification = _parseRemoteMessage(message);
    ref.read(currentNotificationProvider.notifier).state = notification;

    // You can show a local notification here if needed
    _showLocalNotification(notification);
  }

  void _handleMessageOpenedApp(RemoteMessage? message) {
    if (message != null) {
      final notification = _parseRemoteMessage(message);
      ref.read(currentNotificationProvider.notifier).state = notification;
      // Handle navigation or other actions when app is opened from notification
    }
  }

  Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    final notification = _parseRemoteMessage(message);
    // Handle background message
    // You might want to show a local notification
    _showLocalNotification(notification);
  }

  PushNotification _parseRemoteMessage(RemoteMessage message) {
    return PushNotification(
      title: message.notification?.title ?? 'No Title',
      body: message.notification?.body ?? 'No Body',
      data: message.data,
    );
  }

  void _showLocalNotification(PushNotification notification) {
    _localNotificationService.showNotification(
      id: notification.hashCode, // Use hash code for a unique ID
      title: notification.title,
      body: notification.body,
      payload: notification.data.toString(),
    );
    _logger.d(
      'Show notification: ${notification.title} - ${notification.body}',
    );
  }

  Future<void> updateFcmToken() async {
    try {
      final notificationService = ref.read(notificationServiceProvider);
      final fcmToken = await notificationService.getFcmToken();

      if (fcmToken != null) {
        ref.read(fcmTokenProvider.notifier).state = fcmToken;
        await notificationService.updateFcmToken(fcmToken);
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteFcmToken() async {
    try {
      final notificationService = ref.read(notificationServiceProvider);
      await notificationService.deleteFcmToken();
      ref.read(fcmTokenProvider.notifier).state = null;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

// Provider for notification notifier
final notificationNotifierProvider =
    AsyncNotifierProvider<NotificationNotifier, void>(NotificationNotifier.new);

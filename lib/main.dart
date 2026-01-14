import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:molo_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:molo_client/features/notification/infrastructure/local_notification_service.dart';
import 'package:molo_client/features/splash_system/application/app_initialization_provider.dart';
import 'package:molo_client/features/splash_system/presentation/splash_screen.dart';
import 'package:molo_client/navigation/auth_gate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:molo_client/features/current_location/infrastructure/denial_counter_service.dart';
import 'package:molo_client/config/theme/light_theme.dart';
import 'package:molo_client/config/theme/dark_theme.dart';

import 'firebase_options.dart';

// Background message handler (must be top-level)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're running in the background, you need to initialize Firebase
  // if it hasn't been initialized yet.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final logger = Logger(printer: PrettyPrinter());
  logger.i("Handling a background message: ${message.messageId}");

  // Show local notification for background messages
  if (message.notification != null) {
    final localNotificationService = LocalNotificationService();
    await localNotificationService
        .initialize(); // Re-initialize for background context
    await localNotificationService.showNotification(
      id: message.hashCode,
      title: message.notification!.title ?? 'Background Notification',
      body: message.notification!.body ?? 'You have a new message.',
      payload: message.data.toString(),
    );
  }
}

void main() async {
  final logger = Logger(printer: PrettyPrinter());
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // Initialize local notifications
    await LocalNotificationService().initialize();
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    final sharedPreferences = await SharedPreferences.getInstance();

    runApp(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const MainApp(),
      ),
    );
  } catch (e, stackTrace) {
    logger.e("App initialization failed: $e", stackTrace: stackTrace);
    // Optionally, display an error screen or dialog to the user
    runApp(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Center(child: Text('Error during initialization: $e')),
          ),
        ),
      ),
    );
  }
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeAsync = ref.watch(themeNotifierProvider);
    final appInitializationAsync = ref.watch(appInitializationProvider);

    return MaterialApp(
      themeMode: themeAsync.maybeWhen(
        data: (themeModeSetting) => themeModeSetting.toThemeMode(),
        orElse: () => ThemeMode.system, // Default to system while loading
      ),
      theme: lightTheme,
      darkTheme: darkTheme,
      home: appInitializationAsync.when(
        data: (_) => const AuthGate(),
        loading: () => const SplashScreen(),
        error: (error, stack) => Scaffold(
          body: Center(child: Text('Error initializing app: $error')),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/auth/application/auth_notifier.dart';
import 'package:molo_client/features/auth/domain/models/auth_state.dart';
import 'package:molo_client/features/auth/presentation/login_screen.dart';
import 'package:molo_client/features/splash_system/presentation/splash_screen.dart';
import 'package:molo_client/features/current_location/presentation/permission_gate_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authNotifierProvider);

    return authAsync.when(
      data: (authState) => authState.when(
        authenticated: (_) => const PermissionGateScreen(),
        unauthenticated: () => const LoginScreen(),
        error: (message) => Scaffold(
          body: Center(child: Text('Auth Error: $message')),
        ),
        initial: () => const SplashScreen(),
      ),
      loading: () => const SplashScreen(),
      error: (error, _) => Scaffold(
        body: Center(child: Text('Auth Error: $error')),
      ),
    );
  }
}
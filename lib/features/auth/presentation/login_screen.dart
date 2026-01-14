import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/auth/application/auth_notifier.dart';
import 'package:molo_client/features/auth/domain/models/auth_state.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authNotifierProvider);

    return Scaffold(
      body: authAsync.when(
        data: (authState) => authState.when(
          authenticated: (_) => const Center(child: Text('Already authenticated')),
          unauthenticated: () => Center(
            child: ElevatedButton(
              onPressed: () => ref.read(authNotifierProvider.notifier).signInWithGoogle(),
              child: const Text("Continue with Google"),
            ),
          ),
          error: (message) => Center(child: Text('Error: $message')),
          initial: () => const Center(child: CircularProgressIndicator()),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Auth Error: $error')),
      ),
    );
  }
}

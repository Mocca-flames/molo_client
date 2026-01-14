import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:molo_client/features/current_location/application/location_controller.dart';
import 'package:molo_client/navigation/main_navigation.dart';

class PermissionGateScreen extends ConsumerWidget {
  const PermissionGateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationState = ref.watch(locationControllerProvider);

    return Scaffold(
      body: locationState.when(
        data: (location) {
          // Permission granted and location fetched, navigate to Home
          // Using a microtask to avoid build-phase navigation
          Future.microtask(() {
            if (context.mounted) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const MainNavigation()),
              );
            }
          });
          return const Center(child: CircularProgressIndicator());
        },
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Fetching your location...'),
            ],
          ),
        ),
        error: (error, stackTrace) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.location_off,
                    size: 64,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Location Required',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(locationControllerProvider.notifier).retry();
                    },
                    child: const Text('Retry Permission'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
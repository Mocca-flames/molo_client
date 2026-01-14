import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'api_config_repository.dart';

/// Provider for the API configuration repository
final apiConfigRepositoryProvider = Provider<ApiConfigRepository>((ref) {
  return ApiConfigRepository(FirebaseFirestore.instance);
});

/// Provider for the API base URL with fallback
/// This provider fetches the base URL from Firestore and falls back to a hardcoded URL if needed
final apiBaseUrlProvider = FutureProvider<String>((ref) async {
  const fallbackUrl = 'https://fallback.api.com';
  final repository = ref.watch(apiConfigRepositoryProvider);
  return repository.fetchBaseUrlWithFallback(fallbackUrl);
});

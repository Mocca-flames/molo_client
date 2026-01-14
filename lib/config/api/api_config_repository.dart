import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';

class ApiConfigRepository {
  final FirebaseFirestore _firestore;

  ApiConfigRepository(this._firestore);

  /// Fetches the API configuration from Firestore.
  /// Collection: config
  /// Document: api
  /// Field: baseUrl
  ///
  /// Returns the base URL if found, otherwise throws an exception.

  var logger = Logger(printer: PrettyPrinter());
  Future<String> fetchBaseUrl() async {
    try {
      logger.d('Fetching base URL from Firestore');
      final doc = await _firestore.collection('config').doc('api').get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        final baseUrl = data['baseUrl'] as String?;
        if (baseUrl != null && baseUrl.isNotEmpty) {
          logger.d('Base URL found in Firestore: $baseUrl');
          return baseUrl;
        }
      }

      throw Exception('Base URL not found in Firestore');
    } catch (e) {
      throw Exception('Failed to fetch base URL from Firestore: $e');
    }
  }

  /// Fetches the API configuration with fallback.
  /// First tries to fetch from Firestore, if that fails, returns the hardcoded fallback.
  Future<String> fetchBaseUrlWithFallback(String fallbackUrl) async {
    try {
      return await fetchBaseUrl();
    } catch (e) {
      // Log the error if needed
      return fallbackUrl;
    }
  }
}

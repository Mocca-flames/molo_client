import 'dart:convert';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:molo_client/config/constants/google_map_key.dart';
import 'package:molo_client/features/google_maps/domain/models/map_location.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_maps_repository.g.dart';

@riverpod
GoogleMapsRepository googleMapsRepository(Ref ref) {
  return GoogleMapsRepository();
}

class GoogleMapsRepository {
  final String _apiKey = GoogleAPIKey.googleAPI;
  final Logger _logger = Logger();

  /// Fetches directions between two points using the Google Directions API.
  /// Returns an encoded polyline string.
  Future<String?> getRouteCoordinates(LatLng origin, LatLng destination) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json'
      '?origin=${origin.latitude},${origin.longitude}'
      '&destination=${destination.latitude},${destination.longitude}'
      '&key=$_apiKey',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK') {
          return data['routes'][0]['overview_polyline']['points'];
        } else {
          _logger.e('Directions API Error: ${data['status']} - ${data['error_message']}');
          return null;
        }
      } else {
        _logger.e('Failed to fetch directions: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      _logger.e('Error fetching directions: $e');
      return null;
    }
  }

  /// Fetches the address for a given LatLng using the Google Geocoding API.
  Future<String?> getAddressFromLatLng(LatLng position) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/geocode/json'
      '?latlng=${position.latitude},${position.longitude}'
      '&key=$_apiKey',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK') {
          if (data['results'].isNotEmpty) {
            return data['results'][0]['formatted_address'];
          } else {
            return null;
          }
        } else {
          _logger.e('Geocoding API Error: ${data['status']} - ${data['error_message']}');
          return null;
        }
      } else {
        _logger.e('Failed to fetch address: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      _logger.e('Error fetching address: $e');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> getAutocompleteSuggestions(String input) async {
  final url = Uri.parse(
    'https://maps.googleapis.com/maps/api/place/autocomplete/json'
    '?input=$input&components=country:za'
    '&key=$_apiKey',
  );

  try {
    final response = await http.get(url);
    final data = json.decode(response.body);

    if (data['status'] == 'OK') {
      return List<Map<String, dynamic>>.from(data['predictions']);
    } else {
      _logger.e('Autocomplete error: ${data['status']} - ${data['error_message']}');
      return [];
    }
  } catch (e) {
    _logger.e('Autocomplete fetch error: $e');
    return [];
  }
}

Future<MapLocation?> getPlaceDetails(String placeId) async {
  final url = Uri.parse(
    'https://maps.googleapis.com/maps/api/place/details/json'
    '?place_id=$placeId'
    '&fields=geometry,formatted_address,name'
    '&key=$_apiKey',
  );

  try {
    final response = await http.get(url);
    final data = json.decode(response.body);

    if (data['status'] != 'OK') return null;

    final result = data['result'];
    final location = result['geometry']['location'];

    return MapLocation(
      latitude: location['lat'],
      longitude: location['lng'],
      address: result['formatted_address'],
      placeName: result['name'],
    );
  } catch (e) {
    _logger.e('Place details error: $e');
    return null;
  }
}


}
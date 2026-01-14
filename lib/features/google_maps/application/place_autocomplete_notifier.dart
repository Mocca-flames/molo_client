import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../infrastructure/google_maps_repository.dart';
import '../domain/models/map_location.dart';

part 'place_autocomplete_notifier.g.dart';

@riverpod
class PlaceAutocompleteNotifier extends _$PlaceAutocompleteNotifier {
  @override
  List<Map<String, dynamic>> build() => [];

  Future<void> search(String query) async {
    if (query.isEmpty) {
      state = [];
      return;
    }

    final repo = ref.read(googleMapsRepositoryProvider);
    final results = await repo.getAutocompleteSuggestions(query);
    state = results;
  }

  Future<MapLocation?> selectSuggestion(String placeId) async {
    final repo = ref.read(googleMapsRepositoryProvider);
    return await repo.getPlaceDetails(placeId);
  }
}

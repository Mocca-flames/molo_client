import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'denial_counter_service.g.dart';

/// Key used to store the denial count in SharedPreferences.
const String _kDenialCountKey = 'location_denial_count';

/// A service to persistently track the number of times the user has denied
/// location permission.
class DenialCounterService {
  final SharedPreferences _prefs;

  DenialCounterService(this._prefs);

  /// Retrieves the current denial count.
  int getDenialCount() {
    return _prefs.getInt(_kDenialCountKey) ?? 0;
  }

  /// Increments the denial count and returns the new count.
  Future<int> incrementDenialCount() async {
    final currentCount = getDenialCount();
    final newCount = currentCount + 1;
    await _prefs.setInt(_kDenialCountKey, newCount);
    return newCount;
  }

  /// Resets the denial count to zero.
  Future<void> resetDenialCount() async {
    await _prefs.setInt(_kDenialCountKey, 0);
  }
}

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError();
}

@Riverpod(keepAlive: true)
DenialCounterService denialCounterService(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return DenialCounterService(prefs);
}
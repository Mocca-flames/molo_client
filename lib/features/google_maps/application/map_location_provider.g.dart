// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_location_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A stream provider that emits the user's current location as a MapLocation.
/// It uses the robust LocationController to handle permissions and initial fetch,
/// then listens to a stream of position updates from the LocationService.

@ProviderFor(mapLocationStream)
const mapLocationStreamProvider = MapLocationStreamProvider._();

/// A stream provider that emits the user's current location as a MapLocation.
/// It uses the robust LocationController to handle permissions and initial fetch,
/// then listens to a stream of position updates from the LocationService.

final class MapLocationStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<MapLocation>,
          MapLocation,
          Stream<MapLocation>
        >
    with $FutureModifier<MapLocation>, $StreamProvider<MapLocation> {
  /// A stream provider that emits the user's current location as a MapLocation.
  /// It uses the robust LocationController to handle permissions and initial fetch,
  /// then listens to a stream of position updates from the LocationService.
  const MapLocationStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapLocationStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapLocationStreamHash();

  @$internal
  @override
  $StreamProviderElement<MapLocation> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MapLocation> create(Ref ref) {
    return mapLocationStream(ref);
  }
}

String _$mapLocationStreamHash() => r'00c74c4a260c30f32830cbac61c0ce23a5aece9c';

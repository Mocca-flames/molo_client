// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_search_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the address string shown in MapPickerScreen
/// Modern approach: Use @riverpod instead of StateProvider for consistency
/// FIX: Changed from @riverpod.autoDispose to @riverpod (it is autoDispose by default)

@ProviderFor(MapPickerAddress)
const mapPickerAddressProvider = MapPickerAddressProvider._();

/// Provider for the address string shown in MapPickerScreen
/// Modern approach: Use @riverpod instead of StateProvider for consistency
/// FIX: Changed from @riverpod.autoDispose to @riverpod (it is autoDispose by default)
final class MapPickerAddressProvider
    extends $NotifierProvider<MapPickerAddress, String> {
  /// Provider for the address string shown in MapPickerScreen
  /// Modern approach: Use @riverpod instead of StateProvider for consistency
  /// FIX: Changed from @riverpod.autoDispose to @riverpod (it is autoDispose by default)
  const MapPickerAddressProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapPickerAddressProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapPickerAddressHash();

  @$internal
  @override
  MapPickerAddress create() => MapPickerAddress();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$mapPickerAddressHash() => r'c37c099939ebc81efe5344640d1db3dea4db2724';

/// Provider for the address string shown in MapPickerScreen
/// Modern approach: Use @riverpod instead of StateProvider for consistency
/// FIX: Changed from @riverpod.autoDispose to @riverpod (it is autoDispose by default)

abstract class _$MapPickerAddress extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// Search notifier for autocomplete suggestions and reverse geocoding

@ProviderFor(RideSearch)
const rideSearchProvider = RideSearchProvider._();

/// Search notifier for autocomplete suggestions and reverse geocoding
final class RideSearchProvider
    extends $NotifierProvider<RideSearch, List<Map<String, dynamic>>> {
  /// Search notifier for autocomplete suggestions and reverse geocoding
  const RideSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rideSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rideSearchHash();

  @$internal
  @override
  RideSearch create() => RideSearch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Map<String, dynamic>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Map<String, dynamic>>>(value),
    );
  }
}

String _$rideSearchHash() => r'058decd206ab832384a19662a3f73e85c747fc5d';

/// Search notifier for autocomplete suggestions and reverse geocoding

abstract class _$RideSearch extends $Notifier<List<Map<String, dynamic>>> {
  List<Map<String, dynamic>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<List<Map<String, dynamic>>, List<Map<String, dynamic>>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                List<Map<String, dynamic>>,
                List<Map<String, dynamic>>
              >,
              List<Map<String, dynamic>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

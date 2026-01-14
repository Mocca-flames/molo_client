// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_map_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GoogleMapNotifier)
const googleMapProvider = GoogleMapNotifierProvider._();

final class GoogleMapNotifierProvider
    extends $NotifierProvider<GoogleMapNotifier, MapState> {
  const GoogleMapNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleMapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleMapNotifierHash();

  @$internal
  @override
  GoogleMapNotifier create() => GoogleMapNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MapState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MapState>(value),
    );
  }
}

String _$googleMapNotifierHash() => r'11458d99381eae12302d144ee4480e6f0529d6ac';

abstract class _$GoogleMapNotifier extends $Notifier<MapState> {
  MapState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<MapState, MapState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MapState, MapState>,
              MapState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

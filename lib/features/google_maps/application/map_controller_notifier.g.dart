// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_controller_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MapControllerNotifier)
const mapControllerProvider = MapControllerNotifierProvider._();

final class MapControllerNotifierProvider
    extends $NotifierProvider<MapControllerNotifier, void> {
  const MapControllerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapControllerNotifierHash();

  @$internal
  @override
  MapControllerNotifier create() => MapControllerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$mapControllerNotifierHash() =>
    r'5ad7ea699f62bd2de6a86f5fe9d68f128293de9f';

abstract class _$MapControllerNotifier extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}

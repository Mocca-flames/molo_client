// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LocationService)
const locationServiceProvider = LocationServiceProvider._();

final class LocationServiceProvider
    extends $StreamNotifierProvider<LocationService, MapLocation> {
  const LocationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationServiceHash();

  @$internal
  @override
  LocationService create() => LocationService();
}

String _$locationServiceHash() => r'0f24a5deb3a1efb50857582850058bd6addc28ef';

abstract class _$LocationService extends $StreamNotifier<MapLocation> {
  Stream<MapLocation> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<MapLocation>, MapLocation>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MapLocation>, MapLocation>,
              AsyncValue<MapLocation>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

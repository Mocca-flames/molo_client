// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_maps_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(googleMapsRepository)
const googleMapsRepositoryProvider = GoogleMapsRepositoryProvider._();

final class GoogleMapsRepositoryProvider
    extends
        $FunctionalProvider<
          GoogleMapsRepository,
          GoogleMapsRepository,
          GoogleMapsRepository
        >
    with $Provider<GoogleMapsRepository> {
  const GoogleMapsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleMapsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleMapsRepositoryHash();

  @$internal
  @override
  $ProviderElement<GoogleMapsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoogleMapsRepository create(Ref ref) {
    return googleMapsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoogleMapsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoogleMapsRepository>(value),
    );
  }
}

String _$googleMapsRepositoryHash() =>
    r'3e0720759bd1f9bd37c023119b2f2d9d86ffbd77';

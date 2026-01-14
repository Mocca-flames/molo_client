// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_autocomplete_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlaceAutocompleteNotifier)
const placeAutocompleteProvider = PlaceAutocompleteNotifierProvider._();

final class PlaceAutocompleteNotifierProvider
    extends
        $NotifierProvider<
          PlaceAutocompleteNotifier,
          List<Map<String, dynamic>>
        > {
  const PlaceAutocompleteNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeAutocompleteProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeAutocompleteNotifierHash();

  @$internal
  @override
  PlaceAutocompleteNotifier create() => PlaceAutocompleteNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Map<String, dynamic>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Map<String, dynamic>>>(value),
    );
  }
}

String _$placeAutocompleteNotifierHash() =>
    r'35b95f305ac5309f452882df62d923e1f77e2098';

abstract class _$PlaceAutocompleteNotifier
    extends $Notifier<List<Map<String, dynamic>>> {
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

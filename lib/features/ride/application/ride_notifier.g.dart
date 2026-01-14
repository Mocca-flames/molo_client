// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RideNotifier)
const rideProvider = RideNotifierProvider._();

final class RideNotifierProvider
    extends $NotifierProvider<RideNotifier, RideState> {
  const RideNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rideProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rideNotifierHash();

  @$internal
  @override
  RideNotifier create() => RideNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RideState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RideState>(value),
    );
  }
}

String _$rideNotifierHash() => r'ffd9a6a94211ba1637c2533707a4121d58628272';

abstract class _$RideNotifier extends $Notifier<RideState> {
  RideState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<RideState, RideState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RideState, RideState>,
              RideState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

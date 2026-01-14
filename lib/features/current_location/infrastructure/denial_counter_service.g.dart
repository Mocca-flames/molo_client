// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'denial_counter_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
const sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  const SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'1a6250efdc19e86c923ceb598a77ff74d64378e6';

@ProviderFor(denialCounterService)
const denialCounterServiceProvider = DenialCounterServiceProvider._();

final class DenialCounterServiceProvider
    extends
        $FunctionalProvider<
          DenialCounterService,
          DenialCounterService,
          DenialCounterService
        >
    with $Provider<DenialCounterService> {
  const DenialCounterServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'denialCounterServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$denialCounterServiceHash();

  @$internal
  @override
  $ProviderElement<DenialCounterService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DenialCounterService create(Ref ref) {
    return denialCounterService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DenialCounterService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DenialCounterService>(value),
    );
  }
}

String _$denialCounterServiceHash() =>
    r'5eceb6caa46ff44b66fcecf2e36c800d4fd184bd';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bottom_sheet_height_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for tracking bottom sheet height to adjust map padding

@ProviderFor(BottomSheetHeight)
const bottomSheetHeightProvider = BottomSheetHeightProvider._();

/// Provider for tracking bottom sheet height to adjust map padding
final class BottomSheetHeightProvider
    extends $NotifierProvider<BottomSheetHeight, double> {
  /// Provider for tracking bottom sheet height to adjust map padding
  const BottomSheetHeightProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bottomSheetHeightProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bottomSheetHeightHash();

  @$internal
  @override
  BottomSheetHeight create() => BottomSheetHeight();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$bottomSheetHeightHash() => r'4bc96cdc84ad843d7c88730cf64e7999aa0091f3';

/// Provider for tracking bottom sheet height to adjust map padding

abstract class _$BottomSheetHeight extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

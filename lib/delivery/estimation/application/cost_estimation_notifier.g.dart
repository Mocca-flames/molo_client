// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_estimation_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CostEstimationNotifier)
const costEstimationProvider = CostEstimationNotifierProvider._();

final class CostEstimationNotifierProvider
    extends
        $AsyncNotifierProvider<CostEstimationNotifier, CostEstimateResponse?> {
  const CostEstimationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'costEstimationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$costEstimationNotifierHash();

  @$internal
  @override
  CostEstimationNotifier create() => CostEstimationNotifier();
}

String _$costEstimationNotifierHash() =>
    r'b1bdab8802718c5b8c1a90c0c0434c91bb33c65a';

abstract class _$CostEstimationNotifier
    extends $AsyncNotifier<CostEstimateResponse?> {
  FutureOr<CostEstimateResponse?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<CostEstimateResponse?>, CostEstimateResponse?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CostEstimateResponse?>,
                CostEstimateResponse?
              >,
              AsyncValue<CostEstimateResponse?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

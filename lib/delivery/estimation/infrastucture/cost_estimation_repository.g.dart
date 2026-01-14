// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_estimation_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(estimationRepository)
const estimationRepositoryProvider = EstimationRepositoryProvider._();

final class EstimationRepositoryProvider
    extends
        $FunctionalProvider<
          EstimationRepository,
          EstimationRepository,
          EstimationRepository
        >
    with $Provider<EstimationRepository> {
  const EstimationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'estimationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$estimationRepositoryHash();

  @$internal
  @override
  $ProviderElement<EstimationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EstimationRepository create(Ref ref) {
    return estimationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstimationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstimationRepository>(value),
    );
  }
}

String _$estimationRepositoryHash() =>
    r'9362079e02b1df2e459070d5a97aa059c2afcfc9';

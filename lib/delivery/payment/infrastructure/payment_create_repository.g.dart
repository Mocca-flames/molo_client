// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_create_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(paymentCreateRepository)
const paymentCreateRepositoryProvider = PaymentCreateRepositoryProvider._();

final class PaymentCreateRepositoryProvider
    extends
        $FunctionalProvider<
          PaymentCreateRepository,
          PaymentCreateRepository,
          PaymentCreateRepository
        >
    with $Provider<PaymentCreateRepository> {
  const PaymentCreateRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'paymentCreateRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$paymentCreateRepositoryHash();

  @$internal
  @override
  $ProviderElement<PaymentCreateRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PaymentCreateRepository create(Ref ref) {
    return paymentCreateRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PaymentCreateRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PaymentCreateRepository>(value),
    );
  }
}

String _$paymentCreateRepositoryHash() =>
    r'934c975fa0388465453b0738ef8968b887255245';

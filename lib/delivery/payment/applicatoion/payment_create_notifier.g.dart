// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_create_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PaymentCreateNotifier)
const paymentCreateProvider = PaymentCreateNotifierProvider._();

final class PaymentCreateNotifierProvider
    extends $AsyncNotifierProvider<PaymentCreateNotifier, PaymentCreate?> {
  const PaymentCreateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'paymentCreateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$paymentCreateNotifierHash();

  @$internal
  @override
  PaymentCreateNotifier create() => PaymentCreateNotifier();
}

String _$paymentCreateNotifierHash() =>
    r'52b375fa8e8472bee627a3974f6fb320aa8c0a97';

abstract class _$PaymentCreateNotifier extends $AsyncNotifier<PaymentCreate?> {
  FutureOr<PaymentCreate?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<PaymentCreate?>, PaymentCreate?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PaymentCreate?>, PaymentCreate?>,
              AsyncValue<PaymentCreate?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

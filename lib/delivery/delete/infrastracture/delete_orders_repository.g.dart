// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_orders_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deleteOrdersRepository)
const deleteOrdersRepositoryProvider = DeleteOrdersRepositoryProvider._();

final class DeleteOrdersRepositoryProvider
    extends
        $FunctionalProvider<
          DeleteOrdersRepository,
          DeleteOrdersRepository,
          DeleteOrdersRepository
        >
    with $Provider<DeleteOrdersRepository> {
  const DeleteOrdersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteOrdersRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteOrdersRepositoryHash();

  @$internal
  @override
  $ProviderElement<DeleteOrdersRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteOrdersRepository create(Ref ref) {
    return deleteOrdersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteOrdersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteOrdersRepository>(value),
    );
  }
}

String _$deleteOrdersRepositoryHash() =>
    r'2af0c71f68ebd465088dc7c31e7e38d945dc3318';

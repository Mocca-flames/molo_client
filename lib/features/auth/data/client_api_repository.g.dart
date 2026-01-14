// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_api_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(clientApiRepository)
const clientApiRepositoryProvider = ClientApiRepositoryProvider._();

final class ClientApiRepositoryProvider
    extends
        $FunctionalProvider<
          ClientApiRepository,
          ClientApiRepository,
          ClientApiRepository
        >
    with $Provider<ClientApiRepository> {
  const ClientApiRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientApiRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientApiRepositoryHash();

  @$internal
  @override
  $ProviderElement<ClientApiRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ClientApiRepository create(Ref ref) {
    return clientApiRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientApiRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientApiRepository>(value),
    );
  }
}

String _$clientApiRepositoryHash() =>
    r'a0ab763d768cdaa11f7642e811ed62fd8519f605';

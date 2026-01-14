


import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/models/payment_create.dart';
import '../domain/models/payment_create_request.dart';
import '../infrastructure/payment_create_repository.dart';

part 'payment_create_notifier.g.dart';

@Riverpod(keepAlive: true)
class PaymentCreateNotifier extends _$PaymentCreateNotifier {
  final Logger _logger = Logger(printer: PrettyPrinter());
  @override
  FutureOr<PaymentCreate?> build() {
    return null;
  }

  /// Creates a new payment for the given request parameters
  Future<void> createPayment(PaymentCreateRequest request) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(paymentCreateRepositoryProvider);
      final response = await repository.createPayment(request);

      return response;
    });
    state.whenOrNull(
      error: (error, stackTrace) {
        _logger.e(
          'Error estimating cost',
          error: error,
          stackTrace: stackTrace,
        );
      },
    );
  }
}
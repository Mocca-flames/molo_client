import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:logger/logger.dart';

import '../domain/models/cost_estimate_request.dart';
import '../domain/models/cost_estimate_response.dart';
import '../infrastucture/cost_estimation_repository.dart';

part 'cost_estimation_notifier.g.dart';

@Riverpod(keepAlive: true)
class CostEstimationNotifier extends _$CostEstimationNotifier {
  final Logger _logger = Logger(printer: PrettyPrinter());

  @override
  FutureOr<CostEstimateResponse?> build() {
    return null;
  }

  /// Fetches cost estimate for the given request parameters
  Future<void> estimateCost(CostEstimateRequest request) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(estimationRepositoryProvider);
      final response = await repository.estimateCost(request);

      _logger.i('Cost estimated successfully: ${response.estimate.total}');
      return response;
    });

    // Log errors if they occur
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

  /// Clears the current cost estimate
  void resetState() {
    state = const AsyncData(null);
  }

}

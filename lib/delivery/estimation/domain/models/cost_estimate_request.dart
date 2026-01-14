// cost_estimate_request.dart
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../order/domain/models/service_type.dart';

part 'cost_estimate_request.freezed.dart';
part 'cost_estimate_request.g.dart';

@freezed
sealed class CostEstimateRequest with _$CostEstimateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CostEstimateRequest({
    required ServiceType serviceType,
    required double pickupLatitude,
    required double pickupLongitude,
    required double dropoffLatitude,
    required double dropoffLongitude,

    // Optional service-specific fields
    int? passengerCount,
    String? vehicleType,
    List<String>? mobilityNeeds,
    String? transportType,
    String? packageSize,
    String? deliveryTimePreference,
  }) = _CostEstimateRequest;

  factory CostEstimateRequest.fromJson(Map<String, dynamic> json) =>
      _$CostEstimateRequestFromJson(json);
}

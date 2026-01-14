import 'package:freezed_annotation/freezed_annotation.dart';

part 'cost_estimate_response.freezed.dart';
part 'cost_estimate_response.g.dart';

@freezed
sealed class CostEstimate with _$CostEstimate {
  // Add this annotation here
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CostEstimate({
    double? baseFare,                  // Maps to 'base_fare'
    double? distanceFare,              // Maps to 'distance_fare'
    double? serviceFee,                // Maps to 'service_fee'
    double? total,
    int? estimatedDurationMinutes,     // Maps to 'estimated_duration_minutes'
    String? currency,
    double? surgeMultiplier,           // Maps to 'surge_multiplier'
    double? medicalSurcharge,          // Maps to 'medical_surcharge'
    double? packageSurcharge,          // Maps to 'package_surcharge'
    double? deliveryFee,               // Maps to 'delivery_fee'
  }) = _CostEstimate;

  factory CostEstimate.fromJson(Map<String, dynamic> json) =>
      _$CostEstimateFromJson(json);
}

@freezed
sealed class CostEstimateResponse with _$CostEstimateResponse {
  // Add this annotation here as well
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CostEstimateResponse({
    required CostEstimate estimate,
    String? validUntil,                // Maps to 'valid_until'
    String? specialInstructions,       // Maps to 'special_instructions'
  }) = _CostEstimateResponse;

  factory CostEstimateResponse.fromJson(Map<String, dynamic> json) =>
      _$CostEstimateResponseFromJson(json);
}
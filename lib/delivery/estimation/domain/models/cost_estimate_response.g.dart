// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_estimate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CostEstimate _$CostEstimateFromJson(Map<String, dynamic> json) =>
    _CostEstimate(
      baseFare: (json['base_fare'] as num?)?.toDouble(),
      distanceFare: (json['distance_fare'] as num?)?.toDouble(),
      serviceFee: (json['service_fee'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
      estimatedDurationMinutes: (json['estimated_duration_minutes'] as num?)
          ?.toInt(),
      currency: json['currency'] as String?,
      surgeMultiplier: (json['surge_multiplier'] as num?)?.toDouble(),
      medicalSurcharge: (json['medical_surcharge'] as num?)?.toDouble(),
      packageSurcharge: (json['package_surcharge'] as num?)?.toDouble(),
      deliveryFee: (json['delivery_fee'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CostEstimateToJson(_CostEstimate instance) =>
    <String, dynamic>{
      'base_fare': instance.baseFare,
      'distance_fare': instance.distanceFare,
      'service_fee': instance.serviceFee,
      'total': instance.total,
      'estimated_duration_minutes': instance.estimatedDurationMinutes,
      'currency': instance.currency,
      'surge_multiplier': instance.surgeMultiplier,
      'medical_surcharge': instance.medicalSurcharge,
      'package_surcharge': instance.packageSurcharge,
      'delivery_fee': instance.deliveryFee,
    };

_CostEstimateResponse _$CostEstimateResponseFromJson(
  Map<String, dynamic> json,
) => _CostEstimateResponse(
  estimate: CostEstimate.fromJson(json['estimate'] as Map<String, dynamic>),
  validUntil: json['valid_until'] as String?,
  specialInstructions: json['special_instructions'] as String?,
);

Map<String, dynamic> _$CostEstimateResponseToJson(
  _CostEstimateResponse instance,
) => <String, dynamic>{
  'estimate': instance.estimate,
  'valid_until': instance.validUntil,
  'special_instructions': instance.specialInstructions,
};

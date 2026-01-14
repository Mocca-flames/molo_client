// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_estimate_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CostEstimateRequest _$CostEstimateRequestFromJson(Map<String, dynamic> json) =>
    _CostEstimateRequest(
      serviceType: $enumDecode(_$ServiceTypeEnumMap, json['service_type']),
      pickupLatitude: (json['pickup_latitude'] as num).toDouble(),
      pickupLongitude: (json['pickup_longitude'] as num).toDouble(),
      dropoffLatitude: (json['dropoff_latitude'] as num).toDouble(),
      dropoffLongitude: (json['dropoff_longitude'] as num).toDouble(),
      passengerCount: (json['passenger_count'] as num?)?.toInt(),
      vehicleType: json['vehicle_type'] as String?,
      mobilityNeeds: (json['mobility_needs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      transportType: json['transport_type'] as String?,
      packageSize: json['package_size'] as String?,
      deliveryTimePreference: json['delivery_time_preference'] as String?,
    );

Map<String, dynamic> _$CostEstimateRequestToJson(
  _CostEstimateRequest instance,
) => <String, dynamic>{
  'service_type': _$ServiceTypeEnumMap[instance.serviceType]!,
  'pickup_latitude': instance.pickupLatitude,
  'pickup_longitude': instance.pickupLongitude,
  'dropoff_latitude': instance.dropoffLatitude,
  'dropoff_longitude': instance.dropoffLongitude,
  'passenger_count': instance.passengerCount,
  'vehicle_type': instance.vehicleType,
  'mobility_needs': instance.mobilityNeeds,
  'transport_type': instance.transportType,
  'package_size': instance.packageSize,
  'delivery_time_preference': instance.deliveryTimePreference,
};

const _$ServiceTypeEnumMap = {
  ServiceType.patientTransport: 'patient_transport',
  ServiceType.parcelDelivery: 'parcel_delivery',
  ServiceType.foodDelivery: 'food_delivery',
  ServiceType.rideHailing: 'ride_hailing',
};

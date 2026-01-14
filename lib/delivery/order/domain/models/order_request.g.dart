// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderRequest _$OrderRequestFromJson(Map<String, dynamic> json) =>
    _OrderRequest(
      orderType: $enumDecode(_$ServiceTypeEnumMap, json['order_type']),
      pickupAddress: json['pickup_address'] as String,
      pickupLatitude: json['pickup_latitude'] as String,
      pickupLongitude: json['pickup_longitude'] as String,
      dropoffAddress: json['dropoff_address'] as String,
      dropoffLatitude: json['dropoff_latitude'] as String,
      dropoffLongitude: json['dropoff_longitude'] as String,
      distanceKm: json['distance_km'] as String?,
      specialInstructions: json['special_instructions'] as String?,
      clientId: json['client_id'] as String?,
      patientDetails: json['patient_details'] as String?,
      medicalItems: json['medical_items'] as String?,
      mobilityNeeds: json['mobility_needs'] as String?,
      packageSize: json['package_size'] as String?,
      recipientContact: json['recipient_contact'] as String?,
      passengerCount: (json['passenger_count'] as num?)?.toInt(),
      vehicleType: json['vehicle_type'] as String?,
      deliveryTimePreference: json['delivery_time_preference'] as String?,
    );

Map<String, dynamic> _$OrderRequestToJson(_OrderRequest instance) =>
    <String, dynamic>{
      'order_type': _$ServiceTypeEnumMap[instance.orderType]!,
      'pickup_address': instance.pickupAddress,
      'pickup_latitude': instance.pickupLatitude,
      'pickup_longitude': instance.pickupLongitude,
      'dropoff_address': instance.dropoffAddress,
      'dropoff_latitude': instance.dropoffLatitude,
      'dropoff_longitude': instance.dropoffLongitude,
      'distance_km': instance.distanceKm,
      'special_instructions': instance.specialInstructions,
      'client_id': instance.clientId,
      'patient_details': instance.patientDetails,
      'medical_items': instance.medicalItems,
      'mobility_needs': instance.mobilityNeeds,
      'package_size': instance.packageSize,
      'recipient_contact': instance.recipientContact,
      'passenger_count': instance.passengerCount,
      'vehicle_type': instance.vehicleType,
      'delivery_time_preference': instance.deliveryTimePreference,
    };

const _$ServiceTypeEnumMap = {
  ServiceType.patientTransport: 'patient_transport',
  ServiceType.parcelDelivery: 'parcel_delivery',
  ServiceType.foodDelivery: 'food_delivery',
  ServiceType.rideHailing: 'ride_hailing',
};

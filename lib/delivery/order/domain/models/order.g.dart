// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  id: json['id'] as String,
  clientId: json['client_id'] as String,
  driverId: json['driver_id'] as String?,
  orderType: json['order_type'] as String,
  status: json['status'] as String,
  pickupAddress: json['pickup_address'] as String,
  pickupLatitude: json['pickup_latitude'] as String,
  pickupLongitude: json['pickup_longitude'] as String,
  dropoffAddress: json['dropoff_address'] as String,
  dropoffLatitude: json['dropoff_latitude'] as String,
  dropoffLongitude: json['dropoff_longitude'] as String,
  price: const StringToDoubleConverter().fromJson(json['price']),
  distanceKm: const StringToDoubleConverter().fromJson(json['distance_km']),
  specialInstructions: json['special_instructions'] as String?,
  createdAt: const StringToDateTimeConverter().fromJson(json['created_at']),
  paymentStatus: json['payment_status'] as String,
  totalPaid: const StringToDoubleConverter().fromJson(json['total_paid']),
  totalRefunded: const StringToDoubleConverter().fromJson(
    json['total_refunded'],
  ),
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'id': instance.id,
  'client_id': instance.clientId,
  'driver_id': instance.driverId,
  'order_type': instance.orderType,
  'status': instance.status,
  'pickup_address': instance.pickupAddress,
  'pickup_latitude': instance.pickupLatitude,
  'pickup_longitude': instance.pickupLongitude,
  'dropoff_address': instance.dropoffAddress,
  'dropoff_latitude': instance.dropoffLatitude,
  'dropoff_longitude': instance.dropoffLongitude,
  'price': const StringToDoubleConverter().toJson(instance.price),
  'distance_km': const StringToDoubleConverter().toJson(instance.distanceKm),
  'special_instructions': instance.specialInstructions,
  'created_at': const StringToDateTimeConverter().toJson(instance.createdAt),
  'payment_status': instance.paymentStatus,
  'total_paid': const StringToDoubleConverter().toJson(instance.totalPaid),
  'total_refunded': const StringToDoubleConverter().toJson(
    instance.totalRefunded,
  ),
};

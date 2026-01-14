// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pickup_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PickupLocation _$PickupLocationFromJson(Map<String, dynamic> json) =>
    _PickupLocation(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      formattedAddress: json['formattedAddress'] as String,
    );

Map<String, dynamic> _$PickupLocationToJson(_PickupLocation instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'formattedAddress': instance.formattedAddress,
    };

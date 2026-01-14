// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MapLocation _$MapLocationFromJson(Map<String, dynamic> json) => _MapLocation(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  address: json['address'] as String?,
  placeName: json['placeName'] as String?,
  isCurrentLocation: json['isCurrentLocation'] as bool? ?? false,
);

Map<String, dynamic> _$MapLocationToJson(_MapLocation instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'placeName': instance.placeName,
      'isCurrentLocation': instance.isCurrentLocation,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MapLocation {

 double get latitude; double get longitude; String? get address; String? get placeName; bool get isCurrentLocation;
/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapLocationCopyWith<MapLocation> get copyWith => _$MapLocationCopyWithImpl<MapLocation>(this as MapLocation, _$identity);

  /// Serializes this MapLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapLocation&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.address, address) || other.address == address)&&(identical(other.placeName, placeName) || other.placeName == placeName)&&(identical(other.isCurrentLocation, isCurrentLocation) || other.isCurrentLocation == isCurrentLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,address,placeName,isCurrentLocation);

@override
String toString() {
  return 'MapLocation(latitude: $latitude, longitude: $longitude, address: $address, placeName: $placeName, isCurrentLocation: $isCurrentLocation)';
}


}

/// @nodoc
abstract mixin class $MapLocationCopyWith<$Res>  {
  factory $MapLocationCopyWith(MapLocation value, $Res Function(MapLocation) _then) = _$MapLocationCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String? address, String? placeName, bool isCurrentLocation
});




}
/// @nodoc
class _$MapLocationCopyWithImpl<$Res>
    implements $MapLocationCopyWith<$Res> {
  _$MapLocationCopyWithImpl(this._self, this._then);

  final MapLocation _self;
  final $Res Function(MapLocation) _then;

/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? address = freezed,Object? placeName = freezed,Object? isCurrentLocation = null,}) {
  return _then(_self.copyWith(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,placeName: freezed == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String?,isCurrentLocation: null == isCurrentLocation ? _self.isCurrentLocation : isCurrentLocation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MapLocation].
extension MapLocationPatterns on MapLocation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapLocation value)  $default,){
final _that = this;
switch (_that) {
case _MapLocation():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapLocation value)?  $default,){
final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String? address,  String? placeName,  bool isCurrentLocation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
return $default(_that.latitude,_that.longitude,_that.address,_that.placeName,_that.isCurrentLocation);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String? address,  String? placeName,  bool isCurrentLocation)  $default,) {final _that = this;
switch (_that) {
case _MapLocation():
return $default(_that.latitude,_that.longitude,_that.address,_that.placeName,_that.isCurrentLocation);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String? address,  String? placeName,  bool isCurrentLocation)?  $default,) {final _that = this;
switch (_that) {
case _MapLocation() when $default != null:
return $default(_that.latitude,_that.longitude,_that.address,_that.placeName,_that.isCurrentLocation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MapLocation extends MapLocation {
  const _MapLocation({required this.latitude, required this.longitude, this.address, this.placeName, this.isCurrentLocation = false}): super._();
  factory _MapLocation.fromJson(Map<String, dynamic> json) => _$MapLocationFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override final  String? address;
@override final  String? placeName;
@override@JsonKey() final  bool isCurrentLocation;

/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapLocationCopyWith<_MapLocation> get copyWith => __$MapLocationCopyWithImpl<_MapLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MapLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapLocation&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.address, address) || other.address == address)&&(identical(other.placeName, placeName) || other.placeName == placeName)&&(identical(other.isCurrentLocation, isCurrentLocation) || other.isCurrentLocation == isCurrentLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,address,placeName,isCurrentLocation);

@override
String toString() {
  return 'MapLocation(latitude: $latitude, longitude: $longitude, address: $address, placeName: $placeName, isCurrentLocation: $isCurrentLocation)';
}


}

/// @nodoc
abstract mixin class _$MapLocationCopyWith<$Res> implements $MapLocationCopyWith<$Res> {
  factory _$MapLocationCopyWith(_MapLocation value, $Res Function(_MapLocation) _then) = __$MapLocationCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String? address, String? placeName, bool isCurrentLocation
});




}
/// @nodoc
class __$MapLocationCopyWithImpl<$Res>
    implements _$MapLocationCopyWith<$Res> {
  __$MapLocationCopyWithImpl(this._self, this._then);

  final _MapLocation _self;
  final $Res Function(_MapLocation) _then;

/// Create a copy of MapLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? address = freezed,Object? placeName = freezed,Object? isCurrentLocation = null,}) {
  return _then(_MapLocation(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,placeName: freezed == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String?,isCurrentLocation: null == isCurrentLocation ? _self.isCurrentLocation : isCurrentLocation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

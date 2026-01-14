// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pickup_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PickupLocation {

 double get latitude; double get longitude; String get formattedAddress;
/// Create a copy of PickupLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickupLocationCopyWith<PickupLocation> get copyWith => _$PickupLocationCopyWithImpl<PickupLocation>(this as PickupLocation, _$identity);

  /// Serializes this PickupLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickupLocation&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.formattedAddress, formattedAddress) || other.formattedAddress == formattedAddress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,formattedAddress);

@override
String toString() {
  return 'PickupLocation(latitude: $latitude, longitude: $longitude, formattedAddress: $formattedAddress)';
}


}

/// @nodoc
abstract mixin class $PickupLocationCopyWith<$Res>  {
  factory $PickupLocationCopyWith(PickupLocation value, $Res Function(PickupLocation) _then) = _$PickupLocationCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String formattedAddress
});




}
/// @nodoc
class _$PickupLocationCopyWithImpl<$Res>
    implements $PickupLocationCopyWith<$Res> {
  _$PickupLocationCopyWithImpl(this._self, this._then);

  final PickupLocation _self;
  final $Res Function(PickupLocation) _then;

/// Create a copy of PickupLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? formattedAddress = null,}) {
  return _then(_self.copyWith(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,formattedAddress: null == formattedAddress ? _self.formattedAddress : formattedAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PickupLocation].
extension PickupLocationPatterns on PickupLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickupLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickupLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickupLocation value)  $default,){
final _that = this;
switch (_that) {
case _PickupLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickupLocation value)?  $default,){
final _that = this;
switch (_that) {
case _PickupLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String formattedAddress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickupLocation() when $default != null:
return $default(_that.latitude,_that.longitude,_that.formattedAddress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String formattedAddress)  $default,) {final _that = this;
switch (_that) {
case _PickupLocation():
return $default(_that.latitude,_that.longitude,_that.formattedAddress);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String formattedAddress)?  $default,) {final _that = this;
switch (_that) {
case _PickupLocation() when $default != null:
return $default(_that.latitude,_that.longitude,_that.formattedAddress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PickupLocation extends PickupLocation {
  const _PickupLocation({required this.latitude, required this.longitude, required this.formattedAddress}): super._();
  factory _PickupLocation.fromJson(Map<String, dynamic> json) => _$PickupLocationFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override final  String formattedAddress;

/// Create a copy of PickupLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickupLocationCopyWith<_PickupLocation> get copyWith => __$PickupLocationCopyWithImpl<_PickupLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PickupLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickupLocation&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.formattedAddress, formattedAddress) || other.formattedAddress == formattedAddress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,formattedAddress);

@override
String toString() {
  return 'PickupLocation(latitude: $latitude, longitude: $longitude, formattedAddress: $formattedAddress)';
}


}

/// @nodoc
abstract mixin class _$PickupLocationCopyWith<$Res> implements $PickupLocationCopyWith<$Res> {
  factory _$PickupLocationCopyWith(_PickupLocation value, $Res Function(_PickupLocation) _then) = __$PickupLocationCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String formattedAddress
});




}
/// @nodoc
class __$PickupLocationCopyWithImpl<$Res>
    implements _$PickupLocationCopyWith<$Res> {
  __$PickupLocationCopyWithImpl(this._self, this._then);

  final _PickupLocation _self;
  final $Res Function(_PickupLocation) _then;

/// Create a copy of PickupLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? formattedAddress = null,}) {
  return _then(_PickupLocation(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,formattedAddress: null == formattedAddress ? _self.formattedAddress : formattedAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on

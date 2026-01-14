// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cost_estimate_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CostEstimateRequest {

 ServiceType get serviceType; double get pickupLatitude; double get pickupLongitude; double get dropoffLatitude; double get dropoffLongitude;// Optional service-specific fields
 int? get passengerCount; String? get vehicleType; List<String>? get mobilityNeeds; String? get transportType; String? get packageSize; String? get deliveryTimePreference;
/// Create a copy of CostEstimateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostEstimateRequestCopyWith<CostEstimateRequest> get copyWith => _$CostEstimateRequestCopyWithImpl<CostEstimateRequest>(this as CostEstimateRequest, _$identity);

  /// Serializes this CostEstimateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostEstimateRequest&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.pickupLatitude, pickupLatitude) || other.pickupLatitude == pickupLatitude)&&(identical(other.pickupLongitude, pickupLongitude) || other.pickupLongitude == pickupLongitude)&&(identical(other.dropoffLatitude, dropoffLatitude) || other.dropoffLatitude == dropoffLatitude)&&(identical(other.dropoffLongitude, dropoffLongitude) || other.dropoffLongitude == dropoffLongitude)&&(identical(other.passengerCount, passengerCount) || other.passengerCount == passengerCount)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&const DeepCollectionEquality().equals(other.mobilityNeeds, mobilityNeeds)&&(identical(other.transportType, transportType) || other.transportType == transportType)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&(identical(other.deliveryTimePreference, deliveryTimePreference) || other.deliveryTimePreference == deliveryTimePreference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serviceType,pickupLatitude,pickupLongitude,dropoffLatitude,dropoffLongitude,passengerCount,vehicleType,const DeepCollectionEquality().hash(mobilityNeeds),transportType,packageSize,deliveryTimePreference);

@override
String toString() {
  return 'CostEstimateRequest(serviceType: $serviceType, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, passengerCount: $passengerCount, vehicleType: $vehicleType, mobilityNeeds: $mobilityNeeds, transportType: $transportType, packageSize: $packageSize, deliveryTimePreference: $deliveryTimePreference)';
}


}

/// @nodoc
abstract mixin class $CostEstimateRequestCopyWith<$Res>  {
  factory $CostEstimateRequestCopyWith(CostEstimateRequest value, $Res Function(CostEstimateRequest) _then) = _$CostEstimateRequestCopyWithImpl;
@useResult
$Res call({
 ServiceType serviceType, double pickupLatitude, double pickupLongitude, double dropoffLatitude, double dropoffLongitude, int? passengerCount, String? vehicleType, List<String>? mobilityNeeds, String? transportType, String? packageSize, String? deliveryTimePreference
});




}
/// @nodoc
class _$CostEstimateRequestCopyWithImpl<$Res>
    implements $CostEstimateRequestCopyWith<$Res> {
  _$CostEstimateRequestCopyWithImpl(this._self, this._then);

  final CostEstimateRequest _self;
  final $Res Function(CostEstimateRequest) _then;

/// Create a copy of CostEstimateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceType = null,Object? pickupLatitude = null,Object? pickupLongitude = null,Object? dropoffLatitude = null,Object? dropoffLongitude = null,Object? passengerCount = freezed,Object? vehicleType = freezed,Object? mobilityNeeds = freezed,Object? transportType = freezed,Object? packageSize = freezed,Object? deliveryTimePreference = freezed,}) {
  return _then(_self.copyWith(
serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as ServiceType,pickupLatitude: null == pickupLatitude ? _self.pickupLatitude : pickupLatitude // ignore: cast_nullable_to_non_nullable
as double,pickupLongitude: null == pickupLongitude ? _self.pickupLongitude : pickupLongitude // ignore: cast_nullable_to_non_nullable
as double,dropoffLatitude: null == dropoffLatitude ? _self.dropoffLatitude : dropoffLatitude // ignore: cast_nullable_to_non_nullable
as double,dropoffLongitude: null == dropoffLongitude ? _self.dropoffLongitude : dropoffLongitude // ignore: cast_nullable_to_non_nullable
as double,passengerCount: freezed == passengerCount ? _self.passengerCount : passengerCount // ignore: cast_nullable_to_non_nullable
as int?,vehicleType: freezed == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String?,mobilityNeeds: freezed == mobilityNeeds ? _self.mobilityNeeds : mobilityNeeds // ignore: cast_nullable_to_non_nullable
as List<String>?,transportType: freezed == transportType ? _self.transportType : transportType // ignore: cast_nullable_to_non_nullable
as String?,packageSize: freezed == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String?,deliveryTimePreference: freezed == deliveryTimePreference ? _self.deliveryTimePreference : deliveryTimePreference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CostEstimateRequest].
extension CostEstimateRequestPatterns on CostEstimateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostEstimateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostEstimateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostEstimateRequest value)  $default,){
final _that = this;
switch (_that) {
case _CostEstimateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostEstimateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CostEstimateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ServiceType serviceType,  double pickupLatitude,  double pickupLongitude,  double dropoffLatitude,  double dropoffLongitude,  int? passengerCount,  String? vehicleType,  List<String>? mobilityNeeds,  String? transportType,  String? packageSize,  String? deliveryTimePreference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostEstimateRequest() when $default != null:
return $default(_that.serviceType,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffLatitude,_that.dropoffLongitude,_that.passengerCount,_that.vehicleType,_that.mobilityNeeds,_that.transportType,_that.packageSize,_that.deliveryTimePreference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ServiceType serviceType,  double pickupLatitude,  double pickupLongitude,  double dropoffLatitude,  double dropoffLongitude,  int? passengerCount,  String? vehicleType,  List<String>? mobilityNeeds,  String? transportType,  String? packageSize,  String? deliveryTimePreference)  $default,) {final _that = this;
switch (_that) {
case _CostEstimateRequest():
return $default(_that.serviceType,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffLatitude,_that.dropoffLongitude,_that.passengerCount,_that.vehicleType,_that.mobilityNeeds,_that.transportType,_that.packageSize,_that.deliveryTimePreference);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ServiceType serviceType,  double pickupLatitude,  double pickupLongitude,  double dropoffLatitude,  double dropoffLongitude,  int? passengerCount,  String? vehicleType,  List<String>? mobilityNeeds,  String? transportType,  String? packageSize,  String? deliveryTimePreference)?  $default,) {final _that = this;
switch (_that) {
case _CostEstimateRequest() when $default != null:
return $default(_that.serviceType,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffLatitude,_that.dropoffLongitude,_that.passengerCount,_that.vehicleType,_that.mobilityNeeds,_that.transportType,_that.packageSize,_that.deliveryTimePreference);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CostEstimateRequest implements CostEstimateRequest {
  const _CostEstimateRequest({required this.serviceType, required this.pickupLatitude, required this.pickupLongitude, required this.dropoffLatitude, required this.dropoffLongitude, this.passengerCount, this.vehicleType, final  List<String>? mobilityNeeds, this.transportType, this.packageSize, this.deliveryTimePreference}): _mobilityNeeds = mobilityNeeds;
  factory _CostEstimateRequest.fromJson(Map<String, dynamic> json) => _$CostEstimateRequestFromJson(json);

@override final  ServiceType serviceType;
@override final  double pickupLatitude;
@override final  double pickupLongitude;
@override final  double dropoffLatitude;
@override final  double dropoffLongitude;
// Optional service-specific fields
@override final  int? passengerCount;
@override final  String? vehicleType;
 final  List<String>? _mobilityNeeds;
@override List<String>? get mobilityNeeds {
  final value = _mobilityNeeds;
  if (value == null) return null;
  if (_mobilityNeeds is EqualUnmodifiableListView) return _mobilityNeeds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? transportType;
@override final  String? packageSize;
@override final  String? deliveryTimePreference;

/// Create a copy of CostEstimateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostEstimateRequestCopyWith<_CostEstimateRequest> get copyWith => __$CostEstimateRequestCopyWithImpl<_CostEstimateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostEstimateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostEstimateRequest&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.pickupLatitude, pickupLatitude) || other.pickupLatitude == pickupLatitude)&&(identical(other.pickupLongitude, pickupLongitude) || other.pickupLongitude == pickupLongitude)&&(identical(other.dropoffLatitude, dropoffLatitude) || other.dropoffLatitude == dropoffLatitude)&&(identical(other.dropoffLongitude, dropoffLongitude) || other.dropoffLongitude == dropoffLongitude)&&(identical(other.passengerCount, passengerCount) || other.passengerCount == passengerCount)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&const DeepCollectionEquality().equals(other._mobilityNeeds, _mobilityNeeds)&&(identical(other.transportType, transportType) || other.transportType == transportType)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&(identical(other.deliveryTimePreference, deliveryTimePreference) || other.deliveryTimePreference == deliveryTimePreference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serviceType,pickupLatitude,pickupLongitude,dropoffLatitude,dropoffLongitude,passengerCount,vehicleType,const DeepCollectionEquality().hash(_mobilityNeeds),transportType,packageSize,deliveryTimePreference);

@override
String toString() {
  return 'CostEstimateRequest(serviceType: $serviceType, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, passengerCount: $passengerCount, vehicleType: $vehicleType, mobilityNeeds: $mobilityNeeds, transportType: $transportType, packageSize: $packageSize, deliveryTimePreference: $deliveryTimePreference)';
}


}

/// @nodoc
abstract mixin class _$CostEstimateRequestCopyWith<$Res> implements $CostEstimateRequestCopyWith<$Res> {
  factory _$CostEstimateRequestCopyWith(_CostEstimateRequest value, $Res Function(_CostEstimateRequest) _then) = __$CostEstimateRequestCopyWithImpl;
@override @useResult
$Res call({
 ServiceType serviceType, double pickupLatitude, double pickupLongitude, double dropoffLatitude, double dropoffLongitude, int? passengerCount, String? vehicleType, List<String>? mobilityNeeds, String? transportType, String? packageSize, String? deliveryTimePreference
});




}
/// @nodoc
class __$CostEstimateRequestCopyWithImpl<$Res>
    implements _$CostEstimateRequestCopyWith<$Res> {
  __$CostEstimateRequestCopyWithImpl(this._self, this._then);

  final _CostEstimateRequest _self;
  final $Res Function(_CostEstimateRequest) _then;

/// Create a copy of CostEstimateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceType = null,Object? pickupLatitude = null,Object? pickupLongitude = null,Object? dropoffLatitude = null,Object? dropoffLongitude = null,Object? passengerCount = freezed,Object? vehicleType = freezed,Object? mobilityNeeds = freezed,Object? transportType = freezed,Object? packageSize = freezed,Object? deliveryTimePreference = freezed,}) {
  return _then(_CostEstimateRequest(
serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as ServiceType,pickupLatitude: null == pickupLatitude ? _self.pickupLatitude : pickupLatitude // ignore: cast_nullable_to_non_nullable
as double,pickupLongitude: null == pickupLongitude ? _self.pickupLongitude : pickupLongitude // ignore: cast_nullable_to_non_nullable
as double,dropoffLatitude: null == dropoffLatitude ? _self.dropoffLatitude : dropoffLatitude // ignore: cast_nullable_to_non_nullable
as double,dropoffLongitude: null == dropoffLongitude ? _self.dropoffLongitude : dropoffLongitude // ignore: cast_nullable_to_non_nullable
as double,passengerCount: freezed == passengerCount ? _self.passengerCount : passengerCount // ignore: cast_nullable_to_non_nullable
as int?,vehicleType: freezed == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String?,mobilityNeeds: freezed == mobilityNeeds ? _self._mobilityNeeds : mobilityNeeds // ignore: cast_nullable_to_non_nullable
as List<String>?,transportType: freezed == transportType ? _self.transportType : transportType // ignore: cast_nullable_to_non_nullable
as String?,packageSize: freezed == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String?,deliveryTimePreference: freezed == deliveryTimePreference ? _self.deliveryTimePreference : deliveryTimePreference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

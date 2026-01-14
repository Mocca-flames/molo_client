// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderRequest {

 ServiceType get orderType; String get pickupAddress; String get pickupLatitude; String get pickupLongitude; String get dropoffAddress; String get dropoffLatitude; String get dropoffLongitude; String? get distanceKm; String? get specialInstructions; String? get clientId;// Patient Transport specific
 String? get patientDetails; String? get medicalItems; String? get mobilityNeeds;// ← CHANGED: Was List<String>?, now String?
// Parcel Delivery specific
 String? get packageSize; String? get recipientContact;// Ride Hailing specific
 int? get passengerCount; String? get vehicleType;// General
 String? get deliveryTimePreference;
/// Create a copy of OrderRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderRequestCopyWith<OrderRequest> get copyWith => _$OrderRequestCopyWithImpl<OrderRequest>(this as OrderRequest, _$identity);

  /// Serializes this OrderRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderRequest&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.pickupLatitude, pickupLatitude) || other.pickupLatitude == pickupLatitude)&&(identical(other.pickupLongitude, pickupLongitude) || other.pickupLongitude == pickupLongitude)&&(identical(other.dropoffAddress, dropoffAddress) || other.dropoffAddress == dropoffAddress)&&(identical(other.dropoffLatitude, dropoffLatitude) || other.dropoffLatitude == dropoffLatitude)&&(identical(other.dropoffLongitude, dropoffLongitude) || other.dropoffLongitude == dropoffLongitude)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.patientDetails, patientDetails) || other.patientDetails == patientDetails)&&(identical(other.medicalItems, medicalItems) || other.medicalItems == medicalItems)&&(identical(other.mobilityNeeds, mobilityNeeds) || other.mobilityNeeds == mobilityNeeds)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&(identical(other.recipientContact, recipientContact) || other.recipientContact == recipientContact)&&(identical(other.passengerCount, passengerCount) || other.passengerCount == passengerCount)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.deliveryTimePreference, deliveryTimePreference) || other.deliveryTimePreference == deliveryTimePreference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderType,pickupAddress,pickupLatitude,pickupLongitude,dropoffAddress,dropoffLatitude,dropoffLongitude,distanceKm,specialInstructions,clientId,patientDetails,medicalItems,mobilityNeeds,packageSize,recipientContact,passengerCount,vehicleType,deliveryTimePreference);

@override
String toString() {
  return 'OrderRequest(orderType: $orderType, pickupAddress: $pickupAddress, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, dropoffAddress: $dropoffAddress, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, distanceKm: $distanceKm, specialInstructions: $specialInstructions, clientId: $clientId, patientDetails: $patientDetails, medicalItems: $medicalItems, mobilityNeeds: $mobilityNeeds, packageSize: $packageSize, recipientContact: $recipientContact, passengerCount: $passengerCount, vehicleType: $vehicleType, deliveryTimePreference: $deliveryTimePreference)';
}


}

/// @nodoc
abstract mixin class $OrderRequestCopyWith<$Res>  {
  factory $OrderRequestCopyWith(OrderRequest value, $Res Function(OrderRequest) _then) = _$OrderRequestCopyWithImpl;
@useResult
$Res call({
 ServiceType orderType, String pickupAddress, String pickupLatitude, String pickupLongitude, String dropoffAddress, String dropoffLatitude, String dropoffLongitude, String? distanceKm, String? specialInstructions, String? clientId, String? patientDetails, String? medicalItems, String? mobilityNeeds, String? packageSize, String? recipientContact, int? passengerCount, String? vehicleType, String? deliveryTimePreference
});




}
/// @nodoc
class _$OrderRequestCopyWithImpl<$Res>
    implements $OrderRequestCopyWith<$Res> {
  _$OrderRequestCopyWithImpl(this._self, this._then);

  final OrderRequest _self;
  final $Res Function(OrderRequest) _then;

/// Create a copy of OrderRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderType = null,Object? pickupAddress = null,Object? pickupLatitude = null,Object? pickupLongitude = null,Object? dropoffAddress = null,Object? dropoffLatitude = null,Object? dropoffLongitude = null,Object? distanceKm = freezed,Object? specialInstructions = freezed,Object? clientId = freezed,Object? patientDetails = freezed,Object? medicalItems = freezed,Object? mobilityNeeds = freezed,Object? packageSize = freezed,Object? recipientContact = freezed,Object? passengerCount = freezed,Object? vehicleType = freezed,Object? deliveryTimePreference = freezed,}) {
  return _then(_self.copyWith(
orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as ServiceType,pickupAddress: null == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String,pickupLatitude: null == pickupLatitude ? _self.pickupLatitude : pickupLatitude // ignore: cast_nullable_to_non_nullable
as String,pickupLongitude: null == pickupLongitude ? _self.pickupLongitude : pickupLongitude // ignore: cast_nullable_to_non_nullable
as String,dropoffAddress: null == dropoffAddress ? _self.dropoffAddress : dropoffAddress // ignore: cast_nullable_to_non_nullable
as String,dropoffLatitude: null == dropoffLatitude ? _self.dropoffLatitude : dropoffLatitude // ignore: cast_nullable_to_non_nullable
as String,dropoffLongitude: null == dropoffLongitude ? _self.dropoffLongitude : dropoffLongitude // ignore: cast_nullable_to_non_nullable
as String,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as String?,specialInstructions: freezed == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,patientDetails: freezed == patientDetails ? _self.patientDetails : patientDetails // ignore: cast_nullable_to_non_nullable
as String?,medicalItems: freezed == medicalItems ? _self.medicalItems : medicalItems // ignore: cast_nullable_to_non_nullable
as String?,mobilityNeeds: freezed == mobilityNeeds ? _self.mobilityNeeds : mobilityNeeds // ignore: cast_nullable_to_non_nullable
as String?,packageSize: freezed == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String?,recipientContact: freezed == recipientContact ? _self.recipientContact : recipientContact // ignore: cast_nullable_to_non_nullable
as String?,passengerCount: freezed == passengerCount ? _self.passengerCount : passengerCount // ignore: cast_nullable_to_non_nullable
as int?,vehicleType: freezed == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String?,deliveryTimePreference: freezed == deliveryTimePreference ? _self.deliveryTimePreference : deliveryTimePreference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderRequest].
extension OrderRequestPatterns on OrderRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderRequest value)  $default,){
final _that = this;
switch (_that) {
case _OrderRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OrderRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ServiceType orderType,  String pickupAddress,  String pickupLatitude,  String pickupLongitude,  String dropoffAddress,  String dropoffLatitude,  String dropoffLongitude,  String? distanceKm,  String? specialInstructions,  String? clientId,  String? patientDetails,  String? medicalItems,  String? mobilityNeeds,  String? packageSize,  String? recipientContact,  int? passengerCount,  String? vehicleType,  String? deliveryTimePreference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderRequest() when $default != null:
return $default(_that.orderType,_that.pickupAddress,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffAddress,_that.dropoffLatitude,_that.dropoffLongitude,_that.distanceKm,_that.specialInstructions,_that.clientId,_that.patientDetails,_that.medicalItems,_that.mobilityNeeds,_that.packageSize,_that.recipientContact,_that.passengerCount,_that.vehicleType,_that.deliveryTimePreference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ServiceType orderType,  String pickupAddress,  String pickupLatitude,  String pickupLongitude,  String dropoffAddress,  String dropoffLatitude,  String dropoffLongitude,  String? distanceKm,  String? specialInstructions,  String? clientId,  String? patientDetails,  String? medicalItems,  String? mobilityNeeds,  String? packageSize,  String? recipientContact,  int? passengerCount,  String? vehicleType,  String? deliveryTimePreference)  $default,) {final _that = this;
switch (_that) {
case _OrderRequest():
return $default(_that.orderType,_that.pickupAddress,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffAddress,_that.dropoffLatitude,_that.dropoffLongitude,_that.distanceKm,_that.specialInstructions,_that.clientId,_that.patientDetails,_that.medicalItems,_that.mobilityNeeds,_that.packageSize,_that.recipientContact,_that.passengerCount,_that.vehicleType,_that.deliveryTimePreference);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ServiceType orderType,  String pickupAddress,  String pickupLatitude,  String pickupLongitude,  String dropoffAddress,  String dropoffLatitude,  String dropoffLongitude,  String? distanceKm,  String? specialInstructions,  String? clientId,  String? patientDetails,  String? medicalItems,  String? mobilityNeeds,  String? packageSize,  String? recipientContact,  int? passengerCount,  String? vehicleType,  String? deliveryTimePreference)?  $default,) {final _that = this;
switch (_that) {
case _OrderRequest() when $default != null:
return $default(_that.orderType,_that.pickupAddress,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffAddress,_that.dropoffLatitude,_that.dropoffLongitude,_that.distanceKm,_that.specialInstructions,_that.clientId,_that.patientDetails,_that.medicalItems,_that.mobilityNeeds,_that.packageSize,_that.recipientContact,_that.passengerCount,_that.vehicleType,_that.deliveryTimePreference);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _OrderRequest implements OrderRequest {
  const _OrderRequest({required this.orderType, required this.pickupAddress, required this.pickupLatitude, required this.pickupLongitude, required this.dropoffAddress, required this.dropoffLatitude, required this.dropoffLongitude, this.distanceKm, this.specialInstructions, this.clientId, this.patientDetails, this.medicalItems, this.mobilityNeeds, this.packageSize, this.recipientContact, this.passengerCount, this.vehicleType, this.deliveryTimePreference});
  factory _OrderRequest.fromJson(Map<String, dynamic> json) => _$OrderRequestFromJson(json);

@override final  ServiceType orderType;
@override final  String pickupAddress;
@override final  String pickupLatitude;
@override final  String pickupLongitude;
@override final  String dropoffAddress;
@override final  String dropoffLatitude;
@override final  String dropoffLongitude;
@override final  String? distanceKm;
@override final  String? specialInstructions;
@override final  String? clientId;
// Patient Transport specific
@override final  String? patientDetails;
@override final  String? medicalItems;
@override final  String? mobilityNeeds;
// ← CHANGED: Was List<String>?, now String?
// Parcel Delivery specific
@override final  String? packageSize;
@override final  String? recipientContact;
// Ride Hailing specific
@override final  int? passengerCount;
@override final  String? vehicleType;
// General
@override final  String? deliveryTimePreference;

/// Create a copy of OrderRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderRequestCopyWith<_OrderRequest> get copyWith => __$OrderRequestCopyWithImpl<_OrderRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderRequest&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.pickupLatitude, pickupLatitude) || other.pickupLatitude == pickupLatitude)&&(identical(other.pickupLongitude, pickupLongitude) || other.pickupLongitude == pickupLongitude)&&(identical(other.dropoffAddress, dropoffAddress) || other.dropoffAddress == dropoffAddress)&&(identical(other.dropoffLatitude, dropoffLatitude) || other.dropoffLatitude == dropoffLatitude)&&(identical(other.dropoffLongitude, dropoffLongitude) || other.dropoffLongitude == dropoffLongitude)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.patientDetails, patientDetails) || other.patientDetails == patientDetails)&&(identical(other.medicalItems, medicalItems) || other.medicalItems == medicalItems)&&(identical(other.mobilityNeeds, mobilityNeeds) || other.mobilityNeeds == mobilityNeeds)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&(identical(other.recipientContact, recipientContact) || other.recipientContact == recipientContact)&&(identical(other.passengerCount, passengerCount) || other.passengerCount == passengerCount)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.deliveryTimePreference, deliveryTimePreference) || other.deliveryTimePreference == deliveryTimePreference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderType,pickupAddress,pickupLatitude,pickupLongitude,dropoffAddress,dropoffLatitude,dropoffLongitude,distanceKm,specialInstructions,clientId,patientDetails,medicalItems,mobilityNeeds,packageSize,recipientContact,passengerCount,vehicleType,deliveryTimePreference);

@override
String toString() {
  return 'OrderRequest(orderType: $orderType, pickupAddress: $pickupAddress, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, dropoffAddress: $dropoffAddress, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, distanceKm: $distanceKm, specialInstructions: $specialInstructions, clientId: $clientId, patientDetails: $patientDetails, medicalItems: $medicalItems, mobilityNeeds: $mobilityNeeds, packageSize: $packageSize, recipientContact: $recipientContact, passengerCount: $passengerCount, vehicleType: $vehicleType, deliveryTimePreference: $deliveryTimePreference)';
}


}

/// @nodoc
abstract mixin class _$OrderRequestCopyWith<$Res> implements $OrderRequestCopyWith<$Res> {
  factory _$OrderRequestCopyWith(_OrderRequest value, $Res Function(_OrderRequest) _then) = __$OrderRequestCopyWithImpl;
@override @useResult
$Res call({
 ServiceType orderType, String pickupAddress, String pickupLatitude, String pickupLongitude, String dropoffAddress, String dropoffLatitude, String dropoffLongitude, String? distanceKm, String? specialInstructions, String? clientId, String? patientDetails, String? medicalItems, String? mobilityNeeds, String? packageSize, String? recipientContact, int? passengerCount, String? vehicleType, String? deliveryTimePreference
});




}
/// @nodoc
class __$OrderRequestCopyWithImpl<$Res>
    implements _$OrderRequestCopyWith<$Res> {
  __$OrderRequestCopyWithImpl(this._self, this._then);

  final _OrderRequest _self;
  final $Res Function(_OrderRequest) _then;

/// Create a copy of OrderRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderType = null,Object? pickupAddress = null,Object? pickupLatitude = null,Object? pickupLongitude = null,Object? dropoffAddress = null,Object? dropoffLatitude = null,Object? dropoffLongitude = null,Object? distanceKm = freezed,Object? specialInstructions = freezed,Object? clientId = freezed,Object? patientDetails = freezed,Object? medicalItems = freezed,Object? mobilityNeeds = freezed,Object? packageSize = freezed,Object? recipientContact = freezed,Object? passengerCount = freezed,Object? vehicleType = freezed,Object? deliveryTimePreference = freezed,}) {
  return _then(_OrderRequest(
orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as ServiceType,pickupAddress: null == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String,pickupLatitude: null == pickupLatitude ? _self.pickupLatitude : pickupLatitude // ignore: cast_nullable_to_non_nullable
as String,pickupLongitude: null == pickupLongitude ? _self.pickupLongitude : pickupLongitude // ignore: cast_nullable_to_non_nullable
as String,dropoffAddress: null == dropoffAddress ? _self.dropoffAddress : dropoffAddress // ignore: cast_nullable_to_non_nullable
as String,dropoffLatitude: null == dropoffLatitude ? _self.dropoffLatitude : dropoffLatitude // ignore: cast_nullable_to_non_nullable
as String,dropoffLongitude: null == dropoffLongitude ? _self.dropoffLongitude : dropoffLongitude // ignore: cast_nullable_to_non_nullable
as String,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as String?,specialInstructions: freezed == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,patientDetails: freezed == patientDetails ? _self.patientDetails : patientDetails // ignore: cast_nullable_to_non_nullable
as String?,medicalItems: freezed == medicalItems ? _self.medicalItems : medicalItems // ignore: cast_nullable_to_non_nullable
as String?,mobilityNeeds: freezed == mobilityNeeds ? _self.mobilityNeeds : mobilityNeeds // ignore: cast_nullable_to_non_nullable
as String?,packageSize: freezed == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String?,recipientContact: freezed == recipientContact ? _self.recipientContact : recipientContact // ignore: cast_nullable_to_non_nullable
as String?,passengerCount: freezed == passengerCount ? _self.passengerCount : passengerCount // ignore: cast_nullable_to_non_nullable
as int?,vehicleType: freezed == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String?,deliveryTimePreference: freezed == deliveryTimePreference ? _self.deliveryTimePreference : deliveryTimePreference // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

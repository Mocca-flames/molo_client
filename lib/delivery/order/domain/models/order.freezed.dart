// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Order {

 String get id;@JsonKey(name: 'client_id') String get clientId;@JsonKey(name: 'driver_id') String? get driverId;@JsonKey(name: 'order_type') String get orderType; String get status;@JsonKey(name: 'pickup_address') String get pickupAddress;@JsonKey(name: 'pickup_latitude') String get pickupLatitude;@JsonKey(name: 'pickup_longitude') String get pickupLongitude;@JsonKey(name: 'dropoff_address') String get dropoffAddress;@JsonKey(name: 'dropoff_latitude') String get dropoffLatitude;@JsonKey(name: 'dropoff_longitude') String get dropoffLongitude;@StringToDoubleConverter() double? get price;@JsonKey(name: 'distance_km')@StringToDoubleConverter() double? get distanceKm;@JsonKey(name: 'special_instructions') String? get specialInstructions;@JsonKey(name: 'created_at')@StringToDateTimeConverter() DateTime? get createdAt;@JsonKey(name: 'payment_status') String get paymentStatus;@JsonKey(name: 'total_paid')@StringToDoubleConverter() double? get totalPaid;@JsonKey(name: 'total_refunded')@StringToDoubleConverter() double? get totalRefunded;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.driverId, driverId) || other.driverId == driverId)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.status, status) || other.status == status)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.pickupLatitude, pickupLatitude) || other.pickupLatitude == pickupLatitude)&&(identical(other.pickupLongitude, pickupLongitude) || other.pickupLongitude == pickupLongitude)&&(identical(other.dropoffAddress, dropoffAddress) || other.dropoffAddress == dropoffAddress)&&(identical(other.dropoffLatitude, dropoffLatitude) || other.dropoffLatitude == dropoffLatitude)&&(identical(other.dropoffLongitude, dropoffLongitude) || other.dropoffLongitude == dropoffLongitude)&&(identical(other.price, price) || other.price == price)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.totalPaid, totalPaid) || other.totalPaid == totalPaid)&&(identical(other.totalRefunded, totalRefunded) || other.totalRefunded == totalRefunded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,clientId,driverId,orderType,status,pickupAddress,pickupLatitude,pickupLongitude,dropoffAddress,dropoffLatitude,dropoffLongitude,price,distanceKm,specialInstructions,createdAt,paymentStatus,totalPaid,totalRefunded);

@override
String toString() {
  return 'Order(id: $id, clientId: $clientId, driverId: $driverId, orderType: $orderType, status: $status, pickupAddress: $pickupAddress, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, dropoffAddress: $dropoffAddress, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, price: $price, distanceKm: $distanceKm, specialInstructions: $specialInstructions, createdAt: $createdAt, paymentStatus: $paymentStatus, totalPaid: $totalPaid, totalRefunded: $totalRefunded)';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'client_id') String clientId,@JsonKey(name: 'driver_id') String? driverId,@JsonKey(name: 'order_type') String orderType, String status,@JsonKey(name: 'pickup_address') String pickupAddress,@JsonKey(name: 'pickup_latitude') String pickupLatitude,@JsonKey(name: 'pickup_longitude') String pickupLongitude,@JsonKey(name: 'dropoff_address') String dropoffAddress,@JsonKey(name: 'dropoff_latitude') String dropoffLatitude,@JsonKey(name: 'dropoff_longitude') String dropoffLongitude,@StringToDoubleConverter() double? price,@JsonKey(name: 'distance_km')@StringToDoubleConverter() double? distanceKm,@JsonKey(name: 'special_instructions') String? specialInstructions,@JsonKey(name: 'created_at')@StringToDateTimeConverter() DateTime? createdAt,@JsonKey(name: 'payment_status') String paymentStatus,@JsonKey(name: 'total_paid')@StringToDoubleConverter() double? totalPaid,@JsonKey(name: 'total_refunded')@StringToDoubleConverter() double? totalRefunded
});




}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? clientId = null,Object? driverId = freezed,Object? orderType = null,Object? status = null,Object? pickupAddress = null,Object? pickupLatitude = null,Object? pickupLongitude = null,Object? dropoffAddress = null,Object? dropoffLatitude = null,Object? dropoffLongitude = null,Object? price = freezed,Object? distanceKm = freezed,Object? specialInstructions = freezed,Object? createdAt = freezed,Object? paymentStatus = null,Object? totalPaid = freezed,Object? totalRefunded = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,driverId: freezed == driverId ? _self.driverId : driverId // ignore: cast_nullable_to_non_nullable
as String?,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pickupAddress: null == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String,pickupLatitude: null == pickupLatitude ? _self.pickupLatitude : pickupLatitude // ignore: cast_nullable_to_non_nullable
as String,pickupLongitude: null == pickupLongitude ? _self.pickupLongitude : pickupLongitude // ignore: cast_nullable_to_non_nullable
as String,dropoffAddress: null == dropoffAddress ? _self.dropoffAddress : dropoffAddress // ignore: cast_nullable_to_non_nullable
as String,dropoffLatitude: null == dropoffLatitude ? _self.dropoffLatitude : dropoffLatitude // ignore: cast_nullable_to_non_nullable
as String,dropoffLongitude: null == dropoffLongitude ? _self.dropoffLongitude : dropoffLongitude // ignore: cast_nullable_to_non_nullable
as String,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,specialInstructions: freezed == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,totalPaid: freezed == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as double?,totalRefunded: freezed == totalRefunded ? _self.totalRefunded : totalRefunded // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'client_id')  String clientId, @JsonKey(name: 'driver_id')  String? driverId, @JsonKey(name: 'order_type')  String orderType,  String status, @JsonKey(name: 'pickup_address')  String pickupAddress, @JsonKey(name: 'pickup_latitude')  String pickupLatitude, @JsonKey(name: 'pickup_longitude')  String pickupLongitude, @JsonKey(name: 'dropoff_address')  String dropoffAddress, @JsonKey(name: 'dropoff_latitude')  String dropoffLatitude, @JsonKey(name: 'dropoff_longitude')  String dropoffLongitude, @StringToDoubleConverter()  double? price, @JsonKey(name: 'distance_km')@StringToDoubleConverter()  double? distanceKm, @JsonKey(name: 'special_instructions')  String? specialInstructions, @JsonKey(name: 'created_at')@StringToDateTimeConverter()  DateTime? createdAt, @JsonKey(name: 'payment_status')  String paymentStatus, @JsonKey(name: 'total_paid')@StringToDoubleConverter()  double? totalPaid, @JsonKey(name: 'total_refunded')@StringToDoubleConverter()  double? totalRefunded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.clientId,_that.driverId,_that.orderType,_that.status,_that.pickupAddress,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffAddress,_that.dropoffLatitude,_that.dropoffLongitude,_that.price,_that.distanceKm,_that.specialInstructions,_that.createdAt,_that.paymentStatus,_that.totalPaid,_that.totalRefunded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'client_id')  String clientId, @JsonKey(name: 'driver_id')  String? driverId, @JsonKey(name: 'order_type')  String orderType,  String status, @JsonKey(name: 'pickup_address')  String pickupAddress, @JsonKey(name: 'pickup_latitude')  String pickupLatitude, @JsonKey(name: 'pickup_longitude')  String pickupLongitude, @JsonKey(name: 'dropoff_address')  String dropoffAddress, @JsonKey(name: 'dropoff_latitude')  String dropoffLatitude, @JsonKey(name: 'dropoff_longitude')  String dropoffLongitude, @StringToDoubleConverter()  double? price, @JsonKey(name: 'distance_km')@StringToDoubleConverter()  double? distanceKm, @JsonKey(name: 'special_instructions')  String? specialInstructions, @JsonKey(name: 'created_at')@StringToDateTimeConverter()  DateTime? createdAt, @JsonKey(name: 'payment_status')  String paymentStatus, @JsonKey(name: 'total_paid')@StringToDoubleConverter()  double? totalPaid, @JsonKey(name: 'total_refunded')@StringToDoubleConverter()  double? totalRefunded)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.id,_that.clientId,_that.driverId,_that.orderType,_that.status,_that.pickupAddress,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffAddress,_that.dropoffLatitude,_that.dropoffLongitude,_that.price,_that.distanceKm,_that.specialInstructions,_that.createdAt,_that.paymentStatus,_that.totalPaid,_that.totalRefunded);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'client_id')  String clientId, @JsonKey(name: 'driver_id')  String? driverId, @JsonKey(name: 'order_type')  String orderType,  String status, @JsonKey(name: 'pickup_address')  String pickupAddress, @JsonKey(name: 'pickup_latitude')  String pickupLatitude, @JsonKey(name: 'pickup_longitude')  String pickupLongitude, @JsonKey(name: 'dropoff_address')  String dropoffAddress, @JsonKey(name: 'dropoff_latitude')  String dropoffLatitude, @JsonKey(name: 'dropoff_longitude')  String dropoffLongitude, @StringToDoubleConverter()  double? price, @JsonKey(name: 'distance_km')@StringToDoubleConverter()  double? distanceKm, @JsonKey(name: 'special_instructions')  String? specialInstructions, @JsonKey(name: 'created_at')@StringToDateTimeConverter()  DateTime? createdAt, @JsonKey(name: 'payment_status')  String paymentStatus, @JsonKey(name: 'total_paid')@StringToDoubleConverter()  double? totalPaid, @JsonKey(name: 'total_refunded')@StringToDoubleConverter()  double? totalRefunded)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.clientId,_that.driverId,_that.orderType,_that.status,_that.pickupAddress,_that.pickupLatitude,_that.pickupLongitude,_that.dropoffAddress,_that.dropoffLatitude,_that.dropoffLongitude,_that.price,_that.distanceKm,_that.specialInstructions,_that.createdAt,_that.paymentStatus,_that.totalPaid,_that.totalRefunded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order implements Order {
  const _Order({required this.id, @JsonKey(name: 'client_id') required this.clientId, @JsonKey(name: 'driver_id') this.driverId, @JsonKey(name: 'order_type') required this.orderType, required this.status, @JsonKey(name: 'pickup_address') required this.pickupAddress, @JsonKey(name: 'pickup_latitude') required this.pickupLatitude, @JsonKey(name: 'pickup_longitude') required this.pickupLongitude, @JsonKey(name: 'dropoff_address') required this.dropoffAddress, @JsonKey(name: 'dropoff_latitude') required this.dropoffLatitude, @JsonKey(name: 'dropoff_longitude') required this.dropoffLongitude, @StringToDoubleConverter() this.price, @JsonKey(name: 'distance_km')@StringToDoubleConverter() this.distanceKm, @JsonKey(name: 'special_instructions') this.specialInstructions, @JsonKey(name: 'created_at')@StringToDateTimeConverter() this.createdAt, @JsonKey(name: 'payment_status') required this.paymentStatus, @JsonKey(name: 'total_paid')@StringToDoubleConverter() this.totalPaid, @JsonKey(name: 'total_refunded')@StringToDoubleConverter() this.totalRefunded});
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

@override final  String id;
@override@JsonKey(name: 'client_id') final  String clientId;
@override@JsonKey(name: 'driver_id') final  String? driverId;
@override@JsonKey(name: 'order_type') final  String orderType;
@override final  String status;
@override@JsonKey(name: 'pickup_address') final  String pickupAddress;
@override@JsonKey(name: 'pickup_latitude') final  String pickupLatitude;
@override@JsonKey(name: 'pickup_longitude') final  String pickupLongitude;
@override@JsonKey(name: 'dropoff_address') final  String dropoffAddress;
@override@JsonKey(name: 'dropoff_latitude') final  String dropoffLatitude;
@override@JsonKey(name: 'dropoff_longitude') final  String dropoffLongitude;
@override@StringToDoubleConverter() final  double? price;
@override@JsonKey(name: 'distance_km')@StringToDoubleConverter() final  double? distanceKm;
@override@JsonKey(name: 'special_instructions') final  String? specialInstructions;
@override@JsonKey(name: 'created_at')@StringToDateTimeConverter() final  DateTime? createdAt;
@override@JsonKey(name: 'payment_status') final  String paymentStatus;
@override@JsonKey(name: 'total_paid')@StringToDoubleConverter() final  double? totalPaid;
@override@JsonKey(name: 'total_refunded')@StringToDoubleConverter() final  double? totalRefunded;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.driverId, driverId) || other.driverId == driverId)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.status, status) || other.status == status)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.pickupLatitude, pickupLatitude) || other.pickupLatitude == pickupLatitude)&&(identical(other.pickupLongitude, pickupLongitude) || other.pickupLongitude == pickupLongitude)&&(identical(other.dropoffAddress, dropoffAddress) || other.dropoffAddress == dropoffAddress)&&(identical(other.dropoffLatitude, dropoffLatitude) || other.dropoffLatitude == dropoffLatitude)&&(identical(other.dropoffLongitude, dropoffLongitude) || other.dropoffLongitude == dropoffLongitude)&&(identical(other.price, price) || other.price == price)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.totalPaid, totalPaid) || other.totalPaid == totalPaid)&&(identical(other.totalRefunded, totalRefunded) || other.totalRefunded == totalRefunded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,clientId,driverId,orderType,status,pickupAddress,pickupLatitude,pickupLongitude,dropoffAddress,dropoffLatitude,dropoffLongitude,price,distanceKm,specialInstructions,createdAt,paymentStatus,totalPaid,totalRefunded);

@override
String toString() {
  return 'Order(id: $id, clientId: $clientId, driverId: $driverId, orderType: $orderType, status: $status, pickupAddress: $pickupAddress, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, dropoffAddress: $dropoffAddress, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, price: $price, distanceKm: $distanceKm, specialInstructions: $specialInstructions, createdAt: $createdAt, paymentStatus: $paymentStatus, totalPaid: $totalPaid, totalRefunded: $totalRefunded)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'client_id') String clientId,@JsonKey(name: 'driver_id') String? driverId,@JsonKey(name: 'order_type') String orderType, String status,@JsonKey(name: 'pickup_address') String pickupAddress,@JsonKey(name: 'pickup_latitude') String pickupLatitude,@JsonKey(name: 'pickup_longitude') String pickupLongitude,@JsonKey(name: 'dropoff_address') String dropoffAddress,@JsonKey(name: 'dropoff_latitude') String dropoffLatitude,@JsonKey(name: 'dropoff_longitude') String dropoffLongitude,@StringToDoubleConverter() double? price,@JsonKey(name: 'distance_km')@StringToDoubleConverter() double? distanceKm,@JsonKey(name: 'special_instructions') String? specialInstructions,@JsonKey(name: 'created_at')@StringToDateTimeConverter() DateTime? createdAt,@JsonKey(name: 'payment_status') String paymentStatus,@JsonKey(name: 'total_paid')@StringToDoubleConverter() double? totalPaid,@JsonKey(name: 'total_refunded')@StringToDoubleConverter() double? totalRefunded
});




}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? clientId = null,Object? driverId = freezed,Object? orderType = null,Object? status = null,Object? pickupAddress = null,Object? pickupLatitude = null,Object? pickupLongitude = null,Object? dropoffAddress = null,Object? dropoffLatitude = null,Object? dropoffLongitude = null,Object? price = freezed,Object? distanceKm = freezed,Object? specialInstructions = freezed,Object? createdAt = freezed,Object? paymentStatus = null,Object? totalPaid = freezed,Object? totalRefunded = freezed,}) {
  return _then(_Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,driverId: freezed == driverId ? _self.driverId : driverId // ignore: cast_nullable_to_non_nullable
as String?,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pickupAddress: null == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String,pickupLatitude: null == pickupLatitude ? _self.pickupLatitude : pickupLatitude // ignore: cast_nullable_to_non_nullable
as String,pickupLongitude: null == pickupLongitude ? _self.pickupLongitude : pickupLongitude // ignore: cast_nullable_to_non_nullable
as String,dropoffAddress: null == dropoffAddress ? _self.dropoffAddress : dropoffAddress // ignore: cast_nullable_to_non_nullable
as String,dropoffLatitude: null == dropoffLatitude ? _self.dropoffLatitude : dropoffLatitude // ignore: cast_nullable_to_non_nullable
as String,dropoffLongitude: null == dropoffLongitude ? _self.dropoffLongitude : dropoffLongitude // ignore: cast_nullable_to_non_nullable
as String,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,specialInstructions: freezed == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,totalPaid: freezed == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as double?,totalRefunded: freezed == totalRefunded ? _self.totalRefunded : totalRefunded // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on

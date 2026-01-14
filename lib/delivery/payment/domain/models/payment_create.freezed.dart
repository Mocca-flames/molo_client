// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_create.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentCreate {

 String get id; String get orderId; String get clientId; String get paymentType; double get amount; String get currency; String get paymentMethod; String get gateway; String get status; String? get transactionId; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of PaymentCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCreateCopyWith<PaymentCreate> get copyWith => _$PaymentCreateCopyWithImpl<PaymentCreate>(this as PaymentCreate, _$identity);

  /// Serializes this PaymentCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentCreate&&(identical(other.id, id) || other.id == id)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.paymentType, paymentType) || other.paymentType == paymentType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.gateway, gateway) || other.gateway == gateway)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderId,clientId,paymentType,amount,currency,paymentMethod,gateway,status,transactionId,createdAt,updatedAt);

@override
String toString() {
  return 'PaymentCreate(id: $id, orderId: $orderId, clientId: $clientId, paymentType: $paymentType, amount: $amount, currency: $currency, paymentMethod: $paymentMethod, gateway: $gateway, status: $status, transactionId: $transactionId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $PaymentCreateCopyWith<$Res>  {
  factory $PaymentCreateCopyWith(PaymentCreate value, $Res Function(PaymentCreate) _then) = _$PaymentCreateCopyWithImpl;
@useResult
$Res call({
 String id, String orderId, String clientId, String paymentType, double amount, String currency, String paymentMethod, String gateway, String status, String? transactionId, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$PaymentCreateCopyWithImpl<$Res>
    implements $PaymentCreateCopyWith<$Res> {
  _$PaymentCreateCopyWithImpl(this._self, this._then);

  final PaymentCreate _self;
  final $Res Function(PaymentCreate) _then;

/// Create a copy of PaymentCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orderId = null,Object? clientId = null,Object? paymentType = null,Object? amount = null,Object? currency = null,Object? paymentMethod = null,Object? gateway = null,Object? status = null,Object? transactionId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,paymentType: null == paymentType ? _self.paymentType : paymentType // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,gateway: null == gateway ? _self.gateway : gateway // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentCreate].
extension PaymentCreatePatterns on PaymentCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentCreate value)  $default,){
final _that = this;
switch (_that) {
case _PaymentCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentCreate value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String orderId,  String clientId,  String paymentType,  double amount,  String currency,  String paymentMethod,  String gateway,  String status,  String? transactionId,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentCreate() when $default != null:
return $default(_that.id,_that.orderId,_that.clientId,_that.paymentType,_that.amount,_that.currency,_that.paymentMethod,_that.gateway,_that.status,_that.transactionId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String orderId,  String clientId,  String paymentType,  double amount,  String currency,  String paymentMethod,  String gateway,  String status,  String? transactionId,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PaymentCreate():
return $default(_that.id,_that.orderId,_that.clientId,_that.paymentType,_that.amount,_that.currency,_that.paymentMethod,_that.gateway,_that.status,_that.transactionId,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String orderId,  String clientId,  String paymentType,  double amount,  String currency,  String paymentMethod,  String gateway,  String status,  String? transactionId,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PaymentCreate() when $default != null:
return $default(_that.id,_that.orderId,_that.clientId,_that.paymentType,_that.amount,_that.currency,_that.paymentMethod,_that.gateway,_that.status,_that.transactionId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PaymentCreate implements PaymentCreate {
  const _PaymentCreate({required this.id, required this.orderId, required this.clientId, required this.paymentType, required this.amount, required this.currency, required this.paymentMethod, required this.gateway, required this.status, this.transactionId, this.createdAt, this.updatedAt});
  factory _PaymentCreate.fromJson(Map<String, dynamic> json) => _$PaymentCreateFromJson(json);

@override final  String id;
@override final  String orderId;
@override final  String clientId;
@override final  String paymentType;
@override final  double amount;
@override final  String currency;
@override final  String paymentMethod;
@override final  String gateway;
@override final  String status;
@override final  String? transactionId;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of PaymentCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCreateCopyWith<_PaymentCreate> get copyWith => __$PaymentCreateCopyWithImpl<_PaymentCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentCreateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentCreate&&(identical(other.id, id) || other.id == id)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.paymentType, paymentType) || other.paymentType == paymentType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.gateway, gateway) || other.gateway == gateway)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderId,clientId,paymentType,amount,currency,paymentMethod,gateway,status,transactionId,createdAt,updatedAt);

@override
String toString() {
  return 'PaymentCreate(id: $id, orderId: $orderId, clientId: $clientId, paymentType: $paymentType, amount: $amount, currency: $currency, paymentMethod: $paymentMethod, gateway: $gateway, status: $status, transactionId: $transactionId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PaymentCreateCopyWith<$Res> implements $PaymentCreateCopyWith<$Res> {
  factory _$PaymentCreateCopyWith(_PaymentCreate value, $Res Function(_PaymentCreate) _then) = __$PaymentCreateCopyWithImpl;
@override @useResult
$Res call({
 String id, String orderId, String clientId, String paymentType, double amount, String currency, String paymentMethod, String gateway, String status, String? transactionId, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$PaymentCreateCopyWithImpl<$Res>
    implements _$PaymentCreateCopyWith<$Res> {
  __$PaymentCreateCopyWithImpl(this._self, this._then);

  final _PaymentCreate _self;
  final $Res Function(_PaymentCreate) _then;

/// Create a copy of PaymentCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orderId = null,Object? clientId = null,Object? paymentType = null,Object? amount = null,Object? currency = null,Object? paymentMethod = null,Object? gateway = null,Object? status = null,Object? transactionId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_PaymentCreate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,paymentType: null == paymentType ? _self.paymentType : paymentType // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,gateway: null == gateway ? _self.gateway : gateway // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on

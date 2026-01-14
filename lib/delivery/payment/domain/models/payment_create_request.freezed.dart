// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentCreateRequest {

 String get orderId; String get clientId; String get requestId; String get paymentType; double get amount; String get currency; String get paymentMethod;
/// Create a copy of PaymentCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCreateRequestCopyWith<PaymentCreateRequest> get copyWith => _$PaymentCreateRequestCopyWithImpl<PaymentCreateRequest>(this as PaymentCreateRequest, _$identity);

  /// Serializes this PaymentCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentCreateRequest&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.paymentType, paymentType) || other.paymentType == paymentType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,clientId,requestId,paymentType,amount,currency,paymentMethod);

@override
String toString() {
  return 'PaymentCreateRequest(orderId: $orderId, clientId: $clientId, requestId: $requestId, paymentType: $paymentType, amount: $amount, currency: $currency, paymentMethod: $paymentMethod)';
}


}

/// @nodoc
abstract mixin class $PaymentCreateRequestCopyWith<$Res>  {
  factory $PaymentCreateRequestCopyWith(PaymentCreateRequest value, $Res Function(PaymentCreateRequest) _then) = _$PaymentCreateRequestCopyWithImpl;
@useResult
$Res call({
 String orderId, String clientId, String requestId, String paymentType, double amount, String currency, String paymentMethod
});




}
/// @nodoc
class _$PaymentCreateRequestCopyWithImpl<$Res>
    implements $PaymentCreateRequestCopyWith<$Res> {
  _$PaymentCreateRequestCopyWithImpl(this._self, this._then);

  final PaymentCreateRequest _self;
  final $Res Function(PaymentCreateRequest) _then;

/// Create a copy of PaymentCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? clientId = null,Object? requestId = null,Object? paymentType = null,Object? amount = null,Object? currency = null,Object? paymentMethod = null,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,paymentType: null == paymentType ? _self.paymentType : paymentType // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentCreateRequest].
extension PaymentCreateRequestPatterns on PaymentCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _PaymentCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  String clientId,  String requestId,  String paymentType,  double amount,  String currency,  String paymentMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentCreateRequest() when $default != null:
return $default(_that.orderId,_that.clientId,_that.requestId,_that.paymentType,_that.amount,_that.currency,_that.paymentMethod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  String clientId,  String requestId,  String paymentType,  double amount,  String currency,  String paymentMethod)  $default,) {final _that = this;
switch (_that) {
case _PaymentCreateRequest():
return $default(_that.orderId,_that.clientId,_that.requestId,_that.paymentType,_that.amount,_that.currency,_that.paymentMethod);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  String clientId,  String requestId,  String paymentType,  double amount,  String currency,  String paymentMethod)?  $default,) {final _that = this;
switch (_that) {
case _PaymentCreateRequest() when $default != null:
return $default(_that.orderId,_that.clientId,_that.requestId,_that.paymentType,_that.amount,_that.currency,_that.paymentMethod);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PaymentCreateRequest implements PaymentCreateRequest {
  const _PaymentCreateRequest({required this.orderId, required this.clientId, required this.requestId, required this.paymentType, required this.amount, required this.currency, required this.paymentMethod});
  factory _PaymentCreateRequest.fromJson(Map<String, dynamic> json) => _$PaymentCreateRequestFromJson(json);

@override final  String orderId;
@override final  String clientId;
@override final  String requestId;
@override final  String paymentType;
@override final  double amount;
@override final  String currency;
@override final  String paymentMethod;

/// Create a copy of PaymentCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCreateRequestCopyWith<_PaymentCreateRequest> get copyWith => __$PaymentCreateRequestCopyWithImpl<_PaymentCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentCreateRequest&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.paymentType, paymentType) || other.paymentType == paymentType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,clientId,requestId,paymentType,amount,currency,paymentMethod);

@override
String toString() {
  return 'PaymentCreateRequest(orderId: $orderId, clientId: $clientId, requestId: $requestId, paymentType: $paymentType, amount: $amount, currency: $currency, paymentMethod: $paymentMethod)';
}


}

/// @nodoc
abstract mixin class _$PaymentCreateRequestCopyWith<$Res> implements $PaymentCreateRequestCopyWith<$Res> {
  factory _$PaymentCreateRequestCopyWith(_PaymentCreateRequest value, $Res Function(_PaymentCreateRequest) _then) = __$PaymentCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String orderId, String clientId, String requestId, String paymentType, double amount, String currency, String paymentMethod
});




}
/// @nodoc
class __$PaymentCreateRequestCopyWithImpl<$Res>
    implements _$PaymentCreateRequestCopyWith<$Res> {
  __$PaymentCreateRequestCopyWithImpl(this._self, this._then);

  final _PaymentCreateRequest _self;
  final $Res Function(_PaymentCreateRequest) _then;

/// Create a copy of PaymentCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? clientId = null,Object? requestId = null,Object? paymentType = null,Object? amount = null,Object? currency = null,Object? paymentMethod = null,}) {
  return _then(_PaymentCreateRequest(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,paymentType: null == paymentType ? _self.paymentType : paymentType // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cost_estimate_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CostEstimate {

 double? get baseFare;// Maps to 'base_fare'
 double? get distanceFare;// Maps to 'distance_fare'
 double? get serviceFee;// Maps to 'service_fee'
 double? get total; int? get estimatedDurationMinutes;// Maps to 'estimated_duration_minutes'
 String? get currency; double? get surgeMultiplier;// Maps to 'surge_multiplier'
 double? get medicalSurcharge;// Maps to 'medical_surcharge'
 double? get packageSurcharge;// Maps to 'package_surcharge'
 double? get deliveryFee;
/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostEstimateCopyWith<CostEstimate> get copyWith => _$CostEstimateCopyWithImpl<CostEstimate>(this as CostEstimate, _$identity);

  /// Serializes this CostEstimate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostEstimate&&(identical(other.baseFare, baseFare) || other.baseFare == baseFare)&&(identical(other.distanceFare, distanceFare) || other.distanceFare == distanceFare)&&(identical(other.serviceFee, serviceFee) || other.serviceFee == serviceFee)&&(identical(other.total, total) || other.total == total)&&(identical(other.estimatedDurationMinutes, estimatedDurationMinutes) || other.estimatedDurationMinutes == estimatedDurationMinutes)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.surgeMultiplier, surgeMultiplier) || other.surgeMultiplier == surgeMultiplier)&&(identical(other.medicalSurcharge, medicalSurcharge) || other.medicalSurcharge == medicalSurcharge)&&(identical(other.packageSurcharge, packageSurcharge) || other.packageSurcharge == packageSurcharge)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseFare,distanceFare,serviceFee,total,estimatedDurationMinutes,currency,surgeMultiplier,medicalSurcharge,packageSurcharge,deliveryFee);

@override
String toString() {
  return 'CostEstimate(baseFare: $baseFare, distanceFare: $distanceFare, serviceFee: $serviceFee, total: $total, estimatedDurationMinutes: $estimatedDurationMinutes, currency: $currency, surgeMultiplier: $surgeMultiplier, medicalSurcharge: $medicalSurcharge, packageSurcharge: $packageSurcharge, deliveryFee: $deliveryFee)';
}


}

/// @nodoc
abstract mixin class $CostEstimateCopyWith<$Res>  {
  factory $CostEstimateCopyWith(CostEstimate value, $Res Function(CostEstimate) _then) = _$CostEstimateCopyWithImpl;
@useResult
$Res call({
 double? baseFare, double? distanceFare, double? serviceFee, double? total, int? estimatedDurationMinutes, String? currency, double? surgeMultiplier, double? medicalSurcharge, double? packageSurcharge, double? deliveryFee
});




}
/// @nodoc
class _$CostEstimateCopyWithImpl<$Res>
    implements $CostEstimateCopyWith<$Res> {
  _$CostEstimateCopyWithImpl(this._self, this._then);

  final CostEstimate _self;
  final $Res Function(CostEstimate) _then;

/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseFare = freezed,Object? distanceFare = freezed,Object? serviceFee = freezed,Object? total = freezed,Object? estimatedDurationMinutes = freezed,Object? currency = freezed,Object? surgeMultiplier = freezed,Object? medicalSurcharge = freezed,Object? packageSurcharge = freezed,Object? deliveryFee = freezed,}) {
  return _then(_self.copyWith(
baseFare: freezed == baseFare ? _self.baseFare : baseFare // ignore: cast_nullable_to_non_nullable
as double?,distanceFare: freezed == distanceFare ? _self.distanceFare : distanceFare // ignore: cast_nullable_to_non_nullable
as double?,serviceFee: freezed == serviceFee ? _self.serviceFee : serviceFee // ignore: cast_nullable_to_non_nullable
as double?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double?,estimatedDurationMinutes: freezed == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,surgeMultiplier: freezed == surgeMultiplier ? _self.surgeMultiplier : surgeMultiplier // ignore: cast_nullable_to_non_nullable
as double?,medicalSurcharge: freezed == medicalSurcharge ? _self.medicalSurcharge : medicalSurcharge // ignore: cast_nullable_to_non_nullable
as double?,packageSurcharge: freezed == packageSurcharge ? _self.packageSurcharge : packageSurcharge // ignore: cast_nullable_to_non_nullable
as double?,deliveryFee: freezed == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [CostEstimate].
extension CostEstimatePatterns on CostEstimate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostEstimate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostEstimate value)  $default,){
final _that = this;
switch (_that) {
case _CostEstimate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostEstimate value)?  $default,){
final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? baseFare,  double? distanceFare,  double? serviceFee,  double? total,  int? estimatedDurationMinutes,  String? currency,  double? surgeMultiplier,  double? medicalSurcharge,  double? packageSurcharge,  double? deliveryFee)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
return $default(_that.baseFare,_that.distanceFare,_that.serviceFee,_that.total,_that.estimatedDurationMinutes,_that.currency,_that.surgeMultiplier,_that.medicalSurcharge,_that.packageSurcharge,_that.deliveryFee);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? baseFare,  double? distanceFare,  double? serviceFee,  double? total,  int? estimatedDurationMinutes,  String? currency,  double? surgeMultiplier,  double? medicalSurcharge,  double? packageSurcharge,  double? deliveryFee)  $default,) {final _that = this;
switch (_that) {
case _CostEstimate():
return $default(_that.baseFare,_that.distanceFare,_that.serviceFee,_that.total,_that.estimatedDurationMinutes,_that.currency,_that.surgeMultiplier,_that.medicalSurcharge,_that.packageSurcharge,_that.deliveryFee);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? baseFare,  double? distanceFare,  double? serviceFee,  double? total,  int? estimatedDurationMinutes,  String? currency,  double? surgeMultiplier,  double? medicalSurcharge,  double? packageSurcharge,  double? deliveryFee)?  $default,) {final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
return $default(_that.baseFare,_that.distanceFare,_that.serviceFee,_that.total,_that.estimatedDurationMinutes,_that.currency,_that.surgeMultiplier,_that.medicalSurcharge,_that.packageSurcharge,_that.deliveryFee);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CostEstimate implements CostEstimate {
  const _CostEstimate({this.baseFare, this.distanceFare, this.serviceFee, this.total, this.estimatedDurationMinutes, this.currency, this.surgeMultiplier, this.medicalSurcharge, this.packageSurcharge, this.deliveryFee});
  factory _CostEstimate.fromJson(Map<String, dynamic> json) => _$CostEstimateFromJson(json);

@override final  double? baseFare;
// Maps to 'base_fare'
@override final  double? distanceFare;
// Maps to 'distance_fare'
@override final  double? serviceFee;
// Maps to 'service_fee'
@override final  double? total;
@override final  int? estimatedDurationMinutes;
// Maps to 'estimated_duration_minutes'
@override final  String? currency;
@override final  double? surgeMultiplier;
// Maps to 'surge_multiplier'
@override final  double? medicalSurcharge;
// Maps to 'medical_surcharge'
@override final  double? packageSurcharge;
// Maps to 'package_surcharge'
@override final  double? deliveryFee;

/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostEstimateCopyWith<_CostEstimate> get copyWith => __$CostEstimateCopyWithImpl<_CostEstimate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostEstimateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostEstimate&&(identical(other.baseFare, baseFare) || other.baseFare == baseFare)&&(identical(other.distanceFare, distanceFare) || other.distanceFare == distanceFare)&&(identical(other.serviceFee, serviceFee) || other.serviceFee == serviceFee)&&(identical(other.total, total) || other.total == total)&&(identical(other.estimatedDurationMinutes, estimatedDurationMinutes) || other.estimatedDurationMinutes == estimatedDurationMinutes)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.surgeMultiplier, surgeMultiplier) || other.surgeMultiplier == surgeMultiplier)&&(identical(other.medicalSurcharge, medicalSurcharge) || other.medicalSurcharge == medicalSurcharge)&&(identical(other.packageSurcharge, packageSurcharge) || other.packageSurcharge == packageSurcharge)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseFare,distanceFare,serviceFee,total,estimatedDurationMinutes,currency,surgeMultiplier,medicalSurcharge,packageSurcharge,deliveryFee);

@override
String toString() {
  return 'CostEstimate(baseFare: $baseFare, distanceFare: $distanceFare, serviceFee: $serviceFee, total: $total, estimatedDurationMinutes: $estimatedDurationMinutes, currency: $currency, surgeMultiplier: $surgeMultiplier, medicalSurcharge: $medicalSurcharge, packageSurcharge: $packageSurcharge, deliveryFee: $deliveryFee)';
}


}

/// @nodoc
abstract mixin class _$CostEstimateCopyWith<$Res> implements $CostEstimateCopyWith<$Res> {
  factory _$CostEstimateCopyWith(_CostEstimate value, $Res Function(_CostEstimate) _then) = __$CostEstimateCopyWithImpl;
@override @useResult
$Res call({
 double? baseFare, double? distanceFare, double? serviceFee, double? total, int? estimatedDurationMinutes, String? currency, double? surgeMultiplier, double? medicalSurcharge, double? packageSurcharge, double? deliveryFee
});




}
/// @nodoc
class __$CostEstimateCopyWithImpl<$Res>
    implements _$CostEstimateCopyWith<$Res> {
  __$CostEstimateCopyWithImpl(this._self, this._then);

  final _CostEstimate _self;
  final $Res Function(_CostEstimate) _then;

/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseFare = freezed,Object? distanceFare = freezed,Object? serviceFee = freezed,Object? total = freezed,Object? estimatedDurationMinutes = freezed,Object? currency = freezed,Object? surgeMultiplier = freezed,Object? medicalSurcharge = freezed,Object? packageSurcharge = freezed,Object? deliveryFee = freezed,}) {
  return _then(_CostEstimate(
baseFare: freezed == baseFare ? _self.baseFare : baseFare // ignore: cast_nullable_to_non_nullable
as double?,distanceFare: freezed == distanceFare ? _self.distanceFare : distanceFare // ignore: cast_nullable_to_non_nullable
as double?,serviceFee: freezed == serviceFee ? _self.serviceFee : serviceFee // ignore: cast_nullable_to_non_nullable
as double?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double?,estimatedDurationMinutes: freezed == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,surgeMultiplier: freezed == surgeMultiplier ? _self.surgeMultiplier : surgeMultiplier // ignore: cast_nullable_to_non_nullable
as double?,medicalSurcharge: freezed == medicalSurcharge ? _self.medicalSurcharge : medicalSurcharge // ignore: cast_nullable_to_non_nullable
as double?,packageSurcharge: freezed == packageSurcharge ? _self.packageSurcharge : packageSurcharge // ignore: cast_nullable_to_non_nullable
as double?,deliveryFee: freezed == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$CostEstimateResponse {

 CostEstimate get estimate; String? get validUntil;// Maps to 'valid_until'
 String? get specialInstructions;
/// Create a copy of CostEstimateResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostEstimateResponseCopyWith<CostEstimateResponse> get copyWith => _$CostEstimateResponseCopyWithImpl<CostEstimateResponse>(this as CostEstimateResponse, _$identity);

  /// Serializes this CostEstimateResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostEstimateResponse&&(identical(other.estimate, estimate) || other.estimate == estimate)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,estimate,validUntil,specialInstructions);

@override
String toString() {
  return 'CostEstimateResponse(estimate: $estimate, validUntil: $validUntil, specialInstructions: $specialInstructions)';
}


}

/// @nodoc
abstract mixin class $CostEstimateResponseCopyWith<$Res>  {
  factory $CostEstimateResponseCopyWith(CostEstimateResponse value, $Res Function(CostEstimateResponse) _then) = _$CostEstimateResponseCopyWithImpl;
@useResult
$Res call({
 CostEstimate estimate, String? validUntil, String? specialInstructions
});


$CostEstimateCopyWith<$Res> get estimate;

}
/// @nodoc
class _$CostEstimateResponseCopyWithImpl<$Res>
    implements $CostEstimateResponseCopyWith<$Res> {
  _$CostEstimateResponseCopyWithImpl(this._self, this._then);

  final CostEstimateResponse _self;
  final $Res Function(CostEstimateResponse) _then;

/// Create a copy of CostEstimateResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? estimate = null,Object? validUntil = freezed,Object? specialInstructions = freezed,}) {
  return _then(_self.copyWith(
estimate: null == estimate ? _self.estimate : estimate // ignore: cast_nullable_to_non_nullable
as CostEstimate,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as String?,specialInstructions: freezed == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CostEstimateResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CostEstimateCopyWith<$Res> get estimate {
  
  return $CostEstimateCopyWith<$Res>(_self.estimate, (value) {
    return _then(_self.copyWith(estimate: value));
  });
}
}


/// Adds pattern-matching-related methods to [CostEstimateResponse].
extension CostEstimateResponsePatterns on CostEstimateResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostEstimateResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostEstimateResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostEstimateResponse value)  $default,){
final _that = this;
switch (_that) {
case _CostEstimateResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostEstimateResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CostEstimateResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CostEstimate estimate,  String? validUntil,  String? specialInstructions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostEstimateResponse() when $default != null:
return $default(_that.estimate,_that.validUntil,_that.specialInstructions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CostEstimate estimate,  String? validUntil,  String? specialInstructions)  $default,) {final _that = this;
switch (_that) {
case _CostEstimateResponse():
return $default(_that.estimate,_that.validUntil,_that.specialInstructions);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CostEstimate estimate,  String? validUntil,  String? specialInstructions)?  $default,) {final _that = this;
switch (_that) {
case _CostEstimateResponse() when $default != null:
return $default(_that.estimate,_that.validUntil,_that.specialInstructions);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CostEstimateResponse implements CostEstimateResponse {
  const _CostEstimateResponse({required this.estimate, this.validUntil, this.specialInstructions});
  factory _CostEstimateResponse.fromJson(Map<String, dynamic> json) => _$CostEstimateResponseFromJson(json);

@override final  CostEstimate estimate;
@override final  String? validUntil;
// Maps to 'valid_until'
@override final  String? specialInstructions;

/// Create a copy of CostEstimateResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostEstimateResponseCopyWith<_CostEstimateResponse> get copyWith => __$CostEstimateResponseCopyWithImpl<_CostEstimateResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostEstimateResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostEstimateResponse&&(identical(other.estimate, estimate) || other.estimate == estimate)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,estimate,validUntil,specialInstructions);

@override
String toString() {
  return 'CostEstimateResponse(estimate: $estimate, validUntil: $validUntil, specialInstructions: $specialInstructions)';
}


}

/// @nodoc
abstract mixin class _$CostEstimateResponseCopyWith<$Res> implements $CostEstimateResponseCopyWith<$Res> {
  factory _$CostEstimateResponseCopyWith(_CostEstimateResponse value, $Res Function(_CostEstimateResponse) _then) = __$CostEstimateResponseCopyWithImpl;
@override @useResult
$Res call({
 CostEstimate estimate, String? validUntil, String? specialInstructions
});


@override $CostEstimateCopyWith<$Res> get estimate;

}
/// @nodoc
class __$CostEstimateResponseCopyWithImpl<$Res>
    implements _$CostEstimateResponseCopyWith<$Res> {
  __$CostEstimateResponseCopyWithImpl(this._self, this._then);

  final _CostEstimateResponse _self;
  final $Res Function(_CostEstimateResponse) _then;

/// Create a copy of CostEstimateResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? estimate = null,Object? validUntil = freezed,Object? specialInstructions = freezed,}) {
  return _then(_CostEstimateResponse(
estimate: null == estimate ? _self.estimate : estimate // ignore: cast_nullable_to_non_nullable
as CostEstimate,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as String?,specialInstructions: freezed == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CostEstimateResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CostEstimateCopyWith<$Res> get estimate {
  
  return $CostEstimateCopyWith<$Res>(_self.estimate, (value) {
    return _then(_self.copyWith(estimate: value));
  });
}
}

// dart format on

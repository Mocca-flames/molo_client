// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RideState {

 MapLocation? get pickupLocation; MapLocation? get dropoffLocation; MapLocation? get currentLocation;// BUSINESS FLOW
 RideStatus get status; bool get isLoading; String get errorMessage;// UI FLOW
 RideUIFlow get flow; bool get isDraggingMap;// UI-only fields
 int get passengerCount; String get vehicleType; String get specialInstructions;// Backend
 String? get clientId;
/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideStateCopyWith<RideState> get copyWith => _$RideStateCopyWithImpl<RideState>(this as RideState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideState&&(identical(other.pickupLocation, pickupLocation) || other.pickupLocation == pickupLocation)&&(identical(other.dropoffLocation, dropoffLocation) || other.dropoffLocation == dropoffLocation)&&(identical(other.currentLocation, currentLocation) || other.currentLocation == currentLocation)&&(identical(other.status, status) || other.status == status)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.flow, flow) || other.flow == flow)&&(identical(other.isDraggingMap, isDraggingMap) || other.isDraggingMap == isDraggingMap)&&(identical(other.passengerCount, passengerCount) || other.passengerCount == passengerCount)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions)&&(identical(other.clientId, clientId) || other.clientId == clientId));
}


@override
int get hashCode => Object.hash(runtimeType,pickupLocation,dropoffLocation,currentLocation,status,isLoading,errorMessage,flow,isDraggingMap,passengerCount,vehicleType,specialInstructions,clientId);

@override
String toString() {
  return 'RideState(pickupLocation: $pickupLocation, dropoffLocation: $dropoffLocation, currentLocation: $currentLocation, status: $status, isLoading: $isLoading, errorMessage: $errorMessage, flow: $flow, isDraggingMap: $isDraggingMap, passengerCount: $passengerCount, vehicleType: $vehicleType, specialInstructions: $specialInstructions, clientId: $clientId)';
}


}

/// @nodoc
abstract mixin class $RideStateCopyWith<$Res>  {
  factory $RideStateCopyWith(RideState value, $Res Function(RideState) _then) = _$RideStateCopyWithImpl;
@useResult
$Res call({
 MapLocation? pickupLocation, MapLocation? dropoffLocation, MapLocation? currentLocation, RideStatus status, bool isLoading, String errorMessage, RideUIFlow flow, bool isDraggingMap, int passengerCount, String vehicleType, String specialInstructions, String? clientId
});


$MapLocationCopyWith<$Res>? get pickupLocation;$MapLocationCopyWith<$Res>? get dropoffLocation;$MapLocationCopyWith<$Res>? get currentLocation;

}
/// @nodoc
class _$RideStateCopyWithImpl<$Res>
    implements $RideStateCopyWith<$Res> {
  _$RideStateCopyWithImpl(this._self, this._then);

  final RideState _self;
  final $Res Function(RideState) _then;

/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupLocation = freezed,Object? dropoffLocation = freezed,Object? currentLocation = freezed,Object? status = null,Object? isLoading = null,Object? errorMessage = null,Object? flow = null,Object? isDraggingMap = null,Object? passengerCount = null,Object? vehicleType = null,Object? specialInstructions = null,Object? clientId = freezed,}) {
  return _then(_self.copyWith(
pickupLocation: freezed == pickupLocation ? _self.pickupLocation : pickupLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,dropoffLocation: freezed == dropoffLocation ? _self.dropoffLocation : dropoffLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,currentLocation: freezed == currentLocation ? _self.currentLocation : currentLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,flow: null == flow ? _self.flow : flow // ignore: cast_nullable_to_non_nullable
as RideUIFlow,isDraggingMap: null == isDraggingMap ? _self.isDraggingMap : isDraggingMap // ignore: cast_nullable_to_non_nullable
as bool,passengerCount: null == passengerCount ? _self.passengerCount : passengerCount // ignore: cast_nullable_to_non_nullable
as int,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String,specialInstructions: null == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get pickupLocation {
    if (_self.pickupLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.pickupLocation!, (value) {
    return _then(_self.copyWith(pickupLocation: value));
  });
}/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get dropoffLocation {
    if (_self.dropoffLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.dropoffLocation!, (value) {
    return _then(_self.copyWith(dropoffLocation: value));
  });
}/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get currentLocation {
    if (_self.currentLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.currentLocation!, (value) {
    return _then(_self.copyWith(currentLocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [RideState].
extension RideStatePatterns on RideState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideState value)  $default,){
final _that = this;
switch (_that) {
case _RideState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideState value)?  $default,){
final _that = this;
switch (_that) {
case _RideState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MapLocation? pickupLocation,  MapLocation? dropoffLocation,  MapLocation? currentLocation,  RideStatus status,  bool isLoading,  String errorMessage,  RideUIFlow flow,  bool isDraggingMap,  int passengerCount,  String vehicleType,  String specialInstructions,  String? clientId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideState() when $default != null:
return $default(_that.pickupLocation,_that.dropoffLocation,_that.currentLocation,_that.status,_that.isLoading,_that.errorMessage,_that.flow,_that.isDraggingMap,_that.passengerCount,_that.vehicleType,_that.specialInstructions,_that.clientId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MapLocation? pickupLocation,  MapLocation? dropoffLocation,  MapLocation? currentLocation,  RideStatus status,  bool isLoading,  String errorMessage,  RideUIFlow flow,  bool isDraggingMap,  int passengerCount,  String vehicleType,  String specialInstructions,  String? clientId)  $default,) {final _that = this;
switch (_that) {
case _RideState():
return $default(_that.pickupLocation,_that.dropoffLocation,_that.currentLocation,_that.status,_that.isLoading,_that.errorMessage,_that.flow,_that.isDraggingMap,_that.passengerCount,_that.vehicleType,_that.specialInstructions,_that.clientId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MapLocation? pickupLocation,  MapLocation? dropoffLocation,  MapLocation? currentLocation,  RideStatus status,  bool isLoading,  String errorMessage,  RideUIFlow flow,  bool isDraggingMap,  int passengerCount,  String vehicleType,  String specialInstructions,  String? clientId)?  $default,) {final _that = this;
switch (_that) {
case _RideState() when $default != null:
return $default(_that.pickupLocation,_that.dropoffLocation,_that.currentLocation,_that.status,_that.isLoading,_that.errorMessage,_that.flow,_that.isDraggingMap,_that.passengerCount,_that.vehicleType,_that.specialInstructions,_that.clientId);case _:
  return null;

}
}

}

/// @nodoc


class _RideState implements RideState {
  const _RideState({this.pickupLocation = null, this.dropoffLocation = null, this.currentLocation = null, this.status = RideStatus.idle, this.isLoading = false, this.errorMessage = '', this.flow = RideUIFlow.idle, this.isDraggingMap = false, this.passengerCount = 1, this.vehicleType = 'standard', this.specialInstructions = '', this.clientId = null});
  

@override@JsonKey() final  MapLocation? pickupLocation;
@override@JsonKey() final  MapLocation? dropoffLocation;
@override@JsonKey() final  MapLocation? currentLocation;
// BUSINESS FLOW
@override@JsonKey() final  RideStatus status;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String errorMessage;
// UI FLOW
@override@JsonKey() final  RideUIFlow flow;
@override@JsonKey() final  bool isDraggingMap;
// UI-only fields
@override@JsonKey() final  int passengerCount;
@override@JsonKey() final  String vehicleType;
@override@JsonKey() final  String specialInstructions;
// Backend
@override@JsonKey() final  String? clientId;

/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideStateCopyWith<_RideState> get copyWith => __$RideStateCopyWithImpl<_RideState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideState&&(identical(other.pickupLocation, pickupLocation) || other.pickupLocation == pickupLocation)&&(identical(other.dropoffLocation, dropoffLocation) || other.dropoffLocation == dropoffLocation)&&(identical(other.currentLocation, currentLocation) || other.currentLocation == currentLocation)&&(identical(other.status, status) || other.status == status)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.flow, flow) || other.flow == flow)&&(identical(other.isDraggingMap, isDraggingMap) || other.isDraggingMap == isDraggingMap)&&(identical(other.passengerCount, passengerCount) || other.passengerCount == passengerCount)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.specialInstructions, specialInstructions) || other.specialInstructions == specialInstructions)&&(identical(other.clientId, clientId) || other.clientId == clientId));
}


@override
int get hashCode => Object.hash(runtimeType,pickupLocation,dropoffLocation,currentLocation,status,isLoading,errorMessage,flow,isDraggingMap,passengerCount,vehicleType,specialInstructions,clientId);

@override
String toString() {
  return 'RideState(pickupLocation: $pickupLocation, dropoffLocation: $dropoffLocation, currentLocation: $currentLocation, status: $status, isLoading: $isLoading, errorMessage: $errorMessage, flow: $flow, isDraggingMap: $isDraggingMap, passengerCount: $passengerCount, vehicleType: $vehicleType, specialInstructions: $specialInstructions, clientId: $clientId)';
}


}

/// @nodoc
abstract mixin class _$RideStateCopyWith<$Res> implements $RideStateCopyWith<$Res> {
  factory _$RideStateCopyWith(_RideState value, $Res Function(_RideState) _then) = __$RideStateCopyWithImpl;
@override @useResult
$Res call({
 MapLocation? pickupLocation, MapLocation? dropoffLocation, MapLocation? currentLocation, RideStatus status, bool isLoading, String errorMessage, RideUIFlow flow, bool isDraggingMap, int passengerCount, String vehicleType, String specialInstructions, String? clientId
});


@override $MapLocationCopyWith<$Res>? get pickupLocation;@override $MapLocationCopyWith<$Res>? get dropoffLocation;@override $MapLocationCopyWith<$Res>? get currentLocation;

}
/// @nodoc
class __$RideStateCopyWithImpl<$Res>
    implements _$RideStateCopyWith<$Res> {
  __$RideStateCopyWithImpl(this._self, this._then);

  final _RideState _self;
  final $Res Function(_RideState) _then;

/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupLocation = freezed,Object? dropoffLocation = freezed,Object? currentLocation = freezed,Object? status = null,Object? isLoading = null,Object? errorMessage = null,Object? flow = null,Object? isDraggingMap = null,Object? passengerCount = null,Object? vehicleType = null,Object? specialInstructions = null,Object? clientId = freezed,}) {
  return _then(_RideState(
pickupLocation: freezed == pickupLocation ? _self.pickupLocation : pickupLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,dropoffLocation: freezed == dropoffLocation ? _self.dropoffLocation : dropoffLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,currentLocation: freezed == currentLocation ? _self.currentLocation : currentLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,flow: null == flow ? _self.flow : flow // ignore: cast_nullable_to_non_nullable
as RideUIFlow,isDraggingMap: null == isDraggingMap ? _self.isDraggingMap : isDraggingMap // ignore: cast_nullable_to_non_nullable
as bool,passengerCount: null == passengerCount ? _self.passengerCount : passengerCount // ignore: cast_nullable_to_non_nullable
as int,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String,specialInstructions: null == specialInstructions ? _self.specialInstructions : specialInstructions // ignore: cast_nullable_to_non_nullable
as String,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get pickupLocation {
    if (_self.pickupLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.pickupLocation!, (value) {
    return _then(_self.copyWith(pickupLocation: value));
  });
}/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get dropoffLocation {
    if (_self.dropoffLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.dropoffLocation!, (value) {
    return _then(_self.copyWith(dropoffLocation: value));
  });
}/// Create a copy of RideState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get currentLocation {
    if (_self.currentLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.currentLocation!, (value) {
    return _then(_self.copyWith(currentLocation: value));
  });
}
}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MapState {

 GoogleMapController? get controller; MapMode get mode; MapLocation? get currentLocation; MapLocation? get pickupLocation; MapLocation? get dropoffLocation; MapLocation? get driverLocation; Set<Marker> get markers; Set<Polyline> get polylines; Set<Circle> get circles; CameraPosition? get currentCameraPosition; bool get isLoading; String? get errorMessage;
/// Create a copy of MapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapStateCopyWith<MapState> get copyWith => _$MapStateCopyWithImpl<MapState>(this as MapState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapState&&(identical(other.controller, controller) || other.controller == controller)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.currentLocation, currentLocation) || other.currentLocation == currentLocation)&&(identical(other.pickupLocation, pickupLocation) || other.pickupLocation == pickupLocation)&&(identical(other.dropoffLocation, dropoffLocation) || other.dropoffLocation == dropoffLocation)&&(identical(other.driverLocation, driverLocation) || other.driverLocation == driverLocation)&&const DeepCollectionEquality().equals(other.markers, markers)&&const DeepCollectionEquality().equals(other.polylines, polylines)&&const DeepCollectionEquality().equals(other.circles, circles)&&(identical(other.currentCameraPosition, currentCameraPosition) || other.currentCameraPosition == currentCameraPosition)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,controller,mode,currentLocation,pickupLocation,dropoffLocation,driverLocation,const DeepCollectionEquality().hash(markers),const DeepCollectionEquality().hash(polylines),const DeepCollectionEquality().hash(circles),currentCameraPosition,isLoading,errorMessage);

@override
String toString() {
  return 'MapState(controller: $controller, mode: $mode, currentLocation: $currentLocation, pickupLocation: $pickupLocation, dropoffLocation: $dropoffLocation, driverLocation: $driverLocation, markers: $markers, polylines: $polylines, circles: $circles, currentCameraPosition: $currentCameraPosition, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MapStateCopyWith<$Res>  {
  factory $MapStateCopyWith(MapState value, $Res Function(MapState) _then) = _$MapStateCopyWithImpl;
@useResult
$Res call({
 GoogleMapController? controller, MapMode mode, MapLocation? currentLocation, MapLocation? pickupLocation, MapLocation? dropoffLocation, MapLocation? driverLocation, Set<Marker> markers, Set<Polyline> polylines, Set<Circle> circles, CameraPosition? currentCameraPosition, bool isLoading, String? errorMessage
});


$MapLocationCopyWith<$Res>? get currentLocation;$MapLocationCopyWith<$Res>? get pickupLocation;$MapLocationCopyWith<$Res>? get dropoffLocation;$MapLocationCopyWith<$Res>? get driverLocation;

}
/// @nodoc
class _$MapStateCopyWithImpl<$Res>
    implements $MapStateCopyWith<$Res> {
  _$MapStateCopyWithImpl(this._self, this._then);

  final MapState _self;
  final $Res Function(MapState) _then;

/// Create a copy of MapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? controller = freezed,Object? mode = null,Object? currentLocation = freezed,Object? pickupLocation = freezed,Object? dropoffLocation = freezed,Object? driverLocation = freezed,Object? markers = null,Object? polylines = null,Object? circles = null,Object? currentCameraPosition = freezed,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as GoogleMapController?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as MapMode,currentLocation: freezed == currentLocation ? _self.currentLocation : currentLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,pickupLocation: freezed == pickupLocation ? _self.pickupLocation : pickupLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,dropoffLocation: freezed == dropoffLocation ? _self.dropoffLocation : dropoffLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,driverLocation: freezed == driverLocation ? _self.driverLocation : driverLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,markers: null == markers ? _self.markers : markers // ignore: cast_nullable_to_non_nullable
as Set<Marker>,polylines: null == polylines ? _self.polylines : polylines // ignore: cast_nullable_to_non_nullable
as Set<Polyline>,circles: null == circles ? _self.circles : circles // ignore: cast_nullable_to_non_nullable
as Set<Circle>,currentCameraPosition: freezed == currentCameraPosition ? _self.currentCameraPosition : currentCameraPosition // ignore: cast_nullable_to_non_nullable
as CameraPosition?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MapState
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
}/// Create a copy of MapState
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
}/// Create a copy of MapState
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
}/// Create a copy of MapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get driverLocation {
    if (_self.driverLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.driverLocation!, (value) {
    return _then(_self.copyWith(driverLocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [MapState].
extension MapStatePatterns on MapState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapState value)  $default,){
final _that = this;
switch (_that) {
case _MapState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapState value)?  $default,){
final _that = this;
switch (_that) {
case _MapState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GoogleMapController? controller,  MapMode mode,  MapLocation? currentLocation,  MapLocation? pickupLocation,  MapLocation? dropoffLocation,  MapLocation? driverLocation,  Set<Marker> markers,  Set<Polyline> polylines,  Set<Circle> circles,  CameraPosition? currentCameraPosition,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapState() when $default != null:
return $default(_that.controller,_that.mode,_that.currentLocation,_that.pickupLocation,_that.dropoffLocation,_that.driverLocation,_that.markers,_that.polylines,_that.circles,_that.currentCameraPosition,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GoogleMapController? controller,  MapMode mode,  MapLocation? currentLocation,  MapLocation? pickupLocation,  MapLocation? dropoffLocation,  MapLocation? driverLocation,  Set<Marker> markers,  Set<Polyline> polylines,  Set<Circle> circles,  CameraPosition? currentCameraPosition,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MapState():
return $default(_that.controller,_that.mode,_that.currentLocation,_that.pickupLocation,_that.dropoffLocation,_that.driverLocation,_that.markers,_that.polylines,_that.circles,_that.currentCameraPosition,_that.isLoading,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GoogleMapController? controller,  MapMode mode,  MapLocation? currentLocation,  MapLocation? pickupLocation,  MapLocation? dropoffLocation,  MapLocation? driverLocation,  Set<Marker> markers,  Set<Polyline> polylines,  Set<Circle> circles,  CameraPosition? currentCameraPosition,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MapState() when $default != null:
return $default(_that.controller,_that.mode,_that.currentLocation,_that.pickupLocation,_that.dropoffLocation,_that.driverLocation,_that.markers,_that.polylines,_that.circles,_that.currentCameraPosition,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MapState implements MapState {
  const _MapState({this.controller, this.mode = MapMode.idle, this.currentLocation, this.pickupLocation, this.dropoffLocation, this.driverLocation, final  Set<Marker> markers = const {}, final  Set<Polyline> polylines = const {}, final  Set<Circle> circles = const {}, this.currentCameraPosition, this.isLoading = false, this.errorMessage}): _markers = markers,_polylines = polylines,_circles = circles;
  

@override final  GoogleMapController? controller;
@override@JsonKey() final  MapMode mode;
@override final  MapLocation? currentLocation;
@override final  MapLocation? pickupLocation;
@override final  MapLocation? dropoffLocation;
@override final  MapLocation? driverLocation;
 final  Set<Marker> _markers;
@override@JsonKey() Set<Marker> get markers {
  if (_markers is EqualUnmodifiableSetView) return _markers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_markers);
}

 final  Set<Polyline> _polylines;
@override@JsonKey() Set<Polyline> get polylines {
  if (_polylines is EqualUnmodifiableSetView) return _polylines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_polylines);
}

 final  Set<Circle> _circles;
@override@JsonKey() Set<Circle> get circles {
  if (_circles is EqualUnmodifiableSetView) return _circles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_circles);
}

@override final  CameraPosition? currentCameraPosition;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of MapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapStateCopyWith<_MapState> get copyWith => __$MapStateCopyWithImpl<_MapState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapState&&(identical(other.controller, controller) || other.controller == controller)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.currentLocation, currentLocation) || other.currentLocation == currentLocation)&&(identical(other.pickupLocation, pickupLocation) || other.pickupLocation == pickupLocation)&&(identical(other.dropoffLocation, dropoffLocation) || other.dropoffLocation == dropoffLocation)&&(identical(other.driverLocation, driverLocation) || other.driverLocation == driverLocation)&&const DeepCollectionEquality().equals(other._markers, _markers)&&const DeepCollectionEquality().equals(other._polylines, _polylines)&&const DeepCollectionEquality().equals(other._circles, _circles)&&(identical(other.currentCameraPosition, currentCameraPosition) || other.currentCameraPosition == currentCameraPosition)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,controller,mode,currentLocation,pickupLocation,dropoffLocation,driverLocation,const DeepCollectionEquality().hash(_markers),const DeepCollectionEquality().hash(_polylines),const DeepCollectionEquality().hash(_circles),currentCameraPosition,isLoading,errorMessage);

@override
String toString() {
  return 'MapState(controller: $controller, mode: $mode, currentLocation: $currentLocation, pickupLocation: $pickupLocation, dropoffLocation: $dropoffLocation, driverLocation: $driverLocation, markers: $markers, polylines: $polylines, circles: $circles, currentCameraPosition: $currentCameraPosition, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MapStateCopyWith<$Res> implements $MapStateCopyWith<$Res> {
  factory _$MapStateCopyWith(_MapState value, $Res Function(_MapState) _then) = __$MapStateCopyWithImpl;
@override @useResult
$Res call({
 GoogleMapController? controller, MapMode mode, MapLocation? currentLocation, MapLocation? pickupLocation, MapLocation? dropoffLocation, MapLocation? driverLocation, Set<Marker> markers, Set<Polyline> polylines, Set<Circle> circles, CameraPosition? currentCameraPosition, bool isLoading, String? errorMessage
});


@override $MapLocationCopyWith<$Res>? get currentLocation;@override $MapLocationCopyWith<$Res>? get pickupLocation;@override $MapLocationCopyWith<$Res>? get dropoffLocation;@override $MapLocationCopyWith<$Res>? get driverLocation;

}
/// @nodoc
class __$MapStateCopyWithImpl<$Res>
    implements _$MapStateCopyWith<$Res> {
  __$MapStateCopyWithImpl(this._self, this._then);

  final _MapState _self;
  final $Res Function(_MapState) _then;

/// Create a copy of MapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? controller = freezed,Object? mode = null,Object? currentLocation = freezed,Object? pickupLocation = freezed,Object? dropoffLocation = freezed,Object? driverLocation = freezed,Object? markers = null,Object? polylines = null,Object? circles = null,Object? currentCameraPosition = freezed,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_MapState(
controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as GoogleMapController?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as MapMode,currentLocation: freezed == currentLocation ? _self.currentLocation : currentLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,pickupLocation: freezed == pickupLocation ? _self.pickupLocation : pickupLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,dropoffLocation: freezed == dropoffLocation ? _self.dropoffLocation : dropoffLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,driverLocation: freezed == driverLocation ? _self.driverLocation : driverLocation // ignore: cast_nullable_to_non_nullable
as MapLocation?,markers: null == markers ? _self._markers : markers // ignore: cast_nullable_to_non_nullable
as Set<Marker>,polylines: null == polylines ? _self._polylines : polylines // ignore: cast_nullable_to_non_nullable
as Set<Polyline>,circles: null == circles ? _self._circles : circles // ignore: cast_nullable_to_non_nullable
as Set<Circle>,currentCameraPosition: freezed == currentCameraPosition ? _self.currentCameraPosition : currentCameraPosition // ignore: cast_nullable_to_non_nullable
as CameraPosition?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MapState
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
}/// Create a copy of MapState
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
}/// Create a copy of MapState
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
}/// Create a copy of MapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLocationCopyWith<$Res>? get driverLocation {
    if (_self.driverLocation == null) {
    return null;
  }

  return $MapLocationCopyWith<$Res>(_self.driverLocation!, (value) {
    return _then(_self.copyWith(driverLocation: value));
  });
}
}

// dart format on

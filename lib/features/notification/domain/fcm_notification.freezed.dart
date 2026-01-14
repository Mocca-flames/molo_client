// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fcm_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FcmTokenUpdateRequest {

 String get fcmToken;
/// Create a copy of FcmTokenUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FcmTokenUpdateRequestCopyWith<FcmTokenUpdateRequest> get copyWith => _$FcmTokenUpdateRequestCopyWithImpl<FcmTokenUpdateRequest>(this as FcmTokenUpdateRequest, _$identity);

  /// Serializes this FcmTokenUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FcmTokenUpdateRequest&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fcmToken);

@override
String toString() {
  return 'FcmTokenUpdateRequest(fcmToken: $fcmToken)';
}


}

/// @nodoc
abstract mixin class $FcmTokenUpdateRequestCopyWith<$Res>  {
  factory $FcmTokenUpdateRequestCopyWith(FcmTokenUpdateRequest value, $Res Function(FcmTokenUpdateRequest) _then) = _$FcmTokenUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String fcmToken
});




}
/// @nodoc
class _$FcmTokenUpdateRequestCopyWithImpl<$Res>
    implements $FcmTokenUpdateRequestCopyWith<$Res> {
  _$FcmTokenUpdateRequestCopyWithImpl(this._self, this._then);

  final FcmTokenUpdateRequest _self;
  final $Res Function(FcmTokenUpdateRequest) _then;

/// Create a copy of FcmTokenUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fcmToken = null,}) {
  return _then(_self.copyWith(
fcmToken: null == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FcmTokenUpdateRequest].
extension FcmTokenUpdateRequestPatterns on FcmTokenUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FcmTokenUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FcmTokenUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FcmTokenUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _FcmTokenUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FcmTokenUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _FcmTokenUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fcmToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FcmTokenUpdateRequest() when $default != null:
return $default(_that.fcmToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fcmToken)  $default,) {final _that = this;
switch (_that) {
case _FcmTokenUpdateRequest():
return $default(_that.fcmToken);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fcmToken)?  $default,) {final _that = this;
switch (_that) {
case _FcmTokenUpdateRequest() when $default != null:
return $default(_that.fcmToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FcmTokenUpdateRequest implements FcmTokenUpdateRequest {
  const _FcmTokenUpdateRequest({required this.fcmToken});
  factory _FcmTokenUpdateRequest.fromJson(Map<String, dynamic> json) => _$FcmTokenUpdateRequestFromJson(json);

@override final  String fcmToken;

/// Create a copy of FcmTokenUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FcmTokenUpdateRequestCopyWith<_FcmTokenUpdateRequest> get copyWith => __$FcmTokenUpdateRequestCopyWithImpl<_FcmTokenUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FcmTokenUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FcmTokenUpdateRequest&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fcmToken);

@override
String toString() {
  return 'FcmTokenUpdateRequest(fcmToken: $fcmToken)';
}


}

/// @nodoc
abstract mixin class _$FcmTokenUpdateRequestCopyWith<$Res> implements $FcmTokenUpdateRequestCopyWith<$Res> {
  factory _$FcmTokenUpdateRequestCopyWith(_FcmTokenUpdateRequest value, $Res Function(_FcmTokenUpdateRequest) _then) = __$FcmTokenUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String fcmToken
});




}
/// @nodoc
class __$FcmTokenUpdateRequestCopyWithImpl<$Res>
    implements _$FcmTokenUpdateRequestCopyWith<$Res> {
  __$FcmTokenUpdateRequestCopyWithImpl(this._self, this._then);

  final _FcmTokenUpdateRequest _self;
  final $Res Function(_FcmTokenUpdateRequest) _then;

/// Create a copy of FcmTokenUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fcmToken = null,}) {
  return _then(_FcmTokenUpdateRequest(
fcmToken: null == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FcmTokenUpdateResponse {

 String get message;
/// Create a copy of FcmTokenUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FcmTokenUpdateResponseCopyWith<FcmTokenUpdateResponse> get copyWith => _$FcmTokenUpdateResponseCopyWithImpl<FcmTokenUpdateResponse>(this as FcmTokenUpdateResponse, _$identity);

  /// Serializes this FcmTokenUpdateResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FcmTokenUpdateResponse&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'FcmTokenUpdateResponse(message: $message)';
}


}

/// @nodoc
abstract mixin class $FcmTokenUpdateResponseCopyWith<$Res>  {
  factory $FcmTokenUpdateResponseCopyWith(FcmTokenUpdateResponse value, $Res Function(FcmTokenUpdateResponse) _then) = _$FcmTokenUpdateResponseCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$FcmTokenUpdateResponseCopyWithImpl<$Res>
    implements $FcmTokenUpdateResponseCopyWith<$Res> {
  _$FcmTokenUpdateResponseCopyWithImpl(this._self, this._then);

  final FcmTokenUpdateResponse _self;
  final $Res Function(FcmTokenUpdateResponse) _then;

/// Create a copy of FcmTokenUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FcmTokenUpdateResponse].
extension FcmTokenUpdateResponsePatterns on FcmTokenUpdateResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FcmTokenUpdateResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FcmTokenUpdateResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FcmTokenUpdateResponse value)  $default,){
final _that = this;
switch (_that) {
case _FcmTokenUpdateResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FcmTokenUpdateResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FcmTokenUpdateResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FcmTokenUpdateResponse() when $default != null:
return $default(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message)  $default,) {final _that = this;
switch (_that) {
case _FcmTokenUpdateResponse():
return $default(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message)?  $default,) {final _that = this;
switch (_that) {
case _FcmTokenUpdateResponse() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FcmTokenUpdateResponse implements FcmTokenUpdateResponse {
  const _FcmTokenUpdateResponse({required this.message});
  factory _FcmTokenUpdateResponse.fromJson(Map<String, dynamic> json) => _$FcmTokenUpdateResponseFromJson(json);

@override final  String message;

/// Create a copy of FcmTokenUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FcmTokenUpdateResponseCopyWith<_FcmTokenUpdateResponse> get copyWith => __$FcmTokenUpdateResponseCopyWithImpl<_FcmTokenUpdateResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FcmTokenUpdateResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FcmTokenUpdateResponse&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'FcmTokenUpdateResponse(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FcmTokenUpdateResponseCopyWith<$Res> implements $FcmTokenUpdateResponseCopyWith<$Res> {
  factory _$FcmTokenUpdateResponseCopyWith(_FcmTokenUpdateResponse value, $Res Function(_FcmTokenUpdateResponse) _then) = __$FcmTokenUpdateResponseCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FcmTokenUpdateResponseCopyWithImpl<$Res>
    implements _$FcmTokenUpdateResponseCopyWith<$Res> {
  __$FcmTokenUpdateResponseCopyWithImpl(this._self, this._then);

  final _FcmTokenUpdateResponse _self;
  final $Res Function(_FcmTokenUpdateResponse) _then;

/// Create a copy of FcmTokenUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_FcmTokenUpdateResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PushNotification {

 String get title; String get body; Map<String, dynamic> get data;
/// Create a copy of PushNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushNotificationCopyWith<PushNotification> get copyWith => _$PushNotificationCopyWithImpl<PushNotification>(this as PushNotification, _$identity);

  /// Serializes this PushNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushNotification&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,body,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'PushNotification(title: $title, body: $body, data: $data)';
}


}

/// @nodoc
abstract mixin class $PushNotificationCopyWith<$Res>  {
  factory $PushNotificationCopyWith(PushNotification value, $Res Function(PushNotification) _then) = _$PushNotificationCopyWithImpl;
@useResult
$Res call({
 String title, String body, Map<String, dynamic> data
});




}
/// @nodoc
class _$PushNotificationCopyWithImpl<$Res>
    implements $PushNotificationCopyWith<$Res> {
  _$PushNotificationCopyWithImpl(this._self, this._then);

  final PushNotification _self;
  final $Res Function(PushNotification) _then;

/// Create a copy of PushNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? body = null,Object? data = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushNotification].
extension PushNotificationPatterns on PushNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushNotification value)  $default,){
final _that = this;
switch (_that) {
case _PushNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushNotification value)?  $default,){
final _that = this;
switch (_that) {
case _PushNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String body,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushNotification() when $default != null:
return $default(_that.title,_that.body,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String body,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _PushNotification():
return $default(_that.title,_that.body,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String body,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _PushNotification() when $default != null:
return $default(_that.title,_that.body,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushNotification implements PushNotification {
  const _PushNotification({required this.title, required this.body, final  Map<String, dynamic> data = const {}}): _data = data;
  factory _PushNotification.fromJson(Map<String, dynamic> json) => _$PushNotificationFromJson(json);

@override final  String title;
@override final  String body;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of PushNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushNotificationCopyWith<_PushNotification> get copyWith => __$PushNotificationCopyWithImpl<_PushNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushNotification&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,body,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'PushNotification(title: $title, body: $body, data: $data)';
}


}

/// @nodoc
abstract mixin class _$PushNotificationCopyWith<$Res> implements $PushNotificationCopyWith<$Res> {
  factory _$PushNotificationCopyWith(_PushNotification value, $Res Function(_PushNotification) _then) = __$PushNotificationCopyWithImpl;
@override @useResult
$Res call({
 String title, String body, Map<String, dynamic> data
});




}
/// @nodoc
class __$PushNotificationCopyWithImpl<$Res>
    implements _$PushNotificationCopyWith<$Res> {
  __$PushNotificationCopyWithImpl(this._self, this._then);

  final _PushNotification _self;
  final $Res Function(_PushNotification) _then;

/// Create a copy of PushNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,Object? data = null,}) {
  return _then(_PushNotification(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on

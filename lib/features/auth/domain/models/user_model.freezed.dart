// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientProfileModel {

 String get clientId; String get homeAddress; bool get isVerified;
/// Create a copy of ClientProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientProfileModelCopyWith<ClientProfileModel> get copyWith => _$ClientProfileModelCopyWithImpl<ClientProfileModel>(this as ClientProfileModel, _$identity);

  /// Serializes this ClientProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientProfileModel&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.homeAddress, homeAddress) || other.homeAddress == homeAddress)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientId,homeAddress,isVerified);

@override
String toString() {
  return 'ClientProfileModel(clientId: $clientId, homeAddress: $homeAddress, isVerified: $isVerified)';
}


}

/// @nodoc
abstract mixin class $ClientProfileModelCopyWith<$Res>  {
  factory $ClientProfileModelCopyWith(ClientProfileModel value, $Res Function(ClientProfileModel) _then) = _$ClientProfileModelCopyWithImpl;
@useResult
$Res call({
 String clientId, String homeAddress, bool isVerified
});




}
/// @nodoc
class _$ClientProfileModelCopyWithImpl<$Res>
    implements $ClientProfileModelCopyWith<$Res> {
  _$ClientProfileModelCopyWithImpl(this._self, this._then);

  final ClientProfileModel _self;
  final $Res Function(ClientProfileModel) _then;

/// Create a copy of ClientProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientId = null,Object? homeAddress = null,Object? isVerified = null,}) {
  return _then(_self.copyWith(
clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,homeAddress: null == homeAddress ? _self.homeAddress : homeAddress // ignore: cast_nullable_to_non_nullable
as String,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientProfileModel].
extension ClientProfileModelPatterns on ClientProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _ClientProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _ClientProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientId,  String homeAddress,  bool isVerified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientProfileModel() when $default != null:
return $default(_that.clientId,_that.homeAddress,_that.isVerified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientId,  String homeAddress,  bool isVerified)  $default,) {final _that = this;
switch (_that) {
case _ClientProfileModel():
return $default(_that.clientId,_that.homeAddress,_that.isVerified);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientId,  String homeAddress,  bool isVerified)?  $default,) {final _that = this;
switch (_that) {
case _ClientProfileModel() when $default != null:
return $default(_that.clientId,_that.homeAddress,_that.isVerified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientProfileModel implements ClientProfileModel {
  const _ClientProfileModel({required this.clientId, required this.homeAddress, required this.isVerified});
  factory _ClientProfileModel.fromJson(Map<String, dynamic> json) => _$ClientProfileModelFromJson(json);

@override final  String clientId;
@override final  String homeAddress;
@override final  bool isVerified;

/// Create a copy of ClientProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientProfileModelCopyWith<_ClientProfileModel> get copyWith => __$ClientProfileModelCopyWithImpl<_ClientProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientProfileModel&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.homeAddress, homeAddress) || other.homeAddress == homeAddress)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientId,homeAddress,isVerified);

@override
String toString() {
  return 'ClientProfileModel(clientId: $clientId, homeAddress: $homeAddress, isVerified: $isVerified)';
}


}

/// @nodoc
abstract mixin class _$ClientProfileModelCopyWith<$Res> implements $ClientProfileModelCopyWith<$Res> {
  factory _$ClientProfileModelCopyWith(_ClientProfileModel value, $Res Function(_ClientProfileModel) _then) = __$ClientProfileModelCopyWithImpl;
@override @useResult
$Res call({
 String clientId, String homeAddress, bool isVerified
});




}
/// @nodoc
class __$ClientProfileModelCopyWithImpl<$Res>
    implements _$ClientProfileModelCopyWith<$Res> {
  __$ClientProfileModelCopyWithImpl(this._self, this._then);

  final _ClientProfileModel _self;
  final $Res Function(_ClientProfileModel) _then;

/// Create a copy of ClientProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientId = null,Object? homeAddress = null,Object? isVerified = null,}) {
  return _then(_ClientProfileModel(
clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,homeAddress: null == homeAddress ? _self.homeAddress : homeAddress // ignore: cast_nullable_to_non_nullable
as String,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$UserModel {

 String get id; String get email; String? get fullName; String? get phoneNumber; String get role; ClientProfileModel? get clientProfile;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.role, role) || other.role == role)&&(identical(other.clientProfile, clientProfile) || other.clientProfile == clientProfile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,phoneNumber,role,clientProfile);

@override
String toString() {
  return 'UserModel(id: $id, email: $email, fullName: $fullName, phoneNumber: $phoneNumber, role: $role, clientProfile: $clientProfile)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 String id, String email, String? fullName, String? phoneNumber, String role, ClientProfileModel? clientProfile
});


$ClientProfileModelCopyWith<$Res>? get clientProfile;

}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = freezed,Object? phoneNumber = freezed,Object? role = null,Object? clientProfile = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,clientProfile: freezed == clientProfile ? _self.clientProfile : clientProfile // ignore: cast_nullable_to_non_nullable
as ClientProfileModel?,
  ));
}
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientProfileModelCopyWith<$Res>? get clientProfile {
    if (_self.clientProfile == null) {
    return null;
  }

  return $ClientProfileModelCopyWith<$Res>(_self.clientProfile!, (value) {
    return _then(_self.copyWith(clientProfile: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String? fullName,  String? phoneNumber,  String role,  ClientProfileModel? clientProfile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.phoneNumber,_that.role,_that.clientProfile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String? fullName,  String? phoneNumber,  String role,  ClientProfileModel? clientProfile)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.email,_that.fullName,_that.phoneNumber,_that.role,_that.clientProfile);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String? fullName,  String? phoneNumber,  String role,  ClientProfileModel? clientProfile)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.phoneNumber,_that.role,_that.clientProfile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel implements UserModel {
  const _UserModel({required this.id, required this.email, this.fullName, this.phoneNumber, required this.role, this.clientProfile});
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override final  String id;
@override final  String email;
@override final  String? fullName;
@override final  String? phoneNumber;
@override final  String role;
@override final  ClientProfileModel? clientProfile;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.role, role) || other.role == role)&&(identical(other.clientProfile, clientProfile) || other.clientProfile == clientProfile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,phoneNumber,role,clientProfile);

@override
String toString() {
  return 'UserModel(id: $id, email: $email, fullName: $fullName, phoneNumber: $phoneNumber, role: $role, clientProfile: $clientProfile)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String? fullName, String? phoneNumber, String role, ClientProfileModel? clientProfile
});


@override $ClientProfileModelCopyWith<$Res>? get clientProfile;

}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = freezed,Object? phoneNumber = freezed,Object? role = null,Object? clientProfile = freezed,}) {
  return _then(_UserModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,clientProfile: freezed == clientProfile ? _self.clientProfile : clientProfile // ignore: cast_nullable_to_non_nullable
as ClientProfileModel?,
  ));
}

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientProfileModelCopyWith<$Res>? get clientProfile {
    if (_self.clientProfile == null) {
    return null;
  }

  return $ClientProfileModelCopyWith<$Res>(_self.clientProfile!, (value) {
    return _then(_self.copyWith(clientProfile: value));
  });
}
}

// dart format on

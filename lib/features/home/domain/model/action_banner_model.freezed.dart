// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_banner_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionBannerModel {

 String get title; String get subtitle; String get image; Color get background;
/// Create a copy of ActionBannerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionBannerModelCopyWith<ActionBannerModel> get copyWith => _$ActionBannerModelCopyWithImpl<ActionBannerModel>(this as ActionBannerModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionBannerModel&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.image, image) || other.image == image)&&(identical(other.background, background) || other.background == background));
}


@override
int get hashCode => Object.hash(runtimeType,title,subtitle,image,background);

@override
String toString() {
  return 'ActionBannerModel(title: $title, subtitle: $subtitle, image: $image, background: $background)';
}


}

/// @nodoc
abstract mixin class $ActionBannerModelCopyWith<$Res>  {
  factory $ActionBannerModelCopyWith(ActionBannerModel value, $Res Function(ActionBannerModel) _then) = _$ActionBannerModelCopyWithImpl;
@useResult
$Res call({
 String title, String subtitle, String image, Color background
});




}
/// @nodoc
class _$ActionBannerModelCopyWithImpl<$Res>
    implements $ActionBannerModelCopyWith<$Res> {
  _$ActionBannerModelCopyWithImpl(this._self, this._then);

  final ActionBannerModel _self;
  final $Res Function(ActionBannerModel) _then;

/// Create a copy of ActionBannerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = null,Object? image = null,Object? background = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,background: null == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionBannerModel].
extension ActionBannerModelPatterns on ActionBannerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionBannerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionBannerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionBannerModel value)  $default,){
final _that = this;
switch (_that) {
case _ActionBannerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionBannerModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActionBannerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String subtitle,  String image,  Color background)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionBannerModel() when $default != null:
return $default(_that.title,_that.subtitle,_that.image,_that.background);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String subtitle,  String image,  Color background)  $default,) {final _that = this;
switch (_that) {
case _ActionBannerModel():
return $default(_that.title,_that.subtitle,_that.image,_that.background);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String subtitle,  String image,  Color background)?  $default,) {final _that = this;
switch (_that) {
case _ActionBannerModel() when $default != null:
return $default(_that.title,_that.subtitle,_that.image,_that.background);case _:
  return null;

}
}

}

/// @nodoc


class _ActionBannerModel implements ActionBannerModel {
  const _ActionBannerModel({required this.title, required this.subtitle, required this.image, required this.background});
  

@override final  String title;
@override final  String subtitle;
@override final  String image;
@override final  Color background;

/// Create a copy of ActionBannerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionBannerModelCopyWith<_ActionBannerModel> get copyWith => __$ActionBannerModelCopyWithImpl<_ActionBannerModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionBannerModel&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.image, image) || other.image == image)&&(identical(other.background, background) || other.background == background));
}


@override
int get hashCode => Object.hash(runtimeType,title,subtitle,image,background);

@override
String toString() {
  return 'ActionBannerModel(title: $title, subtitle: $subtitle, image: $image, background: $background)';
}


}

/// @nodoc
abstract mixin class _$ActionBannerModelCopyWith<$Res> implements $ActionBannerModelCopyWith<$Res> {
  factory _$ActionBannerModelCopyWith(_ActionBannerModel value, $Res Function(_ActionBannerModel) _then) = __$ActionBannerModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String subtitle, String image, Color background
});




}
/// @nodoc
class __$ActionBannerModelCopyWithImpl<$Res>
    implements _$ActionBannerModelCopyWith<$Res> {
  __$ActionBannerModelCopyWithImpl(this._self, this._then);

  final _ActionBannerModel _self;
  final $Res Function(_ActionBannerModel) _then;

/// Create a copy of ActionBannerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subtitle = null,Object? image = null,Object? background = null,}) {
  return _then(_ActionBannerModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,background: null == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}


}

// dart format on

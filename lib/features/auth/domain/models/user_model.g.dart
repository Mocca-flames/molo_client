// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientProfileModel _$ClientProfileModelFromJson(Map<String, dynamic> json) =>
    _ClientProfileModel(
      clientId: json['clientId'] as String,
      homeAddress: json['homeAddress'] as String,
      isVerified: json['isVerified'] as bool,
    );

Map<String, dynamic> _$ClientProfileModelToJson(_ClientProfileModel instance) =>
    <String, dynamic>{
      'clientId': instance.clientId,
      'homeAddress': instance.homeAddress,
      'isVerified': instance.isVerified,
    };

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  email: json['email'] as String,
  fullName: json['fullName'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  role: json['role'] as String,
  clientProfile: json['clientProfile'] == null
      ? null
      : ClientProfileModel.fromJson(
          json['clientProfile'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'fullName': instance.fullName,
      'phoneNumber': instance.phoneNumber,
      'role': instance.role,
      'clientProfile': instance.clientProfile,
    };

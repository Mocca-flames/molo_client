// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeleteResponse _$DeleteResponseFromJson(Map<String, dynamic> json) =>
    _DeleteResponse(
      message: json['message'] as String?,
      userId: json['user_id'] as String?,
      details: json['details'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$DeleteResponseToJson(_DeleteResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'user_id': instance.userId,
      'details': instance.details,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcm_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FcmTokenUpdateRequest _$FcmTokenUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _FcmTokenUpdateRequest(fcmToken: json['fcmToken'] as String);

Map<String, dynamic> _$FcmTokenUpdateRequestToJson(
  _FcmTokenUpdateRequest instance,
) => <String, dynamic>{'fcmToken': instance.fcmToken};

_FcmTokenUpdateResponse _$FcmTokenUpdateResponseFromJson(
  Map<String, dynamic> json,
) => _FcmTokenUpdateResponse(message: json['message'] as String);

Map<String, dynamic> _$FcmTokenUpdateResponseToJson(
  _FcmTokenUpdateResponse instance,
) => <String, dynamic>{'message': instance.message};

_PushNotification _$PushNotificationFromJson(Map<String, dynamic> json) =>
    _PushNotification(
      title: json['title'] as String,
      body: json['body'] as String,
      data: json['data'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$PushNotificationToJson(_PushNotification instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'data': instance.data,
    };

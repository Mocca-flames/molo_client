import 'package:freezed_annotation/freezed_annotation.dart';

part 'fcm_notification.freezed.dart';
part 'fcm_notification.g.dart';

@freezed
sealed class FcmTokenUpdateRequest with _$FcmTokenUpdateRequest {
  const factory FcmTokenUpdateRequest({
    required String fcmToken,
  }) = _FcmTokenUpdateRequest;

  factory FcmTokenUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$FcmTokenUpdateRequestFromJson(json);
}

@freezed
sealed class FcmTokenUpdateResponse with _$FcmTokenUpdateResponse {
  const factory FcmTokenUpdateResponse({
    required String message,
  }) = _FcmTokenUpdateResponse;

  factory FcmTokenUpdateResponse.fromJson(Map<String, dynamic> json) =>
      _$FcmTokenUpdateResponseFromJson(json);
}

@freezed
sealed class PushNotification with _$PushNotification {
  const factory PushNotification({
    required String title,
    required String body,
    @Default({}) Map<String, dynamic> data,
  }) = _PushNotification;

  factory PushNotification.fromJson(Map<String, dynamic> json) =>
      _$PushNotificationFromJson(json);
}
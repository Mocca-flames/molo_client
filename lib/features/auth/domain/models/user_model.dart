import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
sealed class ClientProfileModel with _$ClientProfileModel {
  const factory ClientProfileModel({
    required String clientId,
    required String homeAddress,
    required bool isVerified,
  }) = _ClientProfileModel;

  factory ClientProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ClientProfileModelFromJson(json);
}

@freezed
sealed class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    String? fullName,
    String? phoneNumber,
    required String role,
    ClientProfileModel? clientProfile,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

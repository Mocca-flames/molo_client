import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'action_banner_model.freezed.dart';

@freezed
sealed class ActionBannerModel with _$ActionBannerModel {
  const factory ActionBannerModel({
    required String title,
    required String subtitle,
    required String image,
    required Color background,
  }) = _ActionBannerModel;
}

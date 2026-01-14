// ignore_for_file: non_abstract_class_inherits_abstract_member
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_config_model.freezed.dart';
part 'api_config_model.g.dart';

@freezed
class ApiConfig with _$ApiConfig {
  const factory ApiConfig({required String baseUrl}) = _ApiConfig;

  factory ApiConfig.fromJson(Map<String, dynamic> json) =>
      _$ApiConfigFromJson(json);
}

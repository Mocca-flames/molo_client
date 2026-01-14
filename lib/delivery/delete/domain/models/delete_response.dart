import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_response.freezed.dart';
part 'delete_response.g.dart';

@freezed
sealed class DeleteResponse with _$DeleteResponse {
  // 1. Add this annotation to automatically convert 
  // user_id -> userId, first_name -> firstName, etc.
  @JsonSerializable(fieldRename: FieldRename.snake) 
  const factory DeleteResponse({
    String? message,
    
    // 2. Remove @JsonKey. 
    // The annotation above handles 'user_id' mapping automatically.
    String? userId, 
    
    Map<String, dynamic>? details,
  }) = _DeleteResponse;

  factory DeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteResponseFromJson(json);
}
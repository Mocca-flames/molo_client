import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_create_request.freezed.dart';
part 'payment_create_request.g.dart';

@freezed
sealed class PaymentCreateRequest with _$PaymentCreateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory PaymentCreateRequest({
    required String orderId,
    required String clientId,
    required String requestId,
    required String paymentType,
    required double amount,
    required String currency,
    required String paymentMethod,
  }) = _PaymentCreateRequest;

  factory PaymentCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$PaymentCreateRequestFromJson(json);
}

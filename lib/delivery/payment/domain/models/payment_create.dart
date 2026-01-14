import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_create.freezed.dart';
part 'payment_create.g.dart';

@freezed 
sealed class PaymentCreate with _$PaymentCreate {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory PaymentCreate({
    required String id,
    required String orderId,
    required String clientId,
    required String paymentType,
    required double amount,
    required String currency,
    required String paymentMethod,
    required String gateway,
    required String status,
    String? transactionId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PaymentCreate;

  factory PaymentCreate.fromJson(Map<String, dynamic> json) =>
      _$PaymentCreateFromJson(json);
}
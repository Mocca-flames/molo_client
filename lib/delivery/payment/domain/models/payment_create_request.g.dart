// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentCreateRequest _$PaymentCreateRequestFromJson(
  Map<String, dynamic> json,
) => _PaymentCreateRequest(
  orderId: json['order_id'] as String,
  clientId: json['client_id'] as String,
  requestId: json['request_id'] as String,
  paymentType: json['payment_type'] as String,
  amount: (json['amount'] as num).toDouble(),
  currency: json['currency'] as String,
  paymentMethod: json['payment_method'] as String,
);

Map<String, dynamic> _$PaymentCreateRequestToJson(
  _PaymentCreateRequest instance,
) => <String, dynamic>{
  'order_id': instance.orderId,
  'client_id': instance.clientId,
  'request_id': instance.requestId,
  'payment_type': instance.paymentType,
  'amount': instance.amount,
  'currency': instance.currency,
  'payment_method': instance.paymentMethod,
};

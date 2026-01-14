// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentCreate _$PaymentCreateFromJson(Map<String, dynamic> json) =>
    _PaymentCreate(
      id: json['id'] as String,
      orderId: json['order_id'] as String,
      clientId: json['client_id'] as String,
      paymentType: json['payment_type'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      paymentMethod: json['payment_method'] as String,
      gateway: json['gateway'] as String,
      status: json['status'] as String,
      transactionId: json['transaction_id'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$PaymentCreateToJson(_PaymentCreate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'client_id': instance.clientId,
      'payment_type': instance.paymentType,
      'amount': instance.amount,
      'currency': instance.currency,
      'payment_method': instance.paymentMethod,
      'gateway': instance.gateway,
      'status': instance.status,
      'transaction_id': instance.transactionId,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

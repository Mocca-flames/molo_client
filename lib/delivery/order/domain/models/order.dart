import 'package:freezed_annotation/freezed_annotation.dart';
import '../convert_string.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@freezed
sealed class Order with _$Order {
  const factory Order({
    required String id,
    @JsonKey(name: 'client_id') required String clientId,
    @JsonKey(name: 'driver_id') String? driverId,
    @JsonKey(name: 'order_type') required String orderType,
    required String status,
    @JsonKey(name: 'pickup_address') required String pickupAddress,
    @JsonKey(name: 'pickup_latitude') required String pickupLatitude,
    @JsonKey(name: 'pickup_longitude') required String pickupLongitude,
    @JsonKey(name: 'dropoff_address') required String dropoffAddress,
    @JsonKey(name: 'dropoff_latitude') required String dropoffLatitude,
    @JsonKey(name: 'dropoff_longitude') required String dropoffLongitude,
    @StringToDoubleConverter() double? price,
    @JsonKey(name: 'distance_km') @StringToDoubleConverter() double? distanceKm,
    @JsonKey(name: 'special_instructions') String? specialInstructions,
    @JsonKey(name: 'created_at')
    @StringToDateTimeConverter()
    DateTime? createdAt,
    @JsonKey(name: 'payment_status') required String paymentStatus,
    @JsonKey(name: 'total_paid') @StringToDoubleConverter() double? totalPaid,
    @JsonKey(name: 'total_refunded')
    @StringToDoubleConverter()
    double? totalRefunded,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

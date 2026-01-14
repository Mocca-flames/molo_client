import 'package:freezed_annotation/freezed_annotation.dart';
import 'service_type.dart';

part 'order_request.freezed.dart';
part 'order_request.g.dart';

@freezed
sealed class OrderRequest with _$OrderRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory OrderRequest({
    required ServiceType orderType,
    required String pickupAddress,
    required String pickupLatitude,
    required String pickupLongitude,
    required String dropoffAddress,
    required String dropoffLatitude,
    required String dropoffLongitude,
    String? distanceKm,
    String? specialInstructions,
    String? clientId,

    // Patient Transport specific
    String? patientDetails,
    String? medicalItems,
    String? mobilityNeeds, // ← CHANGED: Was List<String>?, now String?

    // Parcel Delivery specific
    String? packageSize,
    String? recipientContact,

    // Ride Hailing specific
    int? passengerCount,
    String? vehicleType,

    // General
    String? deliveryTimePreference,
  }) = _OrderRequest;
  
  factory OrderRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderRequestFromJson(json);
}
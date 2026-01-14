import 'package:json_annotation/json_annotation.dart';

enum ServiceType {
  @JsonValue('patient_transport')
  patientTransport,
  @JsonValue('parcel_delivery')
  parcelDelivery,
  @JsonValue('food_delivery')
  foodDelivery,
  @JsonValue('ride_hailing')
  rideHailing;

  String get toJson {
    switch (this) {
      case ServiceType.patientTransport:
        return 'patient_transport';
      case ServiceType.parcelDelivery:
        return 'parcel_delivery';
      case ServiceType.foodDelivery:
        return 'food_delivery';
      case ServiceType.rideHailing:
        return 'ride_hailing';
    }
  }
}

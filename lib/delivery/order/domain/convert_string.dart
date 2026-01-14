// convert_string.dart
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:molo_client/delivery/order/domain/models/service_type.dart';

class ServiceTypeConverter implements JsonConverter<ServiceType, String> {
  const ServiceTypeConverter();

  @override
  ServiceType fromJson(String json) => ServiceType.values.byName(json);

  @override
  String toJson(ServiceType object) => object.name;
}

class StringToDoubleConverter implements JsonConverter<double?, dynamic> {
  const StringToDoubleConverter();

  @override
  double? fromJson(dynamic value) {
    

    if (value == null) {
      return null;
    }

    if (value is double) {
      return value;
    }

    if (value is int) {
      return value.toDouble();
    }

    if (value is String) {
      final parsed = double.tryParse(value);
      return parsed;
    }
    return null;
  }

  @override
  dynamic toJson(double? value) {
    return value?.toString();
  }
}

class StringToDateTimeConverter implements JsonConverter<DateTime?, dynamic> {
  const StringToDateTimeConverter();

  @override
  DateTime? fromJson(dynamic value) {


    if (value == null) {
      return null;
    }

    if (value is DateTime) {
      return value;
    }

    if (value is String) {
      final parsed = DateTime.tryParse(value);
      return parsed;
    }
    return null;
  }

  @override
  String? toJson(DateTime? value) {
    return value?.toIso8601String();
  }
}

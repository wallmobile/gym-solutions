// To parse this JSON data, do
//
//     final customerWeightListModel = customerWeightListModelFromJson(jsonString);

import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';

CustomerWeightListModel customerWeightListModelFromJson(String str) => CustomerWeightListModel.fromJson(json.decode(str));

String customerWeightListModelToJson(CustomerWeightListModel data) => json.encode(data.toJson());

class CustomerWeightListModel {
  final String totalCount;
  final List<ClientMeasurement> clientMeasurements;
  final String targetWeight;
  final String errorMessage = '';

  CustomerWeightListModel({
    required this.totalCount,
    required this.clientMeasurements,
    required this.targetWeight,
  });

  factory CustomerWeightListModel.fromJson(Map<String, dynamic> json) => CustomerWeightListModel(
    totalCount: json["TotalCount"] ?? '',
    clientMeasurements: json["ClientMeasurements"] == null ? [] : List<ClientMeasurement>.from(json["ClientMeasurements"]!.map((x) => ClientMeasurement.fromJson(x))),
    targetWeight: json["TargetWeightKg"] ?? '',
  );


  Map<String, dynamic> toJson() => {
    "TotalCount": totalCount,
    "ClientMeasurements": List<ClientMeasurement>.from(clientMeasurements.map((x) => x.toJson())),
    "TargetWeightKg": targetWeight,
  };

  String get targetWeightFormatted{
    if(targetWeight.isNotEmpty){
      double t = double.tryParse(targetWeight.replaceAll(',', '')) ?? 0.0;
      return t.toStringAsFixed(2);
    }
    return '0.0';
  }

  double get maxValue {
    if(clientMeasurements.isNotEmpty) {
      return (clientMeasurements.map((e) => e.weight).reduce((value, element) => value > element ? value : element).roundToDouble()) + 30;
    }
    return 200;
  }

  double get minValue {
    return 0;
  }

  double get interval {
    return (maxValue / 5).roundToDouble();
  }

  String get average{
    double d = 0.0;
    if (clientMeasurements.isNotEmpty) {
      d = clientMeasurements.fold(0, (sum, element) => sum + element.weight);
      d = d / clientMeasurements.length;
    }
    return d.toStringAsFixed(2);
  }
}

class ClientMeasurement {
  final String weightKg;
  final String recordDate;
  final String measurementId;

  ClientMeasurement({
    required this.weightKg,
    required this.recordDate,
    required this.measurementId,
  });

  factory ClientMeasurement.fromJson(Map<String, dynamic> json) => ClientMeasurement(
    weightKg: json["WeightKG"] ?? "",
    recordDate: json["RecordDate"] ?? '',
    measurementId: json["MeasurementId"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "WeightKG": weightKg,
    "RecordDate": recordDate,
    "MeasurementId": measurementId,
  };

  String get date {
    try {
      if (recordDate.isNotEmpty) {
        final d = DateTime.parse(recordDate);
        String s = DateFormat('dd/MM').format(d);
        return s;
      }
      return "-/${DateTime.now().day}";
    } catch (_) {
      return "-/${DateTime.now().day}";
    }
  }

  String get dateWithMont {
    try {
      if (recordDate.isNotEmpty) {
        final d = DateTime.parse(recordDate);
        String s = DateFormat('MMM dd yyyy').format(d);
        return s;
      }
      return "-/${DateTime.now().day}";
    } catch (_) {
      return "-/${DateTime.now().day}";
    }
  }

  double get weight{
    return double.tryParse(weightKg.replaceAll(',', '')) ??0.0;
  }
}

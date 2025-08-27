import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';

ClientMeasurementsGraphModel clientMeasurementsGraphModelFromJson(String str) => ClientMeasurementsGraphModel.fromJson(json.decode(str));
String clientMeasurementsGraphModelToJson(ClientMeasurementsGraphModel data) => json.encode(data.toJson());

class ClientMeasurementsGraphModel {
  List<MeasurementGraphs>? measurementGraphs;

  ClientMeasurementsGraphModel({this.measurementGraphs});

  ClientMeasurementsGraphModel.fromJson(Map<String, dynamic> json) {
    if (json['MeasurementGraphs'] != null) {
      measurementGraphs = <MeasurementGraphs>[];
      json['MeasurementGraphs'].forEach((v) {
        measurementGraphs!.add(MeasurementGraphs.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (measurementGraphs != null) {
      data['MeasurementGraphs'] =
          measurementGraphs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MeasurementGraphs {
  String? name;
  List<GraphValues>? graphValues;
  String? id;

  MeasurementGraphs({this.name, this.graphValues, this.id});

  MeasurementGraphs.fromJson(Map<String, dynamic> json) {
    name = json['Name'];
    if (json['GraphValues'] != null) {
      graphValues = <GraphValues>[];
      json['GraphValues'].forEach((v) {
        graphValues!.add(GraphValues.fromJson(v));
      });
    }
    id = json['Id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Name'] = name;
    if (graphValues != null) {
      data['GraphValues'] = graphValues!.map((v) => v.toJson()).toList();
    }
    data['Id'] = id;
    return data;
  }

  double get maxValue {
    if(  graphValues != null && graphValues!.isNotEmpty) {
      return (graphValues!.map((e) => e.value).reduce((value, element) => value > element ? value : element).roundToDouble()) + 30;
    }
    return 200;
  }

  double get minValue {
    return 0;
  }

  double get interval {
    return (maxValue / 5).roundToDouble();
  }

  String get average {
    double d = 0.0;
    if (graphValues != null && graphValues!.isNotEmpty) {
      d = graphValues!.fold(0, (sum, element) => sum + element.value);
      d = d / graphValues!.length;
    }
    return d.toStringAsFixed(2);
  }
}

class GraphValues {
  final String measurementId;
  final int value;
  final String recordDate;

  GraphValues({
    required this.measurementId,
    required this.value,
    required this.recordDate,
  });

  factory GraphValues.fromJson(Map<String, dynamic> json) => GraphValues(
    measurementId: json['MeasurementId'] ?? '',
    value: json['Value'] ?? 0,
    recordDate: json['RecordDate'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'MeasurementId': measurementId,
    'Value': value,
    'RecordDate': recordDate,
  };

  String get date {
    try {
      if ( recordDate.isNotEmpty) {
        final d = DateFormat("dd/MM/yy").parse(recordDate);
        String s = DateFormat('dd/MM').format(d);
        return s;
      }
      return "-/${DateTime.now().day}";
    } catch (_) {
      return "-/${DateTime.now().day}";
    }
  }
}

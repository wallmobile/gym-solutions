// To parse this JSON data, do
//
//     final glucoseGraph = glucoseGraphFromJson(jsonString);

import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:strong_kiddo/utils/app_string.dart';

GlucoseGraph glucoseGraphFromJson(String str) => GlucoseGraph.fromJson(json.decode(str));

String glucoseGraphToJson(GlucoseGraph data) => json.encode(data.toJson());

class GlucoseGraph {
  List<GraphValue> graphValues;
  String name;

  GlucoseGraph({
    required this.graphValues,
    required this.name,
  });

  factory GlucoseGraph.fromJson(Map<String, dynamic> json) => GlucoseGraph(
        graphValues: json.containsKey("GraphValues") ? List<GraphValue>.from(json["GraphValues"].map((x) => GraphValue.fromJson(x))) : [],
        name: json["Name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "GraphValues": List<dynamic>.from(graphValues.map((x) => x.toJson())),
        "Name": name,
      };

  double get maxValue {
    if (graphValues.isNotEmpty) {
      return (graphValues.map((e) => e.glucoseValue).reduce((value, element) => value > element ? value : element).roundToDouble()) + 100;
    }
    return 100;
  }

  double get minValue {
    return 0;
  }

  double get interval {
    return (maxValue / 5).roundToDouble();
  }

  int get length {
    final d = graphValues.where((element) => element.value.isNotEmpty).length;
    if (d > 0) {
      return d;
    } else {
      return 1;
    }
  }

  String get average {
    double d = 0.0;
    if (graphValues.isNotEmpty) {
      d = graphValues.fold(0, (sum, element) => sum + element.glucoseValue);
      d = d / length;
    }
    return d.toStringAsFixed(2);
  }

  String get image {
    switch (name.split(' ').join('_').toLowerCase()) {
      case "fbs_fasting_blood_sugar":
        return AppString.appleSvg;
      case "pre_breakfast":
        return AppString.preBreakfastSvg;
      case "post_breakfast":
        return AppString.postBreakfastSvg;
      case "pre_lunch":
        return AppString.preLunchSvg;
      case "post_lunch":
        return AppString.postLunchSvg;
      case "pre_dinner":
        return AppString.preDinnerSvg;
      case "post_dinner":
        return AppString.postDinnerSvg;
      case "rbs_random_blood_sugar":
        return AppString.rbsSugarSvg;
    }
    return AppString.appleSvg;
  }
}

class GraphValue {
  String value;
  String recordDate;

  GraphValue({
    required this.value,
    required this.recordDate,
  });

  factory GraphValue.fromJson(Map<String, dynamic> json) => GraphValue(
        value: json["Value"] ?? "",
        recordDate: json["Record Date"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "Value": value,
        "Record Date": recordDate,
      };

  double get glucoseValue {
    try {
      if (value.isNotEmpty) {
        final c = double.tryParse(value) ?? 0.0;
        return double.parse(c.toStringAsFixed(2));
      }
      return 0.0;
    } catch (_) {
      return 0.0;
    }
  }

  String get date {
    try {
      if (recordDate.isNotEmpty) {
        final d = DateTime.parse(recordDate);
        String s = DateFormat('E dd').format(d);
        return "${s.split(' ').first}\n${s.split(' ').last}";
      }
      return "-/${DateTime.now().day}";
    } catch (_) {
      return "-/${DateTime.now().day}";
    }
  }
}

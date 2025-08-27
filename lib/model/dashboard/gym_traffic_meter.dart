// To parse this JSON data, do
//
//     final gymTrafficMeter = gymTrafficMeterFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/material.dart';

GymTrafficMeter gymTrafficMeterFromJson(String str) => GymTrafficMeter.fromJson(json.decode(str));

String gymTrafficMeterToJson(GymTrafficMeter data) => json.encode(data.toJson());

class GymTrafficMeter {
  String totalCheckins;
  String totalFemaleCheckins;
  String totalOtherCheckins;
  String totalMaleCheckins;
  String gymMeterPercent;
  List<int> listGymMeter;
  String timeNow;

  GymTrafficMeter({
    required this.totalCheckins,
    required this.totalFemaleCheckins,
    required this.totalOtherCheckins,
    required this.totalMaleCheckins,
    required this.gymMeterPercent,
    required this.listGymMeter,
    required this.timeNow,
  });

  factory GymTrafficMeter.fromJson(Map<String, dynamic> json) => GymTrafficMeter(
        totalCheckins: json["TotalCheckins"] ?? "",
        totalFemaleCheckins: json["TotalFemaleCheckins"] ?? "",
        totalOtherCheckins: json["TotalOtherCheckins"] ?? "",
        totalMaleCheckins: json["TotalMaleCheckins"] ?? "",
        gymMeterPercent: json["GymMeterPercent"] ?? "",
        listGymMeter: json.containsKey("ListGymMeter") ? List<int>.from(json["ListGymMeter"].map((x) => x)) : [],
        timeNow: json["TimeNow"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "TotalCheckins": totalCheckins,
        "TotalFemaleCheckins": totalFemaleCheckins,
        "TotalOtherCheckins": totalOtherCheckins,
        "TotalMaleCheckins": totalMaleCheckins,
        "GymMeterPercent": gymMeterPercent,
        "ListGymMeter": List<dynamic>.from(listGymMeter.map((x) => x)),
        "TimeNow": timeNow,
      };
}

GymTrafficMeterStats gymTrafficMeterStatsFromJson(String str) => GymTrafficMeterStats.fromJson(json.decode(str));

String gymTrafficMeterStatsToJson(GymTrafficMeterStats data) => json.encode(data.toJson());

class GymTrafficMeterStats {
  List<Traffic> traffic;
  List<dynamic> liveSessions;

  GymTrafficMeterStats({
    required this.traffic,
    required this.liveSessions,
  });

  factory GymTrafficMeterStats.fromJson(Map<String, dynamic> json) => GymTrafficMeterStats(
        traffic: json.containsKey('Traffic') ? List<Traffic>.from(json["Traffic"].map((x) => Traffic.fromJson(x))) : [],
        liveSessions: json.containsKey("LiveSessions") ? List<dynamic>.from(json["LiveSessions"].map((x) => x)) : [],
      );

  Map<String, dynamic> toJson() => {
        "Traffic": List<dynamic>.from(traffic.map((x) => x.toJson())),
        "LiveSessions": List<dynamic>.from(liveSessions.map((x) => x)),
      };
}

class Traffic {
  List<MeterDatum> meterData;
  String session;

  Traffic({
    required this.meterData,
    required this.session,
  });

  factory Traffic.fromJson(Map<String, dynamic> json) => Traffic(
        meterData: List<MeterDatum>.from(json["MeterData"].map((x) => MeterDatum.fromJson(x))),
        session: json["Session"],
      );

  Map<String, dynamic> toJson() => {
        "MeterData": List<dynamic>.from(meterData.map((x) => x.toJson())),
        "Session": session,
      };

  double get maxValue {
    return (meterData.map((e) => e.totalCheckIns).reduce((value, element) => value > element ? value : element).roundToDouble());
  }

  double get minValue {
    return 0;
  }

  double get interval {
    return (maxValue / 5).roundToDouble().clamp(1, 10);
  }

}

class MeterDatum {
  String others;
  String day;
  String totalCheckins;
  String females;
  String males;

  MeterDatum({
    required this.others,
    required this.day,
    required this.totalCheckins,
    required this.females,
    required this.males,
  });

  factory MeterDatum.fromJson(Map<String, dynamic> json) => MeterDatum(
        others: json["Others"] ?? "",
        day: json["Day"] ?? "",
        totalCheckins: json["TotalCheckins"] ?? "",
        females: json["Females"] ?? "",
        males: json["Males"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "Others": others,
        "Day": day,
        "TotalCheckins": totalCheckins,
        "Females": females,
        "Males": males,
      };

  int get totalCheckIns {
    return int.tryParse(totalCheckins) ?? 0;
  }

  Color get color {
    switch (day.toLowerCase()) {
      case 'mon':
        return Colors.blue;
      case 'tue':
        return Colors.green;
      case 'wed':
        return Colors.purpleAccent;
      case 'thu':
        return Colors.yellow;
      case 'fri':
        return Colors.pink;
      case 'sat':
        return Colors.lightBlueAccent;
      case 'sun':
        return Colors.orange;
    }
    return Colors.blue;
  }
}

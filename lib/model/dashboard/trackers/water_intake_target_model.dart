// To parse this JSON data, do
//
//     final waterInTakeTargetModel = waterInTakeTargetModelFromJson(jsonString);

import 'dart:convert';

WaterInTakeTargetModel waterInTakeTargetModelFromJson(String str) => WaterInTakeTargetModel.fromJson(json.decode(str));

String waterInTakeTargetModelToJson(WaterInTakeTargetModel data) => json.encode(data.toJson());

class WaterInTakeTargetModel {
  List<Analysis>? analysis;
  String? waterTarget;
  String? currentConsumption;
  String? averageConsumption;

  WaterInTakeTargetModel({
    this.analysis,
    this.waterTarget,
    this.currentConsumption,
    this.averageConsumption,
  });

  factory WaterInTakeTargetModel.fromJson(Map<String, dynamic> json) => WaterInTakeTargetModel(
    analysis: json["Analysis"] == null ? [] : List<Analysis>.from(json["Analysis"]!.map((x) => Analysis.fromJson(x))),
    waterTarget: json["WaterTarget"],
    currentConsumption: json["CurrentConsumption"],
    averageConsumption: json["AverageConsumption"],
  );

  Map<String, dynamic> toJson() => {
    "Analysis": analysis == null ? [] : List<dynamic>.from(analysis!.map((x) => x.toJson())),
    "WaterTarget": waterTarget,
    "CurrentConsumption": currentConsumption,
    "AverageConsumption": averageConsumption,
  };
}

class Analysis {
  String? date;
  String? totalConsumption;

  Analysis({
    this.date,
    this.totalConsumption,
  });

  factory Analysis.fromJson(Map<String, dynamic> json) => Analysis(
    date: json["Date"],
    totalConsumption: json["TotalConsumption"],
  );

  Map<String, dynamic> toJson() => {
    "Date": date,
    "TotalConsumption": totalConsumption,
  };
}

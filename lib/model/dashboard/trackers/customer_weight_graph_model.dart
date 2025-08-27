// To parse this JSON data, do
//
//     final customerWeightGraphModel = customerWeightGraphModelFromJson(jsonString);

import 'dart:convert';

CustomerWeightGraphModel customerWeightGraphModelFromJson(String str) => CustomerWeightGraphModel.fromJson(json.decode(str));

String customerWeightGraphModelToJson(CustomerWeightGraphModel data) => json.encode(data.toJson());

class CustomerWeightGraphModel {
  List<WeightGraph>? weightGraph;
  String? targetWeightKg;

  CustomerWeightGraphModel({
    this.weightGraph,
    this.targetWeightKg,
  });

  factory CustomerWeightGraphModel.fromJson(Map<String, dynamic> json) => CustomerWeightGraphModel(
    weightGraph: json["WeightGraph"] == null ? [] : List<WeightGraph>.from(json["WeightGraph"]!.map((x) => WeightGraph.fromJson(x))),
    targetWeightKg: json["TargetWeightKg"],
  );

  Map<String, dynamic> toJson() => {
    "WeightGraph": weightGraph == null ? [] : List<dynamic>.from(weightGraph!.map((x) => x.toJson())),
    "TargetWeightKg": targetWeightKg,
  };
}

class WeightGraph {
  int? weightKg;

  WeightGraph({
    this.weightKg,
  });

  factory WeightGraph.fromJson(Map<String, dynamic> json) => WeightGraph(
    weightKg: json["WeightKG"],
  );

  Map<String, dynamic> toJson() => {
    "WeightKG": weightKg,
  };
}

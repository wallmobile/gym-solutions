
import 'dart:convert';

WorkoutAnalysis workoutAnalysisFromJson(String str) => WorkoutAnalysis.fromJson(json.decode(str));

String workoutAnalysisToJson(WorkoutAnalysis data) => json.encode(data.toJson());

class WorkoutAnalysis {
  List<BodyPartSession> bodyPartSession;

  WorkoutAnalysis({
    required this.bodyPartSession,
  });

  factory WorkoutAnalysis.fromJson(Map<String, dynamic> json) => WorkoutAnalysis(
    bodyPartSession: List<BodyPartSession>.from(json["BodyPartSession"].map((x) => BodyPartSession.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "BodyPartSession": List<dynamic>.from(bodyPartSession.map((x) => x.toJson())),
  };

  int get totalCustomerSessions{
    final val = bodyPartSession.fold(0, (previousValue, element) => previousValue + element.customerSessions.toInt());
    return val.toInt();
  }

}

class BodyPartSession {
  num totalReps;
  num totalSets;
  String bodyPartName;
  num totalVolume;
  String bodyPartId;
  num customerSessions;
  bool isSelected;

  BodyPartSession({
    required this.totalReps,
    required this.totalSets,
    required this.bodyPartName,
    required this.totalVolume,
    required this.bodyPartId,
    required this.customerSessions,
    this.isSelected = false,
  });

  factory BodyPartSession.fromJson(Map<String, dynamic> json) => BodyPartSession(
    totalReps: json["TotalReps"]??"0",
    totalSets: json["TotalSets"]??"0",
    bodyPartName: json["BodyPartName"]??"0",
    totalVolume: json["TotalVolume"]??"0",
    bodyPartId: json["BodyPartId"]??"0",
    customerSessions: json["CustomerSessions"]??"0",
  );

  Map<String, dynamic> toJson() => {
    "TotalReps": totalReps,
    "TotalSets": totalSets,
    "BodyPartName": bodyPartName,
    "TotalVolume": totalVolume,
    "BodyPartId": bodyPartId,
    "CustomerSessions": customerSessions,
  };

}

import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';

VolumeGraphAnalysis volumeGraphAnalysisFromJson(String str) => VolumeGraphAnalysis.fromJson(json.decode(str));

String volumeGraphAnalysisToJson(VolumeGraphAnalysis data) => json.encode(data.toJson());

class VolumeGraphAnalysis {
  List<VolumeGraph> volumeGraphs;
  String recordDateStart;
  String recordDateEnd;
  String totalCount;

  VolumeGraphAnalysis({
    required this.volumeGraphs,
    required this.recordDateStart,
    required this.recordDateEnd,
    required this.totalCount,
  });

  factory VolumeGraphAnalysis.fromJson(Map<String, dynamic> json) => VolumeGraphAnalysis(
    volumeGraphs: List<VolumeGraph>.from(json["VolumeGraphs"].map((x) => VolumeGraph.fromJson(x))),
    recordDateStart: json["record_date_start"] ?? "",
    recordDateEnd: json["record_date_end"] ?? '',
    totalCount: json["TotalCount"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "VolumeGraphs": List<dynamic>.from(volumeGraphs.map((x) => x.toJson())),
    "record_date_start": recordDateStart,
    "record_date_end": recordDateEnd,
    "TotalCount": totalCount,
  };
}

class VolumeGraph {
  int exerciseId;
  String isBodyWeight;
  String name;
  List<VolumeGraphValue> volumeGraphValues;
  String pr;

  VolumeGraph({
    required this.exerciseId,
    required this.isBodyWeight,
    required this.name,
    required this.volumeGraphValues,
    required this.pr,
  });

  factory VolumeGraph.fromJson(Map<String, dynamic> json) => VolumeGraph(
    exerciseId: json["ExerciseId"] ?? "",
    isBodyWeight: json["IsBodyWeight"] ?? "",
    name: json["Name"],
    volumeGraphValues: List<VolumeGraphValue>.from(json["VolumeGraphValues"].map((x) => VolumeGraphValue.fromJson(x))),
    pr: json["PR"],
  );

  Map<String, dynamic> toJson() => {
    "ExerciseId": exerciseId,
    "IsBodyWeight": isBodyWeight,
    "Name": name,
    "VolumeGraphValues": List<dynamic>.from(volumeGraphValues.map((x) => x.toJson())),
    "PR": pr,
  };


  double get maxValue {
    if(volumeGraphValues.isNotEmpty) {
      return  (volumeGraphValues.map((e) => e.value).reduce((value, element) => value > element ? value : element).roundToDouble()) + 6;
    }
    return 30;
  }

  double get minValue {
    var m = 0.0;
    volumeGraphValues.forEach((element) {
      if(element.value >0){
        m = 0.0;
      }else{
        m = -1.0;
      }
    },);
    return  m;
  }
  String get averageCalories {
    double d = 0.0;
    if(volumeGraphValues.isNotEmpty){
      d = volumeGraphValues.fold(0, (sum, element) => sum + element.reps);
      d = d / volumeGraphValuesLength;
    }
    return d.toStringAsFixed(2);
  }

  int get volumeGraphValuesLength {
    final d = volumeGraphValues.where((element) => element.reps != 0,).length;
    if(d > 0){
      return d;
    }else{
      return 1;
    }
  }
}

class VolumeGraphValue {
  String volumeId;
  int reps;
  num value;
  String recordDate;
  String exerciseName;

  VolumeGraphValue({
    required this.volumeId,
    required this.reps,
    required this.value,
    required this.recordDate,
    required this.exerciseName,
  });

  factory VolumeGraphValue.fromJson(Map<String, dynamic> json) => VolumeGraphValue(
    volumeId: json["VolumeId"] ?? "",
    reps: json["Reps"] ?? '',
    value: json["Value"] ?? '',
    recordDate: json["RecordDate"] ?? "",
    exerciseName: json["ExerciseName"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "VolumeId": volumeId,
    "Reps": reps,
    "Value": value,
    "RecordDate": recordDate,
    "ExerciseName": exerciseName,
  };

  String get date {
    try {
      if (recordDate.isNotEmpty) {
        final d = DateFormat("d/M/yyyy").parse(recordDate);
        String s = DateFormat('E dd').format(d);
        return "${s.split(' ').first}\n${s.split(' ').last}";
      }
      return "-/${DateTime.now().day}";
    } catch (_) {
      return "-/${DateTime.now().day}";
    }
  }
}

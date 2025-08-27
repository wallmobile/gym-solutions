// To parse this JSON data, do
//
//     final fitnessCenterTrainerProfileModel = fitnessCenterTrainerProfileModelFromJson(jsonString);

import 'dart:convert';

FitnessGoalLevel fitnessGoalLevelFromJson(String str) => FitnessGoalLevel.fromJson(json.decode(str));

String fitnessGoalLevelToJson(FitnessGoalLevel data) => json.encode(data.toJson());

class FitnessGoalLevel {
  List<WorkoutGoals>? workoutGoals;
  List<WorkoutLevels>? workoutLevels;

  FitnessGoalLevel({this.workoutGoals, this.workoutLevels});

  FitnessGoalLevel.fromJson(Map<String, dynamic> json) {
    if (json['WorkoutGoals'] != null) {
      workoutGoals = <WorkoutGoals>[];
      json['WorkoutGoals'].forEach((v) {
        workoutGoals!.add(WorkoutGoals.fromJson(v));
      });
    }
    if (json['WorkoutLevels'] != null) {
      workoutLevels = <WorkoutLevels>[];
      json['WorkoutLevels'].forEach((v) {
        workoutLevels!.add(WorkoutLevels.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (workoutGoals != null) {
      data['WorkoutGoals'] = workoutGoals!.map((v) => v.toJson()).toList();
    }
    if (workoutLevels != null) {
      data['WorkoutLevels'] =
          workoutLevels!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WorkoutGoals {
  String? assignCount;
  String? isSelf;
  String? workoutGoalName;
  String? workoutGoalId;

  WorkoutGoals(
      {this.assignCount,
        this.isSelf,
        this.workoutGoalName,
        this.workoutGoalId});

  WorkoutGoals.fromJson(Map<String, dynamic> json) {
    assignCount = json['AssignCount'];
    isSelf = json['IsSelf'];
    workoutGoalName = json['WorkoutGoalName'];
    workoutGoalId = json['WorkoutGoalId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AssignCount'] = assignCount;
    data['IsSelf'] = isSelf;
    data['WorkoutGoalName'] = workoutGoalName;
    data['WorkoutGoalId'] = workoutGoalId;
    return data;
  }
}

class WorkoutLevels {
  String? workoutLevelId;
  String? assignCount;
  String? workoutLevelName;
  String? isSelf;

  WorkoutLevels(
      {this.workoutLevelId,
        this.assignCount,
        this.workoutLevelName,
        this.isSelf
      });

  WorkoutLevels.fromJson(Map<String, dynamic> json) {
    workoutLevelId = json['WorkoutLevelId'];
    assignCount = json['AssignCount'];
    workoutLevelName = json['WorkoutLevelName'];
    isSelf = json['IsSelf'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['WorkoutLevelId'] = workoutLevelId;
    data['AssignCount'] = assignCount;
    data['WorkoutLevelName'] = workoutLevelName;
    data['IsSelf'] = isSelf;
    return data;
  }
}

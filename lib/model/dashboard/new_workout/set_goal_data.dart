// To parse this JSON data, do
//
//     final setGoalData = setGoalDataFromJson(jsonString);

import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:strong_kiddo/utils/app_string.dart';

SetGoalData setGoalDataFromJson(String str) => SetGoalData.fromJson(json.decode(str));

String setGoalDataToJson(SetGoalData data) => json.encode(data.toJson());

class SetGoalData {
  String minWorkoutSessions;
  String calBurnedEachWorkout;
  String goalEndDate;
  String workoutDaysCount;
  String goalStartDate;
  String goalAchieveDays;
  String workoutCompletedDaysCount;
  String targetWeightInKG;
  String calorieConsumptionTarget;
  String fitnessGoal;

  SetGoalData({
    required this.minWorkoutSessions,
    required this.calBurnedEachWorkout,
    required this.goalEndDate,
    required this.workoutDaysCount,
    required this.goalStartDate,
    required this.goalAchieveDays,
    required this.workoutCompletedDaysCount,
    required this.targetWeightInKG,
    required this.calorieConsumptionTarget,
    required this.fitnessGoal,
  });

  factory SetGoalData.fromJson(Map<String, dynamic> json) => SetGoalData(
        minWorkoutSessions: json["MinWorkoutSessions"] ?? '0',
        calBurnedEachWorkout: json["CalBurnedEachWorkout"] ?? '0',
        goalEndDate: json["GoalEndDate"] ?? '',
        workoutDaysCount: json["WorkoutDaysCount"] ?? '0',
        goalStartDate: json["GoalStartDate"] ?? '',
        goalAchieveDays: json["GoalAchieveDays"] ?? '0',
        workoutCompletedDaysCount: json["WorkoutCompletedDaysCount"] ?? '0',
        targetWeightInKG: json["TargetWeightInKG"] ?? '0',
        calorieConsumptionTarget: json["CalorieConsumptionTarget"] ?? '0',
        fitnessGoal: json["FitnessGoal"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "MinWorkoutSessions": minWorkoutSessions,
        "CalBurnedEachWorkout": calBurnedEachWorkout,
        "GoalEndDate": goalEndDate,
        "WorkoutDaysCount": workoutDaysCount,
        "GoalStartDate": goalStartDate,
        "GoalAchieveDays": goalAchieveDays,
        "WorkoutCompletedDaysCount": workoutCompletedDaysCount,
        "TargetWeightInKG": targetWeightInKG,
        "CalorieConsumptionTarget": calorieConsumptionTarget,
        "FitnessGoal": fitnessGoal,
      };

  String get startDateFormatted {
    try {
      if (goalStartDate.isNotEmpty) {
        DateTime parsedDate = DateFormat("yyyy-MM-dd").parse(goalStartDate);
        return DateFormat("dd MMM yyyy").format(parsedDate);
      }
      return '';
    } catch (_) {
      return '';
    }
  }

  String get endDateFormatted {
    try {
      if (goalEndDate.isNotEmpty) {
        DateTime parsedDate = DateFormat("yyyy-MM-dd").parse(goalEndDate);
        return DateFormat("dd MMM yyyy").format(parsedDate);
      }
      return '';
    } catch (_) {
      return '';
    }
  }

  String get fitnessGoalFormatted {
    try {
      switch (fitnessGoal.toUpperCase()) {
        case 'WEIGHTGAIN':
          return AppString.weightMuscleGain;
        case 'WEIGHTLOSS':
          return AppString.weightLoss;
        case 'WEIGHTMAINTENANCE':
          return AppString.weightMaintenance;
      }
      return '';
    } catch (_) {
      return '';
    }
  }

  int get completePercentage {
    double d = 0.0;
    if (workoutCompletedDaysCount.isNotEmpty && goalAchieveDays != "0" && goalAchieveDays.isNotEmpty) {
      final w = double.tryParse(workoutCompletedDaysCount) ?? 1.0;
      final g = double.tryParse(goalAchieveDays) ?? 1.0;
      d = (w / g) * 100;
    }
    return d.round();
  }

  double get completeValue {
    double d = 0.0;
    if (workoutCompletedDaysCount.isNotEmpty && goalAchieveDays != "0" && goalAchieveDays.isNotEmpty) {
      final w = double.tryParse(workoutCompletedDaysCount) ?? 0.0;
      final g = double.tryParse(goalAchieveDays) ?? 1.0;
      d = w / g;
    }
    return d / 10;
  }
}

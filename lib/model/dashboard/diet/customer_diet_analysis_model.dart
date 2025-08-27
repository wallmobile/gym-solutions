import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:strong_kiddo/utils/app_string.dart';


CustomerDietAnalysis customerDietAnalysisFromJson(String str) => CustomerDietAnalysis.fromJson(json.decode(str));

String customerDietAnalysisToJson(CustomerDietAnalysis data) => json.encode(data.toJson());

class CustomerDietAnalysis {
  String? avgCaloriesPerDay;
  String? noOfDaysRemained;
  String? customerWeeklyWeightTarget;
  String? dailyTargetCalories;
  List<DailyCaloriesIntake> dailyCaloriesIntake;
  String? mealsLogged;
  String? goalEndDate;
  String? caloriesConsumed;
  List<CaloriesBreakdown> caloriesBreakdown;
  String? daysMissed;
  String? customerGoal;
  String? daysLogged;

  CustomerDietAnalysis({
    this.avgCaloriesPerDay,
    this.customerWeeklyWeightTarget,
    this.dailyTargetCalories,
    required this.dailyCaloriesIntake,
    this.mealsLogged,
    this.goalEndDate,
    this.caloriesConsumed,
    required this.caloriesBreakdown,
    this.daysMissed,
    this.customerGoal,
    this.daysLogged,
    this.noOfDaysRemained = '',
  });

  factory CustomerDietAnalysis.fromJson(Map<String, dynamic> json) => CustomerDietAnalysis(
        avgCaloriesPerDay: json["AvgCaloriesPerDay"],
        noOfDaysRemained: json["NoOfDaysRemained"] ?? '',
        customerWeeklyWeightTarget: json["CustomerWeeklyWeightTarget"],
        dailyTargetCalories: json["DailyTargetCalories"],
        dailyCaloriesIntake: List<DailyCaloriesIntake>.from(json["DailyCaloriesIntake"].map((x) => DailyCaloriesIntake.fromJson(x))),
        mealsLogged: json["MealsLogged"],
        goalEndDate: json["GoalEndDate"],
        caloriesConsumed: json["CaloriesConsumed"],
        caloriesBreakdown: List<CaloriesBreakdown>.from(json["CaloriesBreakdown"].map((x) => CaloriesBreakdown.fromJson(x))),
        daysMissed: json["DaysMissed"],
        customerGoal: json["CustomerGoal"],
        daysLogged: json["DaysLogged"],
      );

  Map<String, dynamic> toJson() => {
        "AvgCaloriesPerDay": avgCaloriesPerDay,
        "CustomerWeeklyWeightTarget": customerWeeklyWeightTarget,
        "DailyTargetCalories": dailyTargetCalories,
        "DailyCaloriesIntake": List<dynamic>.from(dailyCaloriesIntake.map((x) => x.toJson())),
        "MealsLogged": mealsLogged,
        "GoalEndDate": goalEndDate,
        "CaloriesConsumed": caloriesConsumed,
        "CaloriesBreakdown": List<dynamic>.from(caloriesBreakdown.map((x) => x.toJson())),
        "DaysMissed": daysMissed,
        "CustomerGoal": customerGoal,
        "DaysLogged": daysLogged,
        "NoOfDaysRemained": noOfDaysRemained,
      };

  String get consumeRemained {
    double c = 0.0;
    double t = 0.0;
    if (customerWeeklyWeightTarget == null || caloriesConsumed == null) {
      return '';
    }
    t = double.tryParse(customerWeeklyWeightTarget ?? '0.0') ?? 0.0;
    c = double.tryParse(caloriesConsumed!.split(',').join('')) ?? 0.0;

    String message = '';
    if (t > c) {
      String diff = (t - c).toStringAsFixed(2);
      if (diff == "0.00") {
        message = "--";
      } else {
        message = "$diff ${AppString.lessThan}";
      }
    } else {
      String diff = (c - t).toStringAsFixed(2);
      if (diff == "0.00") {
        message = "--";
      } else {
        message = "$diff ${AppString.moreThan}";
      }
    }
    return message;
  }

  bool get goalEnded {
    if (noOfDaysRemained != null && noOfDaysRemained!.isNotEmpty) {
      int d = int.parse(noOfDaysRemained!);
      return d <= 0;
    }
    return noOfDaysRemained == '0';
  }

  String get weeklyConsumeTarget{
    if(customerWeeklyWeightTarget != null && customerWeeklyWeightTarget!.isNotEmpty){
      return double.tryParse(customerWeeklyWeightTarget ?? '0.0')?.toStringAsFixed(2) ?? '0.0';
    }
    return '0.0';
  }
}

class CaloriesBreakdown {
  String value;
  String name;

  CaloriesBreakdown({
    required this.value,
    required this.name,
  });

  factory CaloriesBreakdown.fromJson(Map<String, dynamic> json) => CaloriesBreakdown(
        value: json["Value"],
        name: json["Name"],
      );

  Map<String, dynamic> toJson() => {
        "Value": value,
        "Name": name,
      };
}

class DailyCaloriesIntake {
  String dailyEarnedCalories;
  String date;

  DailyCaloriesIntake({
    required this.dailyEarnedCalories,
    required this.date,
  });

  factory DailyCaloriesIntake.fromJson(Map<String, dynamic> json) => DailyCaloriesIntake(
        dailyEarnedCalories: json["DailyEarnedCalories"],
        date: json["Date"],
      );

  Map<String, dynamic> toJson() => {
        "DailyEarnedCalories": dailyEarnedCalories,
        "Date": date,
      };

  double get calorie {
    try {
      if (dailyEarnedCalories.isNotEmpty) {
        final c = double.tryParse(dailyEarnedCalories) ?? 0.0;
        return c;
      }
      return 0.0;
    } catch (_) {
      return 0.0;
    }
  }

  String get recordDate {
    try {
      if (date.isNotEmpty) {
        final d = DateTime.parse(date);
        String s = DateFormat('E dd').format(d);
        return "${s.split(' ').first}\n${s.split(' ').last}";
      }
      return "-/${DateTime.now().day}";
    } catch (_) {
      return "-/${DateTime.now().day}";
    }
  }
}

import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:strong_kiddo/utils/app_string.dart';

ExerciseAnalysis exerciseAnalysisFromJson(String str) => ExerciseAnalysis.fromJson(json.decode(str));

String exerciseAnalysisToJson(ExerciseAnalysis data) => json.encode(data.toJson());

class ExerciseAnalysis {
  String burnedCaloies;
  String noOfDaysRemained;
  String targetCaloies;
  List<CaloiesDatum> caloiesData;
  String weeklyTotal;
  String averagePerDay;
  List<ActivityDatum> activityData;

  ExerciseAnalysis({
    required this.burnedCaloies,
    required this.noOfDaysRemained,
    required this.targetCaloies,
    required this.caloiesData,
    required this.weeklyTotal,
    required this.averagePerDay,
    required this.activityData,
  });

  factory ExerciseAnalysis.fromJson(Map<String, dynamic> json) => ExerciseAnalysis(
        burnedCaloies: json["BurnedCaloies"] ?? '',
        noOfDaysRemained: json["NoOfDaysRemained"] ?? '',
        targetCaloies: json["TargetCaloies"] ?? '',
        caloiesData: List<CaloiesDatum>.from(json["CaloiesData"].map((x) => CaloiesDatum.fromJson(x))),
        weeklyTotal: json["WeeklyTotal"] ?? "",
        averagePerDay: json["AveragePerDay"] ?? "",
        activityData: List<ActivityDatum>.from(json["ActivityData"].map((x) => ActivityDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "BurnedCaloies": burnedCaloies,
        "TargetCaloies": targetCaloies,
        "CaloiesData": List<dynamic>.from(caloiesData.map((x) => x.toJson())),
        "WeeklyTotal": weeklyTotal,
        "AveragePerDay": averagePerDay,
        "NoOfDaysRemained": noOfDaysRemained,
        "ActivityData": List<dynamic>.from(activityData.map((x) => x.toJson())),
      };

  String get averageCalories {
    double d = 0.0;
    if (caloiesData.isNotEmpty) {
      d = caloiesData.fold(0, (sum, element) => sum + element.calorie);
      d = d / caloriDataLength;
    }
    return d.toStringAsFixed(2);
  }

  String get weeklyTotalBurned {
    double d = double.tryParse(weeklyTotal.split(',').join('')) ?? 0.0;
    // if(caloiesData.isNotEmpty){
    //   d = caloiesData.fold(0, (sum, element) => sum + element.calorie);
    // }
    return d.toStringAsFixed(2);
  }

  double get maxValue {
    return (caloiesData.map((e) => e.calorie).reduce((value, element) => value > element ? value : element).roundToDouble()) + 100;
  }

  double get minValue {
    return 0;
  }

  double get interval {
    return (maxValue / 5).roundToDouble();
  }

  double get totalCaloriesBurned {
    double d = 0.0;
    d = activityData.fold(0.0, (sum, element) {
      return sum + double.parse(element.calories);
    });
    return d;
  }

  String get burnedRemained {
    double b = 0.0;
    double t = 0.0;
    b = double.tryParse(weeklyTotalBurned.split(',').join('')) ?? 0.0;
    t = double.tryParse(targetCaloies) ?? 0.0;

    String message = '';
    if (t > b) {
      String diff = (t - b).toStringAsFixed(2);
      if (diff == "0.00") {
        message = "--";
      } else {
        message = "$diff ${AppString.lessThan}";
      }
    } else {
      String diff = (b - t).toStringAsFixed(2);
      if (diff == "0.00") {
        message = "--";
      } else {
        message = "$diff ${AppString.moreThan}";
      }
    }
    return message;
  }

  int get caloriDataLength {
    final d = caloiesData
        .where(
          (element) => element.caloriePerDay.isNotEmpty,
        )
        .length;
    if (d > 0) {
      return d;
    } else {
      return 1;
    }
  }


  bool get goalEnded {
    if (noOfDaysRemained.isNotEmpty) {
      int d = int.parse(noOfDaysRemained);
      return d <= 0;
    }
    return noOfDaysRemained == '0';
  }
}

class ActivityDatum {
  String activityName;
  String caoriedburned;

  ActivityDatum({
    required this.activityName,
    required this.caoriedburned,
  });

  factory ActivityDatum.fromJson(Map<String, dynamic> json) => ActivityDatum(
        activityName: json["ActivityName"] ?? "",
        caoriedburned: json["Caoriedburned"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "ActivityName": activityName,
        "Caoriedburned": caoriedburned,
      };

  String get calories {
    double d = 0.0;
    if (caoriedburned.isNotEmpty) {
      d = double.tryParse(caoriedburned) ?? 0.0;
    }
    return d.toStringAsFixed(2);
  }

  double get caloriesInInt {
    double d = 0;
    if (caoriedburned.isNotEmpty) {
      d = double.tryParse(caoriedburned) ?? 0;
    }
    return d.roundToDouble();
  }
}

class CaloiesDatum {
  String caloriePerDay;
  String recordDate;

  CaloiesDatum({
    required this.caloriePerDay,
    required this.recordDate,
  });

  factory CaloiesDatum.fromJson(Map<String, dynamic> json) => CaloiesDatum(
        caloriePerDay: json["CaloriePerDay"] ?? '',
        recordDate: json["RecordDate"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "CaloriePerDay": caloriePerDay,
        "RecordDate": recordDate,
      };

  double get  calorie {
    try {
      if (caloriePerDay.isNotEmpty) {
        final c = double.tryParse(caloriePerDay) ?? 0.0;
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

import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';

import '../../../network/network_manager.dart';

CustomerTrackerData customerTrackerDataFromJson(String str) => CustomerTrackerData.fromJson(json.decode(str));

String customerTrackerDataToJson(CustomerTrackerData data) => json.encode(data.toJson());

class CustomerTrackerData {
  String caloriesBurnTarget;
  String lastBodyPartWorkout;
  String caloriesBurned;
  String lastBodyPartWorkoutId;
  String trainerUserId;
  String todaysBodyPartWorkoutId;
  String lastBodyPartWorkoutName;
  String lastSession;
  String lastWorkoutDate;
  String checkedInId;

  CustomerTrackerData({
    required this.caloriesBurnTarget,
    required this.lastBodyPartWorkout,
    required this.caloriesBurned,
    required this.lastBodyPartWorkoutId,
    required this.trainerUserId,
    required this.todaysBodyPartWorkoutId,
    required this.lastSession,
    required this.lastWorkoutDate,
    required this.checkedInId,
    required this.lastBodyPartWorkoutName
  });

  factory CustomerTrackerData.fromJson(Map<String, dynamic> json) => CustomerTrackerData(
    caloriesBurnTarget: json["CaloriesBurnTarget"]??"",
    lastBodyPartWorkout: json["LastBodyPartWorkout"]??"",
    caloriesBurned: json["CaloriesBurned"]??"",
    lastBodyPartWorkoutId: json["LastBodyPartWorkoutId"]??"",
    trainerUserId: json["TrainerUserId"] ?? "",
    todaysBodyPartWorkoutId: json["TodaysBodyPartWorkoutId"]??"",
    lastSession: json["LastSession"]??"",
    lastWorkoutDate: json["LastWorkoutDate"]??"",
    checkedInId: json["CheckedInId"]??"",
    lastBodyPartWorkoutName: json['LastBodyPartWorkoutName']??"",
  );

  Map<String, dynamic> toJson() => {
    "CaloriesBurnTarget": caloriesBurnTarget,
    "LastBodyPartWorkout": lastBodyPartWorkout,
    "CaloriesBurned": caloriesBurned,
    "LastBodyPartWorkoutId": lastBodyPartWorkoutId,
    "TrainerUserId": trainerUserId,
    "TodaysBodyPartWorkoutId": todaysBodyPartWorkoutId,
    "LastSession": lastSession,
    "LastWorkoutDate": lastWorkoutDate,
    "CheckedInId": checkedInId,
    "LastBodyPartWorkoutName":lastBodyPartWorkoutName,
  };

  String get caloriesToBeBurned{
    double c = 0.0;
    if(caloriesBurned.isNotEmpty){
      c = double.tryParse(caloriesBurned)??0.0;
    }
    return c.round().toStringAsFixed(0);
  }

  double get caloriesPercentage {
    double c = 0.0;
    double t = 1.0;

    if (caloriesBurned.isNotEmpty) {
      c = double.tryParse(caloriesBurned.replaceAll(',', '')) ?? 0.0;
      t = double.tryParse(caloriesBurnTarget.replaceAll(',', '')) ?? 1.0;

      if (t == 0.0) {
        t = 1.0;
      }

      final percentage = c / t;

      return percentage.clamp(0.0, 1.0);
    }

    return 0.0;
  }

  String get caloriesTarget {
    final bool g = CommonApiHelper.instance.goalEnded;
    if(g){
      return "0.00";
    }
    return caloriesBurnTarget.isNotEmpty ? ((double.tryParse(caloriesBurnTarget.replaceAll(',', '')) ?? 0)).toStringAsFixed(2) : "0.00";
  }

  String get formattedDate{
    try {
      if(lastWorkoutDate.isNotEmpty){
        // DateFormat inputFormat = DateFormat("dd-MM-yyyy h:mm a");
        // final inputDate = inputFormat.parse(lastWorkoutDate);
        // String formattedDate = DateFormat("dd MMM yyyy | h:mm a").format(inputDate);
        // return formattedDate;
        var list = lastWorkoutDate.split(" ");
        return "${list.first} | ${list[1]} ${list.last}";
      }
      return DateFormat("d MMMM yyyy | h:mm a").format(DateTime.now());
    } catch (e) {
      mujjafarLog('error ====> $e');
      return DateFormat("d MMMM yyyy | h:mm a").format(DateTime.now());
    }
  }
}

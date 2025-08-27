import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:strong_kiddo/utils/app_string.dart';

import '../../../network/network_manager.dart';

BodyPartSessionsLog bodyPartSessionsLogFromJson(String str) => BodyPartSessionsLog.fromJson(json.decode(str));

String bodyPartSessionsLogToJson(BodyPartSessionsLog data) => json.encode(data.toJson());

class BodyPartSessionsLog {
  String logDate;
  String exerciseDate;
  String description;
  String bodyPartId;
  String categoryId;
  String checkedInId;
  String type;
  String title;
  String caloriesBurned;

  BodyPartSessionsLog({
    required this.logDate,
    required this.exerciseDate,
    required this.description,
    required this.bodyPartId,
    required this.categoryId,
    required this.checkedInId,
    required this.type,
    required this.title,
    required this.caloriesBurned,
  });

  factory BodyPartSessionsLog.fromJson(Map<String, dynamic> json) => BodyPartSessionsLog(
        logDate: json["LogDate"],
        exerciseDate: json["ExerciseDate"],
        description: json["Description"] ?? '',
        bodyPartId: json["BodyPartId"] ?? '',
        categoryId: json["CategoryId"] ?? '',
        checkedInId: json["CheckedInId"] ?? '',
        type: json["Type"] ?? '',
        title: json["Title"] ?? '',
        caloriesBurned: json["CaloriesBurned"] ?? '0',
      );

  Map<String, dynamic> toJson() => {
        "LogDate": logDate,
        "ExerciseDate": exerciseDate,
        "Description": description,
        "BodyPartId": bodyPartId,
        "CategoryId": categoryId,
        "CheckedInId": checkedInId,
        "Type": type,
        "Title": title,
        "CaloriesBurned": caloriesBurned,
      };

  String get displayDate {
    try {
      DateTime dateTime = DateFormat("dd MMM yyyy hh:mm").parse(exerciseDate.trim());
      String formattedDate = DateFormat("dd MMMM yyyy").format(dateTime);
      String formattedTime = DateFormat("h:mm a").format(dateTime).toLowerCase();
      String output = "$formattedDate | $formattedTime";
      return output;
    } catch (e) {
      mujjafarLog(" displayDate error =====> $e");
      final date = DateTime.now().subtract(const Duration(days: 6));
      return DateFormat('d MMM yyyy | h:mm a').format(date);
    }
  }

  DateTime get calenderDate {
    try {
      DateTime dateTime = DateFormat("dd MMM yyyy").parse(exerciseDate.trim());
      return dateTime;
    } catch (e) {
      mujjafarLog(" calenderDate error =====> $e");
      return DateTime.now();
    }
  }

  String get calenderDateString {
    try {
      DateTime dateTime = DateFormat("dd MMM yyyy").parse(exerciseDate.trim());
      return DateFormat("dd MMMM yyyy").format(dateTime);
    } catch (e) {
      mujjafarLog(" calenderDate error =====> $e");
      return '-';
    }
  }

  String get bodyPartTitle {
    if (title.isNotEmpty) {
      return title.split(',').toSet().toList().join(',');
    } else {
      return AppString.recordWorkout;
    }
  }

  bool get allowLog {
    if (title.isEmpty || caloriesBurned == "0") {
      return true;
    } else {
      return false;
    }
  }
}

// To parse this JSON data, do
//
//     final habit = habitFromJson(jsonString);

import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';

import '../../network/network_manager.dart';

Habit habitFromJson(String str) => Habit.fromJson(json.decode(str));

String habitToJson(Habit data) => json.encode(data.toJson());

enum HabitStatus {pending, completed, incomplete,notDefined }

class Habit {
  String habitDuration;
  dynamic habitId;
  String habitDate;
  String startDate;
  String endDate;
  String isHabitApplicableForToday;
  String habitTime;
  List<ScheduledDatum> scheduledData;
  String habitNote;
  String custUserId;
  String habitName;
  String habitColor;

  Habit({
    required this.habitDuration,
    required this.habitId,
    required this.habitDate,
    required this.startDate,
    required this.endDate,
    required this.isHabitApplicableForToday,
    required this.habitTime,
    required this.scheduledData,
    required this.habitNote,
    required this.custUserId,
    required this.habitName,
    required this.habitColor,
  });

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    habitDuration: json["HabitDuration"] ?? "",
    habitId: json["HabitId"] ?? 0,
    habitDate: json["HabitDate"] ?? "",
    startDate: json["startDate"] ?? "",
    endDate: json["endDate"] ?? "",
    isHabitApplicableForToday: json["IsHabitApplicableForToday"] ?? "False",
    habitTime: json["HabitTime"] ?? "",
    scheduledData: List<ScheduledDatum>.from(json["ScheduledData"].map((x) => ScheduledDatum.fromJson(x))),
    habitNote: json["habitNote"] ?? "",
    custUserId: json["CustUserId"] ?? '',
    habitName: json["habitName"].toString().isNotEmpty && json["habitName"] != null ? json["habitName"].toString().capitalizeFirst : '',
    habitColor: json["habitColor"] ?? '0xff1C95EC',
  );

  Map<String, dynamic> toJson() => {
    "HabitDuration": habitDuration,
    "HabitId": habitId,
    "HabitDate": habitDate,
    "endDate": endDate,
    "startDate": startDate,
    "IsHabitApplicableForToday": isHabitApplicableForToday,
    "HabitTime": habitTime,
    "ScheduledData": List<dynamic>.from(scheduledData.map((x) => x.toJson())),
    "habitNote": habitNote,
    "CustUserId": custUserId,
    "habitName": habitName,
    "habitColor": habitColor,
  };

  Color get hexToColor {
    try {
      String colorString = habitColor;
      if (habitColor == "0xffF6F6F6") {
        return const Color(0xff1C95EC);
      }
      if (colorString.startsWith('0x')) {
        return Color(int.parse(colorString));
      }
      if (colorString.startsWith('#')) {
        colorString = colorString.replaceFirst('#', '');
      }
      if (colorString.length == 6) {
        colorString = 'ff$colorString';
      }
      return Color(int.parse(colorString, radix: 16));
    } catch (e) {
      mujjafarLog("hexToColor===>$e for $habitColor");
      return const Color(0xff1C95EC); // Fallback color
    }
  }

  HabitStatus get todayHabitStatus {
    for (var element in scheduledData) {
      if (isToday(element.trackerDate)) {
        switch (element.status.toLowerCase()) {
          case 'completed':
            return HabitStatus.completed;
          case 'incomplete':
            return HabitStatus.incomplete;
          case 'notdefined':
            return HabitStatus.notDefined;
          default:
            return HabitStatus.pending;
        }
      }
    }
    return HabitStatus.pending;
  }

  bool get isScheduledDataPresent {
    return scheduledData.isNotEmpty;
  }

  String get todayHabitScheduleId {
    String id = '';
    for (var element in scheduledData) {
      if (isToday(element.trackerDate)) {
        id = element.habitScheduleId.toString();
      }
    }
    return id;
  }

  DateTime get habiEndDate {
    try {
      if (endDate.isNotEmpty) {
        return DateTime.parse(endDate);
      }
      return DateTime.now();
    } catch (_) {
      return DateTime.now();
    }
  }

  String get startDateFormatted {
    try {
      DateTime parsedDate = DateFormat("yyyy-MM-dd").parse(startDate);
      return DateFormat("MMMM dd, yyyy").format(parsedDate);
    } catch (_) {
      return '';
    }
  }
}

class ScheduledDatum {
  String status;
  String isCompleted;
  dynamic habitScheduleId;
  String completedDate;
  String trackerDate;
  bool isValid;

  ScheduledDatum({
    required this.status,
    required this.isCompleted,
    required this.habitScheduleId,
    required this.completedDate,
    required this.trackerDate,
    this.isValid = true,
  });

  factory ScheduledDatum.fromJson(Map<String, dynamic> json) => ScheduledDatum(
    status: json["status"] ?? "Pending",
    isCompleted: json["IsCompleted"] ?? "0",
    habitScheduleId: json["HabitScheduleId"] ?? '',
    completedDate: json["completedDate"] ?? '',
    trackerDate: json["trackerDate"] ?? "",
  );

  DateTime get trackerDateTime {
    try {
      return DateTime.parse(trackerDate);
    } catch (_) {
      return DateTime.now();
    }
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "IsCompleted": isCompleted,
    "HabitScheduleId": habitScheduleId,
    "completedDate": completedDate,
    "trackerDate": trackerDate,
  };

  String get day {
    try {
      if (trackerDate.isNotEmpty) {
        final d = DateTime.parse(trackerDate);
        String s = DateFormat.E(currentLocale).format(d);
        return s;
      }
      return "-";
    } catch (e) {
      mujjafarLog("day===>$e for $trackerDate");
      return "-";
    }
  }

  Color backgroundColor(Color color) {
    switch (status.toLowerCase()) {
      case 'completed':
        return color;
      case 'incomplete':
        return color.withValues(alpha:.2);
      case 'notdefined':
        if (isFuture(trackerDate)) {
          return Colors.transparent;
        } else {
          return Colors.grey.shade200;
        }
      case 'pending':
        if (isFuture(trackerDate)) {
          return Colors.transparent;
        } else {
          return Colors.grey.shade200;
        }
      default:
        return Colors.transparent;
    }
  }

  Color calenderColor(Color color) {
    switch (status.toLowerCase()) {
      case 'completed':
        return color;
      case 'incomplete':
        return color.withValues(alpha: .2);
      case 'pending':
          return Colors.red;
      default:
        return Colors.transparent;
    }
  }

  Color borderColor(Color color) {
    switch (status.toLowerCase()) {
      case 'completed':
        return color;
      case 'incomplete':
        return color.withValues(alpha:.2);
      case 'notdefined':
        if (isFuture(trackerDate)) {
          return color;
        } else {
          return Colors.grey.shade200;
        }
      case 'pending':
        if (isFuture(trackerDate)) {
          return color;
        } else {
          return Colors.grey.shade200;
        }
      default:
        return Colors.transparent;
    }
  }

  Color checkColor(Color color) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.white;
      case 'incomplete':
        return Colors.transparent;
      case 'pending':
        if (isFuture(trackerDate)) {
          return Colors.transparent;
        } else {
          return Colors.grey.shade200;
        }
      default:
        return Colors.transparent;
    }
  }

  HabitStatus get habitStatus {
    switch (status.toLowerCase()) {
      case 'completed':
        return HabitStatus.completed;
      case 'incomplete':
        return HabitStatus.incomplete;
      case 'notdefined':
        return HabitStatus.notDefined;
      default:
        return HabitStatus.pending;
    }
  }
}

bool isToday(String date) {
  try {
    DateTime parsedTrackerDate = DateTime.parse(date);
    DateTime currentDate = DateTime.now();
    return parsedTrackerDate.isAtSameMomentAs(DateTime(currentDate.year, currentDate.month, currentDate.day));
  } catch (e) {
    mujjafarLog('isToday $e');
    return false;
  }
}

bool isFuture(String date) {
  try {
    final parsedTrackerDate = DateTime.parse(date);
    final currentDate = DateTime.now();
    return parsedTrackerDate.isAfter(DateTime(currentDate.year, currentDate.month, currentDate.day));
  } catch (e) {
    mujjafarLog('isFuture $e');
    return false;
  }
}

bool isSameDay(String date1,String date2) {
  try {
    final firstDate = DateTime.parse(date1);
    final secondDate = DateTime.parse(date2);
    return firstDate.isAtSameMomentAs(DateTime(secondDate.year, secondDate.month, secondDate.day));
  } catch (e) {
    mujjafarLog('isSameDay $e');
    return false;
  }
}
// To parse this JSON data, do
//
//     final glucoseMaster = glucoseMasterFromJson(jsonString);

import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:strong_kiddo/view_model/glucose_tracker/glucose_view_model.dart';

GlucoseMaster glucoseMasterFromJson(String str) => GlucoseMaster.fromJson(json.decode(str));

String glucoseMasterToJson(GlucoseMaster data) => json.encode(data.toJson());

class GlucoseMaster {
  String preBreakfast;
  String postLunchUnit;
  String preLunchUnit;
  String fbsFastingBloodSugarRecordTime;
  String fbsFastingBloodSugarUnit;
  String preDinnerRecordTime;
  String rbsRandomBloodSugarRecordTime;
  String postLunch;
  String fbsFastingBloodSugar;
  String preLunch;
  String preBreakfastUnit;
  String preBreakfastRecordTime;
  String recordDate;
  String postBreakfastRecordTime;
  String postLunchRecordTime;
  String preDinnerUnit;
  String preLunchRecordTime;
  String preDinner;
  String postDinnerRecordTime;
  String rbsRandomBloodSugarUnit;
  String postBreakfast;
  String postBreakfastUnit;
  String postDinnerUnit;
  String postDinner;
  String rbsRandomBloodSugar;

  GlucoseMaster({
    required this.preBreakfast,
    required this.postLunchUnit,
    required this.preLunchUnit,
    required this.fbsFastingBloodSugarRecordTime,
    required this.fbsFastingBloodSugarUnit,
    required this.preDinnerRecordTime,
    required this.rbsRandomBloodSugarRecordTime,
    required this.postLunch,
    required this.fbsFastingBloodSugar,
    required this.preLunch,
    required this.preBreakfastUnit,
    required this.preBreakfastRecordTime,
    required this.recordDate,
    required this.postBreakfastRecordTime,
    required this.postLunchRecordTime,
    required this.preDinnerUnit,
    required this.preLunchRecordTime,
    required this.preDinner,
    required this.postDinnerRecordTime,
    required this.rbsRandomBloodSugarUnit,
    required this.postBreakfast,
    required this.postBreakfastUnit,
    required this.postDinnerUnit,
    required this.postDinner,
    required this.rbsRandomBloodSugar,
  });

  factory GlucoseMaster.fromJson(Map<String, dynamic> json) => GlucoseMaster(
        preBreakfast: json["pre_breakfast"] ?? "",
        postLunchUnit: json["post_lunch_unit"] ?? "",
        preLunchUnit: json["pre_lunch_unit"] ?? "",
        fbsFastingBloodSugarRecordTime: json["fbs_fasting_blood_sugar_record_time"] ?? "",
        fbsFastingBloodSugarUnit: json["fbs_fasting_blood_sugar_unit"] ?? "",
        preDinnerRecordTime: json["pre_dinner_record_time"] ?? "",
        rbsRandomBloodSugarRecordTime: json["rbs_random_blood_sugar_record_time"] ?? "",
        postLunch: json["post_lunch"] ?? "",
        fbsFastingBloodSugar: json["fbs_fasting_blood_sugar"] ?? "",
        preLunch: json["pre_lunch"] ?? "",
        preBreakfastUnit: json["pre_breakfast_unit"] ?? "",
        preBreakfastRecordTime: json["pre_breakfast_record_time"] ?? "",
        recordDate: json["record_date"] ?? "",
        postBreakfastRecordTime: json["post_breakfast_record_time"] ?? "",
        postLunchRecordTime: json["post_lunch_record_time"] ?? "",
        preDinnerUnit: json["pre_dinner_unit"] ?? "",
        preLunchRecordTime: json["pre_lunch_record_time"] ?? "",
        preDinner: json["pre_dinner"] ?? "",
        postDinnerRecordTime: json["post_dinner_record_time"] ?? "",
        rbsRandomBloodSugarUnit: json["rbs_random_blood_sugar_unit"] ?? "",
        postBreakfast: json["post_breakfast"] ?? "",
        postBreakfastUnit: json["post_breakfast_unit"] ?? "",
        postDinnerUnit: json["post_dinner_unit"] ?? "",
        postDinner: json["post_dinner"] ?? "",
        rbsRandomBloodSugar: json["rbs_random_blood_sugar"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "pre_breakfast": preBreakfast,
        "post_lunch_unit": postLunchUnit,
        "pre_lunch_unit": preLunchUnit,
        "fbs_fasting_blood_sugar_record_time": fbsFastingBloodSugarRecordTime,
        "fbs_fasting_blood_sugar_unit": fbsFastingBloodSugarUnit,
        "pre_dinner_record_time": preDinnerRecordTime,
        "rbs_random_blood_sugar_record_time": rbsRandomBloodSugarRecordTime,
        "post_lunch": postLunch,
        "fbs_fasting_blood_sugar": fbsFastingBloodSugar,
        "pre_lunch": preLunch,
        "pre_breakfast_unit": preBreakfastUnit,
        "pre_breakfast_record_time": preBreakfastRecordTime,
        "record_date": recordDate,
        "post_breakfast_record_time": postBreakfastRecordTime,
        "post_lunch_record_time": postLunchRecordTime,
        "pre_dinner_unit": preDinnerUnit,
        "pre_lunch_record_time": preLunchRecordTime,
        "pre_dinner": preDinner,
        "post_dinner_record_time": postDinnerRecordTime,
        "rbs_random_blood_sugar_unit": rbsRandomBloodSugarUnit,
        "post_breakfast": postBreakfast,
        "post_breakfast_unit": postBreakfastUnit,
        "post_dinner_unit": postDinnerUnit,
        "post_dinner": postDinner,
        "rbs_random_blood_sugar": rbsRandomBloodSugar,
      };

  String get recordDateFormatted {
    if (recordDate.isNotEmpty) {
      DateTime date = DateTime.parse(recordDate);
      return DateFormat("dd MMM yyyy").format(date);
    }
    return '';
  }

  DateTime get recordDateTime {
    if (recordDate.isNotEmpty) {
      DateTime date = DateTime.parse(recordDate);
      return date;
    }
    return DateTime.now();
  }

  String timeFormatted(String time) {
    if (time.isNotEmpty) {
      final timeOfDay = parse24HourTime(time);
      return formatTimeOfDay(timeOfDay);
    }
    return '';
  }
}

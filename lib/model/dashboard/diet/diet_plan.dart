import 'dart:convert';

import 'package:intl/intl.dart';


DietPlan dietPlanFromJson(String str) => DietPlan.fromJson(json.decode(str));

String dietPlanToJson(DietPlan data) => json.encode(data.toJson());

class DietPlan {
  String requestedPublic;
  String isPublic;
  String dietPlanTotalDays;
  String totalCalories;
  String scheduleId;
  String isDeleteAfterTotalDays;
  String publicText;
  String dietPlanDaysInWeek;
  String isAssigned;
  List<MealPlanList> mealPlanList;
  String notes;
  String assignClientCount;
  String pdfLink;
  String assignedDate;
  String createdDate;
  String dietPlanLevel;
  String dietPlanName;
  String dietPlanGoal;
  String dietPlanId;
  List<dynamic> dayPlanList;
  String canEditDietPlan;
  String dietPlanLevelId;

  DietPlan({
    required this.requestedPublic,
    required this.isPublic,
    required this.dietPlanTotalDays,
    required this.totalCalories,
    required this.scheduleId,
    required this.isDeleteAfterTotalDays,
    required this.publicText,
    required this.dietPlanDaysInWeek,
    required this.isAssigned,
    required this.mealPlanList,
    required this.notes,
    required this.assignClientCount,
    required this.pdfLink,
    required this.assignedDate,
    required this.createdDate,
    required this.dietPlanLevel,
    required this.dietPlanName,
    required this.dietPlanGoal,
    required this.dietPlanId,
    required this.canEditDietPlan,
    required this.dayPlanList,
    required this.dietPlanLevelId,
  });

  factory DietPlan.fromJson(Map<String, dynamic> json) => DietPlan(
        requestedPublic: json["RequestedPublic"] ?? "",
        isPublic: json["IsPublic"] ?? "",
        dietPlanTotalDays: json["DietPlanTotalDays"] ?? "",
        totalCalories: json["TotalCalories"] ?? "",
        scheduleId: json["ScheduleId"] ?? "",
        isDeleteAfterTotalDays: json["IsDeleteAfterTotalDays"] ?? "",
        publicText: json["PublicText"] ?? "",
        dietPlanDaysInWeek: json["DietPlanDaysInWeek"] ?? "",
        isAssigned: json["IsAssigned"] ?? "",
        mealPlanList: List<MealPlanList>.from(json["MealPlanList"].map((x) => MealPlanList.fromJson(x))),
        notes: json["Notes"] ?? "",
        assignClientCount: json["AssignClientCount"] ?? "",
        pdfLink: json["PDFLink"] ?? "",
        assignedDate: json["AssignedDate"] ?? "",
        createdDate: json["CreatedDate"] ?? "",
        dietPlanLevel: json["DietPlanLevel"] ?? "",
        dietPlanName: json["DietPlanName"] ?? "",
        dietPlanGoal: json["DietPlanGoal"] ?? "",
        dietPlanId: json["DietPlanId"] ?? "",
        canEditDietPlan: json["CanEditDietPlan"] ?? '',
        dayPlanList:json["DayPlanList"] == null? [] :   List<dynamic>.from(json["DayPlanList"].map((x) => x)),
        dietPlanLevelId: json["DietPlanLevelId"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "RequestedPublic": requestedPublic,
        "DietPlanLevelId": dietPlanLevelId,
        "DayPlanList": List<dynamic>.from(dayPlanList.map((x) => x)),
        "CanEditDietPlan": canEditDietPlan,
        "IsPublic": isPublic,
        "DietPlanTotalDays": dietPlanTotalDays,
        "TotalCalories": totalCalories,
        "ScheduleId": scheduleId,
        "IsDeleteAfterTotalDays": isDeleteAfterTotalDays,
        "PublicText": publicText,
        "DietPlanDaysInWeek": dietPlanDaysInWeek,
        "IsAssigned": isAssigned,
        "MealPlanList": List<dynamic>.from(mealPlanList.map((x) => x.toJson())),
        "Notes": notes,
        "AssignClientCount": assignClientCount,
        "PDFLink": pdfLink,
        "AssignedDate": assignedDate,
        "CreatedDate": createdDate,
        "DietPlanLevel": dietPlanLevel,
        "DietPlanName": dietPlanName,
        "DietPlanGoal": dietPlanGoal,
        "DietPlanId": dietPlanId,
      };

  String get assignedDateFormat {
    try {
      DateTime parsedDate = DateFormat("dd/MM/yy hh:mm a").parse(assignedDate);
      return DateFormat("MMMM dd, yyyy, hh:mm a").format(parsedDate);
    } on Exception catch (_) {
     return '-';
    }
  }
}

class MealPlanList {
  String mealId;
  String mealName;
  String totalMealItem;
  String mealTime;
  String mealNotes;

  MealPlanList({
    required this.mealId,
    required this.mealName,
    required this.totalMealItem,
    required this.mealTime,
    required this.mealNotes,
  });

  factory MealPlanList.fromJson(Map<String, dynamic> json) => MealPlanList(
        mealId: json["MealId"] ?? '',
        mealName: json["MealName"] ?? '',
        totalMealItem: json["TotalMealItem"] ?? "",
        mealTime: json["MealTime"] ?? "",
        mealNotes: json["MealNotes"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "MealId": mealId,
        "MealName": mealName,
        "TotalMealItem": totalMealItem,
        "MealTime": mealTime,
        "MealNotes": mealNotes,
      };
}

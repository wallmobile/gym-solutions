// To parse this JSON data, do
//
//     final dietModel = dietModelFromJson(jsonString);

import 'dart:convert';

DietModel dietModelFromJson(String str) => DietModel.fromJson(json.decode(str));

String dietModelToJson(DietModel data) => json.encode(data.toJson());

class DietModel {
  String? allowPdfOption;
  String? totalFibers;
  String? totalFats;
  String? isAssignedByTrainer;
  String? totalProteins;
  String? assignedDate;
  String? totalCalories;
  String? totalCarbs;
  String? pdfUrl;
  String? createdBy;
  String? assignClientCount;
  String? notes;
  List<DietPlanDay>? dietPlanDays;
  String? planName;
  String? isPlanComplete;

  DietModel({
    this.allowPdfOption,
    this.totalFibers,
    this.totalFats,
    this.isAssignedByTrainer,
    this.totalProteins,
    this.assignedDate,
    this.totalCalories,
    this.totalCarbs,
    this.pdfUrl,
    this.createdBy,
    this.assignClientCount,
    this.notes,
    this.dietPlanDays,
    this.planName,
    this.isPlanComplete,
  });

  factory DietModel.fromJson(Map<String, dynamic> json) => DietModel(
    allowPdfOption: json["AllowPDFOption"],
    totalFibers: json["TotalFibers"],
    totalFats: json["TotalFats"],
    isAssignedByTrainer: json["IsAssignedByTrainer"],
    totalProteins: json["TotalProteins"],
    assignedDate: json["AssignedDate"],
    totalCalories: json["TotalCalories"],
    totalCarbs: json["TotalCarbs"],
    pdfUrl: json["PDFUrl"],
    createdBy: json["CreatedBy"],
    assignClientCount: json["AssignClientCount"],
    notes: json["Notes"],
    dietPlanDays: json["DietPlanDays"] == null ? [] : List<DietPlanDay>.from(json["DietPlanDays"]!.map((x) => DietPlanDay.fromJson(x))),
    planName: json["PlanName"],
    isPlanComplete: json["IsPlanComplete"],
  );

  Map<String, dynamic> toJson() => {
    "AllowPDFOption": allowPdfOption,
    "TotalFibers": totalFibers,
    "TotalFats": totalFats,
    "IsAssignedByTrainer": isAssignedByTrainer,
    "TotalProteins": totalProteins,
    "AssignedDate": assignedDate,
    "TotalCalories": totalCalories,
    "TotalCarbs": totalCarbs,
    "PDFUrl": pdfUrl,
    "CreatedBy": createdBy,
    "AssignClientCount": assignClientCount,
    "Notes": notes,
    "DietPlanDays": dietPlanDays == null ? [] : List<dynamic>.from(dietPlanDays!.map((x) => x.toJson())),
    "PlanName": planName,
    "IsPlanComplete": isPlanComplete,
  };
}

class DietPlanDay {
  String? dayName;
  String? dayId;
  String? dayNotes;
  String? dayCount;
  String? calories;


  DietPlanDay({
    this.dayName,
    this.dayId,
    this.dayNotes,
    this.dayCount,
    this.calories,

  });

  factory DietPlanDay.fromJson(Map<String, dynamic> json) => DietPlanDay(
    dayName: json["DayName"],
    dayId: json["DayId"],
    dayNotes: json["DayNotes"],
    dayCount: json["DayCount"],
    calories: json["Calories"],
  );

  Map<String, dynamic> toJson() => {
    "DayName": dayName,
    "DayId": dayId,
    "DayNotes": dayNotes,
    "DayCount": dayCount,
    "Calories": calories,
  };
}

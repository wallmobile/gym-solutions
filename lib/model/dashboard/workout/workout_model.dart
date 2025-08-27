// To parse this JSON data, do
//
//     final workoutModel = workoutModelFromJson(jsonString);

import 'dart:convert';

WorkoutModel workoutModelFromJson(String str) => WorkoutModel.fromJson(json.decode(str));

String workoutModelToJson(WorkoutModel data) => json.encode(data.toJson());

class WorkoutModel {
  String? checkinTime;
  List<CustomerWorkoutDatum>? customerWorkoutData;
  String? pdfUrl;
  String? canNotify;
  String? checkinTimeFormated;
  String? assignedDate;
  String? notes;
  String? planName;
  String? createdBy;

  WorkoutModel({
    this.checkinTime,
    this.customerWorkoutData,
    this.pdfUrl,
    this.canNotify,
    this.checkinTimeFormated,
    this.assignedDate,
    this.notes,
    this.planName,
    this.createdBy,
  });

  factory WorkoutModel.fromJson(Map<String, dynamic> json) => WorkoutModel(
    checkinTime: json["CheckinTime"],
    customerWorkoutData: json["CustomerWorkoutData"] == null ? [] : List<CustomerWorkoutDatum>.from(json["CustomerWorkoutData"]!.map((x) => CustomerWorkoutDatum.fromJson(x))),
    pdfUrl: json["PDFUrl"],
    canNotify: json["CanNotify "],
    checkinTimeFormated: json["CheckinTimeFormated"],
    assignedDate: json["AssignedDate"],
    notes: json["Notes"],
    planName: json["PlanName"],
    createdBy: json["CreatedBy"],
  );

  Map<String, dynamic> toJson() => {
    "CheckinTime": checkinTime,
    "CustomerWorkoutData": customerWorkoutData == null ? [] : List<dynamic>.from(customerWorkoutData!.map((x) => x.toJson())),
    "PDFUrl": pdfUrl,
    "CanNotify ": canNotify,
    "CheckinTimeFormated": checkinTimeFormated,
    "AssignedDate": assignedDate,
    "Notes": notes,
    "PlanName": planName,
    "CreatedBy": createdBy,
  };
}

class CustomerWorkoutDatum {
  String? daysCount;
  String? dayOfWeek;
  String? dayNotes;
  String? dayOfWeekValue;
  String? customerWorkoutNames;

  CustomerWorkoutDatum({
    this.daysCount,
    this.dayOfWeek,
    this.dayNotes,
    this.dayOfWeekValue,
    this.customerWorkoutNames,
  });

  factory CustomerWorkoutDatum.fromJson(Map<String, dynamic> json) => CustomerWorkoutDatum(
    daysCount: json["DaysCount"],
    dayOfWeek: json["DayOfWeek"],
    dayNotes: json["DayNotes"],
    dayOfWeekValue: json["DayOfWeekValue"],
    customerWorkoutNames: json["CustomerWorkoutNames"],
  );

  Map<String, dynamic> toJson() => {
    "DaysCount": daysCount,
    "DayOfWeek": dayOfWeek,
    "DayNotes": dayNotes,
    "DayOfWeekValue": dayOfWeekValue,
    "CustomerWorkoutNames": customerWorkoutNames,
  };
}

// // To parse this JSON data, do
// //
// //     final workoutModel = workoutModelFromJson(jsonString);
//
// import 'dart:convert';
//
// WorkoutModel workoutModelFromJson(String str) => WorkoutModel.fromJson(json.decode(str));
//
// String workoutModelToJson(WorkoutModel data) => json.encode(data.toJson());
//
// class WorkoutModel {
//   String? totalCount;
//   List<WorkoutPlan>? workoutPlans;
//
//   WorkoutModel({
//     this.totalCount,
//     this.workoutPlans,
//   });
//
//   factory WorkoutModel.fromJson(Map<String, dynamic> json) => WorkoutModel(
//     totalCount: json["TotalCount"],
//     workoutPlans: json["WorkoutPlans"] == null ? [] : List<WorkoutPlan>.from(json["WorkoutPlans"]!.map((x) => WorkoutPlan.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "TotalCount": totalCount,
//     "WorkoutPlans": workoutPlans == null ? [] : List<dynamic>.from(workoutPlans!.map((x) => x.toJson())),
//   };
// }
//
// class WorkoutPlan {
//   String? workoutPlanGoal;
//   String? assignClientCount;
//   String? workoutPlanName;
//   String? isAssigned;
//   String? workoutPlanTotalDays;
//   String? workoutPlanLevel;
//   String? requestedPublic;
//   String? workoutPlanLevelId;
//   int? workoutPlanTrainerUser;
//   String? publicText;
//   String? canEditWorkoutPlan;
//   // dynamic videoLink;
//   String? isDeleteAfterTotalDays;
//   String? workoutPlanId;
//   String? workoutPlanDaysInAWeek;
//   String? isPublic;
//   String? workoutPlanGoalId;
//   String? createdDate;
//   dynamic pdfLink;
//   List<DailyTrack>? dailyTrack;
//   String? notes;
//
//   WorkoutPlan({
//     this.workoutPlanGoal,
//     this.assignClientCount,
//     this.workoutPlanName,
//     this.isAssigned,
//     this.workoutPlanTotalDays,
//     this.workoutPlanLevel,
//     this.requestedPublic,
//     this.workoutPlanLevelId,
//     this.workoutPlanTrainerUser,
//     this.publicText,
//     this.canEditWorkoutPlan,
//     // this.videoLink,
//     this.isDeleteAfterTotalDays,
//     this.workoutPlanId,
//     this.workoutPlanDaysInAWeek,
//     this.isPublic,
//     this.workoutPlanGoalId,
//     this.createdDate,
//     this.pdfLink,
//     this.dailyTrack,
//     this.notes,
//   });
//
//   factory WorkoutPlan.fromJson(Map<String, dynamic> json) => WorkoutPlan(
//     workoutPlanGoal: json["WorkoutPlanGoal"],
//     assignClientCount: json["AssignClientCount"],
//     workoutPlanName: json["WorkoutPlanName"],
//     isAssigned: json["IsAssigned"],
//     workoutPlanTotalDays: json["WorkoutPlanTotalDays"],
//     workoutPlanLevel: json["WorkoutPlanLevel"],
//     requestedPublic: json["RequestedPublic"],
//     workoutPlanLevelId: json["WorkoutPlanLevelId"],
//     workoutPlanTrainerUser: json["WorkoutPlanTrainerUser"],
//     publicText: json["PublicText"],
//     canEditWorkoutPlan: json["CanEditWorkoutPlan"],
//     // videoLink: json["VideoLink"],
//     isDeleteAfterTotalDays: json["IsDeleteAfterTotalDays"],
//     workoutPlanId: json["WorkoutPlanId"],
//     workoutPlanDaysInAWeek: json["WorkoutPlanDaysInAWeek"],
//     isPublic: json["IsPublic"],
//     workoutPlanGoalId: json["WorkoutPlanGoalId"],
//     createdDate: json["CreatedDate"],
//     pdfLink: json["PDFLink"],
//     dailyTrack: json["DailyTrack"] == null ? [] : List<DailyTrack>.from(json["DailyTrack"]!.map((x) => DailyTrack.fromJson(x))),
//     notes: json["Notes"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "WorkoutPlanGoal": workoutPlanGoal,
//     "AssignClientCount": assignClientCount,
//     "WorkoutPlanName": workoutPlanName,
//     "IsAssigned": isAssigned,
//     "WorkoutPlanTotalDays": workoutPlanTotalDays,
//     "WorkoutPlanLevel": workoutPlanLevel,
//     "RequestedPublic": requestedPublic,
//     "WorkoutPlanLevelId": workoutPlanLevelId,
//     "WorkoutPlanTrainerUser": workoutPlanTrainerUser,
//     "PublicText": publicText,
//     "CanEditWorkoutPlan": canEditWorkoutPlan,
//     // "VideoLink": videoLink,
//     "IsDeleteAfterTotalDays": isDeleteAfterTotalDays,
//     "WorkoutPlanId": workoutPlanId,
//     "WorkoutPlanDaysInAWeek": workoutPlanDaysInAWeek,
//     "IsPublic": isPublic,
//     "WorkoutPlanGoalId": workoutPlanGoalId,
//     "CreatedDate": createdDate,
//     "PDFLink": pdfLink,
//     "DailyTrack": dailyTrack == null ? [] : List<dynamic>.from(dailyTrack!.map((x) => x.toJson())),
//     "Notes": notes,
//   };
// }
//
// class DailyTrack {
//   String? totalBodyPart;
//   List<String>? roundUnits;
//   String? customerWorkoutDay;
//
//   DailyTrack({
//     this.totalBodyPart,
//     this.roundUnits,
//     this.customerWorkoutDay,
//   });
//
//   factory DailyTrack.fromJson(Map<String, dynamic> json) => DailyTrack(
//     totalBodyPart: json["TotalBodyPart"],
//     roundUnits: json["RoundUnits"] == null ? [] : List<String>.from(json["RoundUnits"]!.map((x) => x)),
//     customerWorkoutDay: json["CustomerWorkoutDay"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "TotalBodyPart": totalBodyPart,
//     "RoundUnits": roundUnits == null ? [] : List<dynamic>.from(roundUnits!.map((x) => x)),
//     "CustomerWorkoutDay": customerWorkoutDay,
//   };
// }

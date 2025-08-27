import 'dart:convert';

TrainerWorkoutPlanData trainerWorkoutPlanDataFromJson(String str) => TrainerWorkoutPlanData.fromJson(json.decode(str));

String trainerWorkoutPlanDataToJson(TrainerWorkoutPlanData data) => json.encode(data.toJson());

class TrainerWorkoutPlanData {
  String totalCount;
  List<TrainerWorkoutPlan> trainerWorkoutPlans;

  TrainerWorkoutPlanData({
    required this.totalCount,
    required this.trainerWorkoutPlans,
  });

  factory TrainerWorkoutPlanData.fromJson(Map<String, dynamic> json) => TrainerWorkoutPlanData(
    totalCount: json["TotalCount"],
    trainerWorkoutPlans: List<TrainerWorkoutPlan>.from(json["WorkoutPlans"].map((x) => TrainerWorkoutPlan.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "TotalCount": totalCount,
    "WorkoutPlans": List<dynamic>.from(trainerWorkoutPlans.map((x) => x.toJson())),
  };
}

class TrainerWorkoutPlan {
  String isPublic;
  String isDeleteAfterTotalDays;
  String pdfLink;
  String workoutPlanLevelId;
  String assignClientCount;
  String workoutPlanLevel;
  String? videoLink;
  String workoutPlanName;
  String workoutPlanGoal;
  String canEditWorkoutPlan;
  int workoutPlanTrainerUser;
  String publicText;
  String workoutPlanDaysInAWeek;
  String createdDate;
  String workoutPlanGoalId;
  String notes;
  String requestedPublic;
  List<DailyTrack> dailyTrack;
  String workoutPlanTotalDays;
  String workoutPlanId;
  String isAssigned;

  TrainerWorkoutPlan({
    required this.isPublic,
    required this.isDeleteAfterTotalDays,
    required this.pdfLink,
    required this.workoutPlanLevelId,
    required this.assignClientCount,
    required this.workoutPlanLevel,
    required this.videoLink,
    required this.workoutPlanName,
    required this.workoutPlanGoal,
    required this.canEditWorkoutPlan,
    required this.workoutPlanTrainerUser,
    required this.publicText,
    required this.workoutPlanDaysInAWeek,
    required this.createdDate,
    required this.workoutPlanGoalId,
    required this.notes,
    required this.requestedPublic,
    required this.dailyTrack,
    required this.workoutPlanTotalDays,
    required this.workoutPlanId,
    required this.isAssigned,
  });

  factory TrainerWorkoutPlan.fromJson(Map<String, dynamic> json) => TrainerWorkoutPlan(
    isPublic: json["IsPublic"]??"0",
    isDeleteAfterTotalDays: json["IsDeleteAfterTotalDays"]??"0",
    pdfLink: json["PDFLink"]??'',
    workoutPlanLevelId: json["WorkoutPlanLevelId"]??'0',
    assignClientCount: json["AssignClientCount"]??"0",
    workoutPlanLevel: json["WorkoutPlanLevel"]??"",
    videoLink: json["VideoLink"]??"",
    workoutPlanName: json["WorkoutPlanName"]??"",
    workoutPlanGoal: json["WorkoutPlanGoal"]??'',
    canEditWorkoutPlan: json["CanEditWorkoutPlan"]??"0",
    workoutPlanTrainerUser: json["WorkoutPlanTrainerUser"] ?? -1,
    publicText: json["PublicText"] ?? "",
    workoutPlanDaysInAWeek: json["WorkoutPlanDaysInAWeek"] ?? "0",
    createdDate: json["CreatedDate"] ?? "",
    workoutPlanGoalId: json["WorkoutPlanGoalId"] ?? "",
    notes: json["Notes"] ?? '',
    requestedPublic: json["RequestedPublic"] ?? "0",
    dailyTrack: List<DailyTrack>.from(json["DailyTrack"].map((x) => DailyTrack.fromJson(x))),
    workoutPlanTotalDays: json["WorkoutPlanTotalDays"] ?? '',
    workoutPlanId: json["WorkoutPlanId"] ?? '',
    isAssigned: json["IsAssigned"]??'0',
  );

  Map<String, dynamic> toJson() => {
    "IsPublic": isPublic,
    "IsDeleteAfterTotalDays": isDeleteAfterTotalDays,
    "PDFLink": pdfLink,
    "WorkoutPlanLevelId": workoutPlanLevelId,
    "AssignClientCount": assignClientCount,
    "WorkoutPlanLevel": workoutPlanLevel,
    "VideoLink": videoLink,
    "WorkoutPlanName": workoutPlanName,
    "WorkoutPlanGoal": workoutPlanGoal,
    "CanEditWorkoutPlan": canEditWorkoutPlan,
    "WorkoutPlanTrainerUser": workoutPlanTrainerUser,
    "PublicText": publicText,
    "WorkoutPlanDaysInAWeek": workoutPlanDaysInAWeek,
    "CreatedDate": createdDate,
    "WorkoutPlanGoalId": workoutPlanGoalId,
    "Notes": notes,
    "RequestedPublic": requestedPublic,
    "DailyTrack": List<dynamic>.from(dailyTrack.map((x) => x.toJson())),
    "WorkoutPlanTotalDays": workoutPlanTotalDays,
    "WorkoutPlanId": workoutPlanId,
    "IsAssigned": isAssigned,
  };
}

class DailyTrack {
  String customerWorkoutDay;
  List<String> roundUnits;
  String totalBodyPart;

  DailyTrack({
    required this.customerWorkoutDay,
    required this.roundUnits,
    required this.totalBodyPart,
  });

  factory DailyTrack.fromJson(Map<String, dynamic> json) => DailyTrack(
    customerWorkoutDay: json["CustomerWorkoutDay"]??"",
    roundUnits: json["RoundUnits"] != null ? List<String>.from(json["RoundUnits"].map((x) => x)) : [],
    totalBodyPart: json["TotalBodyPart"]??'',
  );

  Map<String, dynamic> toJson() => {
    "CustomerWorkoutDay": customerWorkoutDay,
    "RoundUnits": List<dynamic>.from(roundUnits.map((x) => x)),
    "TotalBodyPart": totalBodyPart,
  };
}


import 'dart:convert';

CheckoutDetails checkoutDetailsFromJson(String str) => CheckoutDetails.fromJson(json.decode(str));

String checkoutDetailsToJson(CheckoutDetails data) => json.encode(data.toJson());

class CheckoutDetails {
  String showGiveFeedback;
  List<dynamic>   rules;
  String sessionRecorded;
  String totalPr;
  List<dynamic> tips;
  String totalTime;
  String campaignId;
  String pointMsg;
  String buttonTxt;
  List<Exercise> exercise;
  String totalKg;
  List<dynamic> lastExercise;
  String checkedInId;
  String image;
  String caloriesBurned;
  String intensity;

  CheckoutDetails({
    required this.showGiveFeedback,
    required this.rules,
    required this.sessionRecorded,
    required this.totalPr,
    required this.tips,
    required this.totalTime,
    required this.campaignId,
    required this.pointMsg,
    required this.buttonTxt,
    required this.exercise,
    required this.totalKg,
    required this.lastExercise,
    required this.checkedInId,
    required this.image,
    required this.intensity,
    required this.caloriesBurned,
  });

  factory CheckoutDetails.fromJson(Map<String, dynamic> json) => CheckoutDetails(
    showGiveFeedback: json["ShowGiveFeedback"]??"",
    rules: List<dynamic>.from(json["Rules"].map((x) => x)),
    sessionRecorded: json["SessionRecorded"]??"",
    totalPr: json["TotalPR"]??"",
    tips: List<dynamic>.from(json["Tips"].map((x) => x)),
    totalTime: json["TotalTime"]??"",
    campaignId: json["CampaignId"]??"",
    pointMsg: json["PointMsg"]??"",
    buttonTxt: json["ButtonTxt"]??"",
    exercise: List<Exercise>.from(json["Exercise"].map((x) => Exercise.fromJson(x))),
    totalKg: json["TotalKg"]??"",
    lastExercise: List<dynamic>.from(json["LastExercise"].map((x) => x)),
    checkedInId: json["CheckedInId"]??"",
    image: json["Image"]??"",
    caloriesBurned: json["CaloriesBurned"]??"",
    intensity: json["Intensity"]??"",

  );

  Map<String, dynamic> toJson() => {
    "ShowGiveFeedback": showGiveFeedback,
    "Rules": List<dynamic>.from(rules.map((x) => x)),
    "SessionRecorded": sessionRecorded,
    "TotalPR": totalPr,
    "Tips": List<dynamic>.from(tips.map((x) => x)),
    "TotalTime": totalTime,
    "CampaignId": campaignId,
    "PointMsg": pointMsg,
    "ButtonTxt": buttonTxt,
    "Exercise": List<dynamic>.from(exercise.map((x) => x.toJson())),
    "TotalKg": totalKg,
    "LastExercise": List<dynamic>.from(lastExercise.map((x) => x)),
    "CheckedInId": checkedInId,
    "Image": image,
    "Intensity": intensity,
    "CaloriesBurned": caloriesBurned,
  };

  String get ruleMessage {
    return rules.join('\n');
  }
  String get totalCal {
    double d = double.tryParse(caloriesBurned)??0.0;
    return d.round().toStringAsFixed(0);
  }
}

class Exercise {
  String bestSet;
  String categoryType;
  String bodyPartId;
  String bodyPartName;
  String exerciseName;
  String checkedInId;
  String exerciseId;

  Exercise({
    required this.bestSet,
    required this.categoryType,
    required this.bodyPartId,
    required this.bodyPartName,
    required this.exerciseName,
    required this.checkedInId,
    required this.exerciseId,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
    bestSet: json["BestSet"]??"",
    categoryType: json["CategoryType"]??"",
    bodyPartId: json["BodyyPartId"]??"",
    bodyPartName: json["BodyPartName"]??"",
    exerciseName: json["ExerciseName"]??"",
    checkedInId: json["CheckedInId"]??"",
    exerciseId: json["ExerciseId"]??"",
  );

  Map<String, dynamic> toJson() => {
    "BestSet": bestSet,
    "CategoryType": categoryType,
    "BodyPartId": bodyPartId,
    "ExerciseName": exerciseName,
    "CheckedInId": checkedInId,
    "ExerciseId": exerciseId,
  };
}

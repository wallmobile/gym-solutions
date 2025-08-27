import 'dart:convert';

PreviousExerciseDetails previousExerciseDetailsFromJson(String str) => PreviousExerciseDetails.fromJson(json.decode(str));

String previousExerciseDetailsToJson(PreviousExerciseDetails data) => json.encode(data.toJson());

ExerciseDetails exerciseDetailsFromJson(String str) => ExerciseDetails.fromJson(json.decode(str));

String exerciseDetailsToJson(ExerciseDetails data) => json.encode(data.toJson());

class PreviousExerciseDetails {
  List<Unit> poundageUnits;
  String recordedDate;
  String lastCheckInDate;
  List<Unit> timeUnits;
  List<Unit> distanceUnits;
  List<WorkoutSet> currentRecordLogs;
  String totalRm;
  String totalWeight;
  String logOnlyTime;
  List<Unit> caloriesUnits;
  ExerciseDetails exerciseDetails;
  List<WorkoutSet> previousRecordLogs;

  PreviousExerciseDetails({
    required this.poundageUnits,
    required this.recordedDate,
    required this.lastCheckInDate,
    required this.timeUnits,
    required this.distanceUnits,
    required this.currentRecordLogs,
    required this.totalRm,
    required this.totalWeight,
    required this.logOnlyTime,
    required this.caloriesUnits,
    required this.exerciseDetails,
    required this.previousRecordLogs,
  });

  factory PreviousExerciseDetails.fromJson(Map<String, dynamic> json) => PreviousExerciseDetails(
        poundageUnits: List<Unit>.from(json["PoundageUnits"].map((x) => Unit.fromJson(x))),
        recordedDate: json["RecordedDate"],
        lastCheckInDate: json["LastCheckInDate"],
        timeUnits: List<Unit>.from(json["TimeUnits"].map((x) => Unit.fromJson(x))),
        distanceUnits: List<Unit>.from(json["DistanceUnits"].map((x) => Unit.fromJson(x))),
        currentRecordLogs: List<WorkoutSet>.from(json["CurrentRecordLogs"].map((x) => WorkoutSet.fromJson(x))),
        totalRm: json["TotalRM"],
        totalWeight: json["TotalWeight"],
        logOnlyTime: json["LogOnlyTime"],
        caloriesUnits: List<Unit>.from(json["CaloriesUnits"].map((x) => Unit.fromJson(x))),
        exerciseDetails: ExerciseDetails.fromJson(json["ExerciseDetails"]),
        previousRecordLogs: List<WorkoutSet>.from(json["PreviousRecordLogs"].map((x) => WorkoutSet.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "PoundageUnits": List<dynamic>.from(poundageUnits.map((x) => x.toJson())),
        "RecordedDate": recordedDate,
        "LastCheckInDate": lastCheckInDate,
        "TimeUnits": List<dynamic>.from(timeUnits.map((x) => x.toJson())),
        "DistanceUnits": List<dynamic>.from(distanceUnits.map((x) => x.toJson())),
        "TotalRM": totalRm,
        "TotalWeight": totalWeight,
        "LogOnlyTime": logOnlyTime,
        "CaloriesUnits": List<dynamic>.from(caloriesUnits.map((x) => x.toJson())),
        "ExerciseDetails": exerciseDetails.toJson(),
        "PreviousRecordLogs": List<dynamic>.from(previousRecordLogs.map((x) => x.toJson())),
        "CurrentRecordLogs": List<dynamic>.from(previousRecordLogs.map((x) => x.toJson())),
      };
}

class Unit {
  String unitName;
  String unitValue;

  Unit({
    required this.unitName,
    required this.unitValue,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
        unitName: json["UnitName"],
        unitValue: json["UnitValue"],
      );

  Map<String, dynamic> toJson() => {
        "UnitName": unitName,
        "UnitValue": unitValue,
      };
}

class ExerciseDetails {
  String customerWorkoutExerciseType;
  String customerWorkoutExercise;
  String customerWorkoutId;
  String customerWorkoutSequence;
  String customerWorkoutExerciseBodyPart;
  String customerWorkoutExerciseBodyPartId;
  String exerciseGif;
  String customerWorkoutExerciseId;
  String exerciseVideo;
  String videoUrl;
  String thirdPartyVideoLink;
  String videoThumbnail;
  String exerciseName;
  String exerciseBenfits;
  String exerciseImage;
  String isSingleExercise;
  String exerciseType;
  String exerciseInstructions;
  String youtubeVideoLink;
  String bodyPart;
  String exerciseDescription;
  String exerciseTips;

  ExerciseDetails({
    required this.customerWorkoutExerciseType,
    required this.customerWorkoutExercise,
    required this.customerWorkoutId,
    required this.customerWorkoutSequence,
    required this.customerWorkoutExerciseBodyPart,
    required this.customerWorkoutExerciseBodyPartId,
    required this.exerciseGif,
    required this.customerWorkoutExerciseId,
    required this.exerciseVideo,
    required this.videoUrl,
    required this.thirdPartyVideoLink,
    required this.videoThumbnail,
    required this.exerciseName,
    required this.exerciseBenfits,
    required this.exerciseImage,
    required this.isSingleExercise,
    required this.exerciseType,
    required this.exerciseInstructions,
    required this.youtubeVideoLink,
    required this.bodyPart,
    required this.exerciseDescription,
    required this.exerciseTips,
  });

  factory ExerciseDetails.fromJson(Map<String, dynamic> json) => ExerciseDetails(
        customerWorkoutExerciseType: json["CustomerWorkoutExerciseType"] ?? '',
        customerWorkoutExercise: json["CustomerWorkoutExercise"] ?? '',
        customerWorkoutId: json["CustomerWorkoutId"] ?? '',
        customerWorkoutSequence: json["CustomerWorkoutSequence"] ?? '',
        customerWorkoutExerciseBodyPart: json["CustomerWorkoutExerciseBodyPart"] ?? '',
        customerWorkoutExerciseBodyPartId: json["CustomerWorkoutExerciseBodyPartId"] ?? '',
        exerciseGif: json["ExerciseGif"] ?? '',
        customerWorkoutExerciseId: json["CustomerWorkoutExerciseId"] ?? '',
        exerciseVideo: json["ExerciseVideo"] ?? '',
        videoUrl: json["VideoURL"] ?? '',
        thirdPartyVideoLink: json["ThirdPartyVideoLink"] ?? '',
        videoThumbnail: json["VideoThumbnail"] ?? '',
        exerciseName: json["ExerciseName"] ?? "",
        exerciseBenfits: json["ExerciseBenfits"] ?? '',
        exerciseImage: json["ExerciseImage"] ?? '',
        isSingleExercise: json["IsSingleExercise"] ?? "",
        exerciseType: json["ExerciseType"] ?? '',
        exerciseInstructions: json["ExerciseInstructions"] ?? '',
        youtubeVideoLink: json["YoutubeVideoLink"] ?? '',
        bodyPart: json["BodyPart"] ?? '',
        exerciseDescription: json["ExerciseDescription"] ?? '',
        exerciseTips: json["ExerciseTips"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "CustomerWorkoutExerciseType": customerWorkoutExerciseType,
        "CustomerWorkoutExercise": customerWorkoutExercise,
        "CustomerWorkoutId": customerWorkoutId,
        "CustomerWorkoutSequence": customerWorkoutSequence,
        "CustomerWorkoutExerciseBodyPart": customerWorkoutExerciseBodyPart,
        "CustomerWorkoutExerciseBodyPartId": customerWorkoutExerciseBodyPartId,
        "ExerciseGif": exerciseGif,
        "CustomerWorkoutExerciseId": customerWorkoutExerciseId,
        "ExerciseVideo": exerciseVideo,
        "VideoURL": videoUrl,
        "ThirdPartyVideoLink": thirdPartyVideoLink,
        "VideoThumbnail": videoThumbnail,
        "ExerciseName": exerciseName,
        "ExerciseBenfits": exerciseBenfits,
        "ExerciseImage": exerciseImage,
        "IsSingleExercise": isSingleExercise,
        "ExerciseType": exerciseType,
        "ExerciseInstructions": exerciseInstructions,
        "YoutubeVideoLink": youtubeVideoLink,
        "BodyPart": bodyPart,
        "ExerciseDescription": exerciseDescription,
        "ExerciseTips": exerciseTips,
      };
}

WorkoutSet workoutSetFromJson(String str) => WorkoutSet.fromJson(json.decode(str));

String workoutSetToJson(WorkoutSet data) => json.encode(data.toJson());

class WorkoutSet {
  String timeUnit;
  String pace;
  String time;
  String secondayTime;
  String sets;
  String calories;
  String recordId;
  String secondaryDistance;
  String caloriesUnits;
  String reps;
  String secondaryDistanceUnits;
  String exerciseName;
  String poundage;
  String distanceUnits;
  String secondayTimeUnits;
  String recordDate;
  String speedValue;
  String setType;
  String poundageUnit;
  String distance;
  String customerWorkoutSetId;
  bool isSelected;
  bool isValid;
  bool isAdded;

  WorkoutSet({
    required this.timeUnit,
    required this.pace,
    required this.time,
    required this.secondayTime,
    required this.sets,
    required this.calories,
    required this.recordId,
    required this.secondaryDistance,
    required this.caloriesUnits,
    required this.reps,
    required this.secondaryDistanceUnits,
    required this.exerciseName,
    required this.poundage,
    required this.distanceUnits,
    required this.secondayTimeUnits,
    required this.recordDate,
    required this.speedValue,
    required this.setType,
    required this.poundageUnit,
    required this.distance,
    required this.customerWorkoutSetId,
    this.isSelected = false,
    this.isAdded = false,
    this.isValid = true,
  });

  factory WorkoutSet.fromJson(Map<String, dynamic> json) => WorkoutSet(
        timeUnit: json["TimeUnit"] ?? '',
        pace: json["Pace"] ?? '',
        time: json["Time"] ?? '',
        secondayTime: json["SecondayTime"] ?? '',
        sets: json["Sets"] ?? '',
        calories: json["Calories"] ?? '',
        recordId: json["RecordId"] ?? '',
        secondaryDistance: json["SecondaryDistance"] ?? '',
        caloriesUnits: json["CaloriesUnits"] ?? '',
        reps: json["Reps"] ?? '',
        secondaryDistanceUnits: json["SecondaryDistanceUnits"] ?? '',
        exerciseName: json["ExerciseName"] ?? '',
        poundage: json["Poundage"] ?? "",
        distanceUnits: json["DistanceUnits"] ?? '',
        secondayTimeUnits: json["SecondayTimeUnits"] ?? '',
        recordDate: json["RecordDate"] ?? '',
        speedValue: json["SpeedValue"] ?? '',
        setType: json["SetType"] ?? '',
        poundageUnit: json["PoundageUnit"] ?? '',
        distance: json["Distance"] ?? '',
        customerWorkoutSetId: json["CustomerWorkoutSetId"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "TimeUnit": timeUnit,
        "Pace": pace,
        "Time": time,
        "SecondayTime": secondayTime,
        "Sets": sets,
        "Calories": calories,
        "RecordId": recordId,
        "SecondaryDistance": secondaryDistance,
        "CaloriesUnits": caloriesUnits,
        "Reps": reps,
        "SecondaryDistanceUnits": secondaryDistanceUnits,
        "ExerciseName": exerciseName,
        "Poundage": poundage,
        "DistanceUnits": distanceUnits,
        "SecondayTimeUnits": secondayTimeUnits,
        "RecordDate": recordDate,
        "SpeedValue": speedValue,
        "SetType": setType,
        "PoundageUnit": poundageUnit,
        "Distance": distance,
        "CustomerWorkoutSetId": customerWorkoutSetId,
      };

// TextEditingController get repsController {
//   return TextEditingController(text: reps);
// }
//
// TextEditingController get poundageController {
//   return TextEditingController(text: poundage);
// }
//
// TextEditingController get timeController {
//   return TextEditingController(text: time);
// }
// TextEditingController get distanceController {
//   return TextEditingController(text: distance);
// }
//
// TextEditingController get caloriesController {
//   return TextEditingController(text: calories);
// }
}

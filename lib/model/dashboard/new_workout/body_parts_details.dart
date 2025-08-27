// import 'dart:convert';

// BodyPartDetails bodyPartDetailsFromJson(String str) => BodyPartDetails.fromJson(json.decode(str));
//
// String bodyPartDetailsToJson(BodyPartDetails data) => json.encode(data.toJson());
//
// class BodyPartDetails {
//   String lastSession;
//   String isCheckedIn;
//   String isPersonlized;
//   String lastWorkoutDate;
//   String lastBodyPartWorkout;
//   String showPersonalizeCard;
//   String workoutImage;
//   String todaysBodyPartWorkoutId;
//   String checkedInId;
//   String lastBodyPartWorkoutId;
//   List<BodyPart> bodyParts;
//
//   BodyPartDetails({
//     required this.lastSession,
//     required this.isCheckedIn,
//     required this.isPersonlized,
//     required this.lastWorkoutDate,
//     required this.lastBodyPartWorkout,
//     required this.showPersonalizeCard,
//     required this.workoutImage,
//     required this.todaysBodyPartWorkoutId,
//     required this.checkedInId,
//     required this.lastBodyPartWorkoutId,
//     required this.bodyParts,
//   });
//
//   factory BodyPartDetails.fromJson(Map<String, dynamic> json) => BodyPartDetails(
//     lastSession: json["LastSession"]??'',
//     isCheckedIn: json["IsCheckedIn"]??"0",
//     isPersonlized: json["isPersonlized"]??"0",
//     lastWorkoutDate: json["LastWorkoutDate"]??"",
//     lastBodyPartWorkout: json["LastBodyPartWorkout"]??"",
//     showPersonalizeCard: json["ShowPersonalizeCard"]??"0",
//     workoutImage: json["WorkoutImage"]??'',
//     todaysBodyPartWorkoutId: json["TodaysBodyPartWorkoutId"]??"0",
//     checkedInId: json["CheckedInId"]??"0",
//     lastBodyPartWorkoutId: json["LastBodyPartWorkoutId"]??"0",
//     bodyParts: List<BodyPart>.from(json["BodyParts"].map((x) => BodyPart.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "LastSession": lastSession,
//     "IsCheckedIn": isCheckedIn,
//     "isPersonlized": isPersonlized,
//     "LastWorkoutDate": lastWorkoutDate,
//     "LastBodyPartWorkout": lastBodyPartWorkout,
//     "ShowPersonalizeCard": showPersonalizeCard,
//     "WorkoutImage": workoutImage,
//     "TodaysBodyPartWorkoutId": todaysBodyPartWorkoutId,
//     "CheckedInId": checkedInId,
//     "LastBodyPartWorkoutId": lastBodyPartWorkoutId,
//     "BodyParts": List<dynamic>.from(bodyParts.map((x) => x.toJson())),
//   };
// }

// class BodyPart {
//   String bodyPartFemaleBackImage;
//   String otherBodyPartCheckIns;
//   String bodyPartMaleBackImage;
//   String bodyPartId;
//   String femaleBodyPartCheckIns;
//   String maleBodyPartCheckIns;
//   String bodyPartName;
//   String bodyPartFemaleFrontImage;
//   String bodyPartMaleFrontImage;
//   bool isSelected;
//   bool isFront;
//
//   BodyPart({
//     required this.bodyPartFemaleBackImage,
//     required this.otherBodyPartCheckIns,
//     required this.bodyPartMaleBackImage,
//     required this.bodyPartId,
//     required this.femaleBodyPartCheckIns,
//     required this.maleBodyPartCheckIns,
//     required this.bodyPartName,
//     required this.bodyPartFemaleFrontImage,
//     required this.bodyPartMaleFrontImage,
//     this.isSelected = false,
//     this.isFront = true,
//   });
//
//   factory BodyPart.fromJson(Map<String, dynamic> json) => BodyPart(
//     bodyPartFemaleBackImage: json["BodyPartFemaleBackImage"]??"",
//     otherBodyPartCheckIns: json["OtherBodyPartCheckIns"]??"",
//     bodyPartMaleBackImage: json["BodyPartMaleBackImage"]??"",
//     bodyPartId: json["BodyPartId"]??"",
//     femaleBodyPartCheckIns: json["FemaleBodyPartCheckIns"]??'',
//     maleBodyPartCheckIns: json["MaleBodyPartCheckIns"]??"",
//     bodyPartName: json["BodyPartName"]??"",
//     bodyPartFemaleFrontImage: json["BodyPartFemaleFrontImage"]??"",
//     bodyPartMaleFrontImage: json["BodyPartMaleFrontImage"]??'',
//   );
//
//   Map<String, dynamic> toJson() => {
//     "BodyPartFemaleBackImage": bodyPartFemaleBackImage,
//     "OtherBodyPartCheckIns": otherBodyPartCheckIns,
//     "BodyPartMaleBackImage": bodyPartMaleBackImage,
//     "BodyPartId": bodyPartId,
//     "FemaleBodyPartCheckIns": femaleBodyPartCheckIns,
//     "MaleBodyPartCheckIns": maleBodyPartCheckIns,
//     "BodyPartName": bodyPartName,
//     "BodyPartFemaleFrontImage": bodyPartFemaleFrontImage,
//     "BodyPartMaleFrontImage": bodyPartMaleFrontImage,
//   };
//
//   String get path {
//     return isFront ? bodyPartMaleFrontImage : bodyPartMaleBackImage;
//   }
// }

import 'package:easy_localization/easy_localization.dart';
import 'package:strong_kiddo/main_common.dart';

class BodyPart {
  final String bodyPartId;
  final String bodyPartName;
  final String name;
  final String path;
  final String exercisesAvailable;
  final Map<String, String> displayName;
  bool isSelected;

  BodyPart({
    required this.bodyPartId,
    required this.bodyPartName,
    required this.name,
    required this.path,
    this.isSelected = false,
    required this.displayName,
    this.exercisesAvailable = '',
  });

  factory BodyPart.fromJson(Map<String, dynamic> json) => BodyPart(
        bodyPartId: json["BodyPartId"] ?? "",
        bodyPartName: json["BodyPartName"] ?? "",
        exercisesAvailable: json["ExercisesAvailable"] ?? '',
        name: json["name"] ?? '',
        path: json["path"] ?? '',
        displayName: Map<String, String>.from(json['displayName'] ?? {}),
        isSelected: false,
      );

  Map<String, dynamic> toJson() => {
        "BodyPartId": bodyPartId,
        "BodyPartName": bodyPartName,
        "ExercisesAvailable": exercisesAvailable,
        "name": name,
        "path": path,
        'displayName': displayName,
      };

  String get displayLocaleName {
    return displayName[navigatorKey.currentContext?.locale.languageCode] ?? name;
  }
}

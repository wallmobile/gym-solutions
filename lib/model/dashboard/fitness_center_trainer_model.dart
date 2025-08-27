// To parse this JSON data, do
//
//     final fitnessCenterTrainers = fitnessCenterTrainersFromJson(jsonString);

import 'dart:convert';

FitnessCenterTrainers fitnessCenterTrainersFromJson(String str) => FitnessCenterTrainers.fromJson(json.decode(str));

String fitnessCenterTrainersToJson(FitnessCenterTrainers data) => json.encode(data.toJson());

class FitnessCenterTrainers {
  List<YList> cityList;
  List<YList> categoryList;
  List<TrainersList> trainersList;

  FitnessCenterTrainers({
    required this.cityList,
    required this.categoryList,
    required this.trainersList,
  });

  factory FitnessCenterTrainers.fromJson(Map<String, dynamic> json) => FitnessCenterTrainers(
    cityList: List<YList>.from(json["CityList"].map((x) => YList.fromJson(x))),
    categoryList: List<YList>.from(json["CategoryList"].map((x) => YList.fromJson(x))),
    trainersList: List<TrainersList>.from(json["TrainersList"].map((x) => TrainersList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "CityList": List<dynamic>.from(cityList.map((x) => x.toJson())),
    "CategoryList": List<dynamic>.from(categoryList.map((x) => x.toJson())),
    "TrainersList": List<dynamic>.from(trainersList.map((x) => x.toJson())),
  };
}

class YList {
  String title;
  String id;

  YList({
    required this.title,
    required this.id,
  });

  factory YList.fromJson(Map<String, dynamic> json) => YList(
    title: json["Title"],
    id: json["Id"],
  );

  Map<String, dynamic> toJson() => {
    "Title": title,
    "Id": id,
  };
}


/*
*
* "TrainerMotivationMsg": "Train like beast look like a beauty!",
        "TrainerExperience": "",
        "TrainerUserId": "2279139",
        "TrainerPhoneNo": "2000120001",
        "TrainerProfilePic": "https://www.yourdigitallift.com/static/",
        "TrainerId": "16752",
        "TrainerDesignation": "YI",
        "TrainerSpecialisation": "Personal Training / Nutrition",
        "TrainerRatings": "0",
        "TrainerExperienceUnits": "yrs",
        "TrainerName": "parth darbar",
        "TrainerRatingsCount": "0"
* */

class TrainersList {
  String trainerProfilePic;
  String trainerMotivationMsg;
  String trainerPhoneNo;
  String trainerUserId;
  String trainerExperience;
  String trainerSpecialisation;
  String trainerRatingsCount;
  String trainerRatings;
  TrainerExperienceUnits trainerExperienceUnits;
  TrainerDesignation trainerDesignation;
  String trainerName;
  String trainerId;

  TrainersList({
    required this.trainerProfilePic,
    required this.trainerMotivationMsg,
    required this.trainerPhoneNo,
    required this.trainerUserId,
    required this.trainerExperience,
    required this.trainerSpecialisation,
    required this.trainerRatingsCount,
    required this.trainerRatings,
    required this.trainerExperienceUnits,
    required this.trainerDesignation,
    required this.trainerName,
    required this.trainerId,
  });

  factory TrainersList.fromJson(Map<String, dynamic> json) => TrainersList(
    trainerProfilePic: json["TrainerProfilePic"],
    trainerMotivationMsg: json["TrainerMotivationMsg"],
    trainerPhoneNo: json["TrainerPhoneNo"],
    trainerUserId: json["TrainerUserId"],
    trainerExperience: json["TrainerExperience"],
    trainerSpecialisation: json["TrainerSpecialisation"],
    trainerRatingsCount: json["TrainerRatingsCount"],
    trainerRatings: json["TrainerRatings"],
    trainerExperienceUnits: trainerExperienceUnitsValues.map[json["TrainerExperienceUnits"]]!,
    trainerDesignation: trainerDesignationValues.map[json["TrainerDesignation"]]!,
    trainerName: json["TrainerName"],
    trainerId: json["TrainerId"],
  );

  Map<String, dynamic> toJson() => {
    "TrainerProfilePic": trainerProfilePic,
    "TrainerMotivationMsg": trainerMotivationMsg,
    "TrainerPhoneNo": trainerPhoneNo,
    "TrainerUserId": trainerUserId,
    "TrainerExperience": trainerExperience,
    "TrainerSpecialisation": trainerSpecialisation,
    "TrainerRatingsCount": trainerRatingsCount,
    "TrainerRatings": trainerRatings,
    "TrainerExperienceUnits": trainerExperienceUnitsValues.reverse[trainerExperienceUnits],
    "TrainerDesignation": trainerDesignationValues.reverse[trainerDesignation],
    "TrainerName": trainerName,
    "TrainerId": trainerId,
  };
}

enum TrainerDesignation {
  CH,
  GT,
  HT,
  NT,
  PSY,
  PT,
  YI
}

final trainerDesignationValues = EnumValues({
  "CH": TrainerDesignation.CH,
  "GT": TrainerDesignation.GT,
  "HT": TrainerDesignation.HT,
  "NT": TrainerDesignation.NT,
  "PSY": TrainerDesignation.PSY,
  "PT": TrainerDesignation.PT,
  "YI": TrainerDesignation.YI
});

enum TrainerExperienceUnits {
  YRS
}

final trainerExperienceUnitsValues = EnumValues({
  "yrs": TrainerExperienceUnits.YRS
});

enum TrainerMotivationMsg {
  AMAZING_BODY_BUILDER_WITH_SCIENTIFIC_KNOWLEDGE,
  CERTIFIED_TRAINER_WITH_20_YEARS_OF_EXPERIENCE,
  LOVE_YOURSELF,
  TRAIN_LIKE_BEAST_LOOK_LIKE_A_BEAUTY
}

final trainerMotivationMsgValues = EnumValues({
  "amazing body builder with scientific knowledge": TrainerMotivationMsg.AMAZING_BODY_BUILDER_WITH_SCIENTIFIC_KNOWLEDGE,
  "certified trainer with 20 years of experience": TrainerMotivationMsg.CERTIFIED_TRAINER_WITH_20_YEARS_OF_EXPERIENCE,
  "LOVE YOURSELF": TrainerMotivationMsg.LOVE_YOURSELF,
  "Train like beast look like a beauty!": TrainerMotivationMsg.TRAIN_LIKE_BEAST_LOOK_LIKE_A_BEAUTY
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
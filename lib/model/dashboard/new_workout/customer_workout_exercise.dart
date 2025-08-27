import 'dart:convert';

import 'package:strong_kiddo/utils/app_string.dart';

CustomerWorkoutExerciseData customerWorkoutExerciseDataFromJson(String str) => CustomerWorkoutExerciseData.fromJson(json.decode(str));

String customerWorkoutExerciseDataToJson(CustomerWorkoutExerciseData data) => json.encode(data.toJson());

ExerciseData exerciseDataFromJson(String str) => ExerciseData.fromJson(json.decode(str));

String exerciseDataToJson(ExerciseData data) => json.encode(data.toJson());

class ExerciseData {
  String assessmentImage;
  String appliedBodyPartFilters;
  String filters;
  String totalCount;
  List<Promotion> promotions;
  String assessmentBodyPartId;
  List<RoundInfo> roundInfo;
  List<BodyPartFilter> bodyPartFilters;
  List<CustomerWorkoutExercise> customerWorkoutData;
  String exerciseViewType;
  String appliedFilters;

  ExerciseData({
    required this.assessmentImage,
    required this.appliedBodyPartFilters,
    required this.filters,
    required this.promotions,
    required this.assessmentBodyPartId,
    required this.roundInfo,
    required this.bodyPartFilters,
    required this.customerWorkoutData,
    required this.exerciseViewType,
    required this.appliedFilters,
    required this.totalCount,
  });

  factory ExerciseData.fromJson(Map<String, dynamic> json) => ExerciseData(
        assessmentImage: json["AssessmentImage"] ?? "",
        appliedBodyPartFilters: json["AppliedBodyPartFilters"] ?? "",
        filters: json["Filters"] ?? "",
        promotions: List<Promotion>.from(json["Promotions"].map((x) => Promotion.fromJson(x))),
        assessmentBodyPartId: json["AssessmentBodyPartId"] ?? "",
        roundInfo: json.containsKey("RoundInfo") ? List<RoundInfo>.from(json["RoundInfo"].map((x) => RoundInfo.fromJson(x))) : [],
        bodyPartFilters: List<BodyPartFilter>.from(json["BodyPartFilters"].map((x) => BodyPartFilter.fromJson(x))),
        customerWorkoutData: List<CustomerWorkoutExercise>.from(json["CustomerWorkoutData"].map((x) => CustomerWorkoutExercise.fromJson(x))),
        exerciseViewType: json["ExerciseViewType"] ?? "",
        appliedFilters: json["AppliedFilters"] ?? "",
        totalCount: json["TotalCount"] ?? "0",
      );

  Map<String, dynamic> toJson() => {
        "AssessmentImage": assessmentImage,
        "AppliedBodyPartFilters": appliedBodyPartFilters,
        "Filters": filters,
        "Promotions": List<dynamic>.from(promotions.map((x) => x.toJson())),
        "AssessmentBodyPartId": assessmentBodyPartId,
        "RoundInfo": List<RoundInfo>.from(roundInfo.map((x) => x.toJson())),
        "BodyPartFilters": List<dynamic>.from(bodyPartFilters.map((x) => x.toJson())),
        "CustomerWorkoutData": List<dynamic>.from(customerWorkoutData.map((x) => x.toJson())),
        "ExerciseViewType": exerciseViewType,
        "AppliedFilters": appliedFilters,
      };
}

class BodyPartFilter {
  String bodyPartName;
  String bodyPartId;

  BodyPartFilter({
    required this.bodyPartName,
    required this.bodyPartId,
  });

  factory BodyPartFilter.fromJson(Map<String, dynamic> json) => BodyPartFilter(
        bodyPartName: json["BodyPartName"] ?? "",
        bodyPartId: json["BodyPartId"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "BodyPartName": bodyPartName,
        "BodyPartId": bodyPartId,
      };
}

class CustomerWorkoutExerciseData {
  String exerciseViewType;
  String dayNotes;
  String appliedBodyPartFilters;
  List<dynamic> bodyPartFilters;
  List<EUnit> poundageUnits;
  String checkedInId;
  List<dynamic> promotions;
  String appliedFilters;
  String checkinTimeFormated;
  String checkinTime;
  List<EUnit> timeUnits;
  List<RoundInfo> roundInfo;
  String canAutoPlay;
  String filters;
  List<CustomerWorkoutExercise> customerWorkoutExercise;

  CustomerWorkoutExerciseData({
    required this.exerciseViewType,
    required this.dayNotes,
    required this.appliedBodyPartFilters,
    required this.bodyPartFilters,
    required this.poundageUnits,
    required this.checkedInId,
    required this.promotions,
    required this.appliedFilters,
    required this.checkinTimeFormated,
    required this.checkinTime,
    required this.timeUnits,
    required this.roundInfo,
    required this.canAutoPlay,
    required this.filters,
    required this.customerWorkoutExercise,
  });

  factory CustomerWorkoutExerciseData.fromJson(Map<String, dynamic> json) => CustomerWorkoutExerciseData(
        exerciseViewType: json["ExerciseViewType"] ?? '',
        dayNotes: json["DayNotes"] ?? '',
        appliedBodyPartFilters: json["AppliedBodyPartFilters"] ?? '',
        bodyPartFilters: List<dynamic>.from(json["BodyPartFilters"].map((x) => x)),
        poundageUnits: List<EUnit>.from(json["PoundageUnits"].map((x) => EUnit.fromJson(x))),
        checkedInId: json["CheckedInId"] ?? '',
        promotions: List<dynamic>.from(json["Promotions"].map((x) => x)),
        appliedFilters: json["AppliedFilters"] ?? '',
        checkinTimeFormated: json["CheckinTimeFormated"] ?? "",
        checkinTime: json["CheckinTime"] ?? '',
        timeUnits: List<EUnit>.from(json["TimeUnits"].map((x) => EUnit.fromJson(x))),
        roundInfo: json.containsKey("RoundInfo") ? List<RoundInfo>.from(json["RoundInfo"].map((x) => RoundInfo.fromJson(x))) : [],
        canAutoPlay: json["CanAutoPlay"] ?? '',
        filters: json["Filters"] ?? '',
        customerWorkoutExercise: List<CustomerWorkoutExercise>.from(json["CustomerWorkoutExercise"].map((x) => CustomerWorkoutExercise.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ExerciseViewType": exerciseViewType,
        "DayNotes": dayNotes,
        "AppliedBodyPartFilters": appliedBodyPartFilters,
        "BodyPartFilters": List<dynamic>.from(bodyPartFilters.map((x) => x)),
        "PoundageUnits": List<dynamic>.from(poundageUnits.map((x) => x.toJson())),
        "CheckedInId": checkedInId,
        "Promotions": List<dynamic>.from(promotions.map((x) => x)),
        "AppliedFilters": appliedFilters,
        "CheckinTimeFormated": checkinTimeFormated,
        "CheckinTime": checkinTime,
        "TimeUnits": List<dynamic>.from(timeUnits.map((x) => x.toJson())),
        "RoundInfo": List<dynamic>.from(roundInfo.map((x) => x.toJson())),
        "CanAutoPlay": canAutoPlay,
        "Filters": filters,
        "CustomerWorkoutExercise": List<dynamic>.from(customerWorkoutExercise.map((x) => x.toJson())),
      };
}

class CustomerWorkoutExercise {
  String customerMaxWeight;
  String customerMinWeight;
  String customerRoundUnit;
  String customerWeightUnit;
  String customerWorkoutDay;
  String customerWorkoutDayCount;
  String customerWorkoutDayValue;
  String customerWorkoutExercise;
  String customerWorkoutExerciseBodyPart;
  String customerWorkoutExerciseBodyPartId;
  String customerWorkoutExerciseId;
  String customerWorkoutExerciseMaxReps;
  String customerWorkoutExerciseReps;
  String customerWorkoutExerciseSets;
  String customerWorkoutExerciseTime;
  String customerWorkoutExerciseType;
  String customerWorkoutId;
  String exerciseNotes;
  String customerWorkoutSequence;
  String customerWorkoutSetId;
  String exerciseGif;
  String exerciseImage;
  String exerciseVideo;
  String exerciseVideoUrl;
  String isSingleExercise;
  String setType;
  String logOnlyTime;
  String thirdPartyVideoLink;
  String videoThumbnail;
  String videoUrl;
  String youtubeVideoLink;
  String noOfSets;
  bool isFavorite;
  bool isMyExercise;
  bool isTrainer;

  CustomerWorkoutExercise({
    required this.customerWorkoutSequence,
    required this.customerWorkoutDayCount,
    required this.customerWorkoutExerciseReps,
    required this.customerRoundUnit,
    required this.customerMinWeight,
    required this.thirdPartyVideoLink,
    required this.customerWorkoutExerciseId,
    required this.customerWorkoutDayValue,
    required this.videoThumbnail,
    required this.exerciseNotes,
    required this.customerWorkoutId,
    required this.setType,
    required this.customerWorkoutExerciseSets,
    required this.customerWorkoutExercise,
    required this.customerWorkoutExerciseMaxReps,
    required this.customerWorkoutExerciseBodyPart,
    required this.customerWorkoutDay,
    required this.isSingleExercise,
    required this.exerciseGif,
    required this.customerWorkoutExerciseBodyPartId,
    required this.videoUrl,
    required this.customerWorkoutExerciseTime,
    required this.customerMaxWeight,
    required this.customerWorkoutExerciseType,
    required this.customerWeightUnit,
    required this.youtubeVideoLink,
    required this.logOnlyTime,
    required this.customerWorkoutSetId,
    required this.exerciseImage,
    required this.exerciseVideo,
    required this.exerciseVideoUrl,
    required this.noOfSets,
    this.isFavorite = false,
    this.isMyExercise = false,
    this.isTrainer = false,
  });

  factory CustomerWorkoutExercise.fromJson(Map<String, dynamic> json) => CustomerWorkoutExercise(
        customerWorkoutSequence: json["CustomerWorkoutSequence"] ?? '',
        customerWorkoutDayCount: json["CustomerWorkoutDayCount"] ?? '',
        customerWorkoutExerciseReps: json["CustomerWorkoutExerciseReps"] ?? '',
        customerRoundUnit: json["CustomerRoundUnit"] ?? '',
        customerMinWeight: json["CustomerMinWeight"] ?? '',
        thirdPartyVideoLink: json["ThirdPartyVideoLink"] ?? '',
        customerWorkoutExerciseId: json["CustomerWorkoutExerciseId"] ?? '',
        customerWorkoutDayValue: json["CustomerWorkoutDayValue"] ?? '',
        videoThumbnail: json["VideoThumbnail"] ?? '',
        exerciseNotes: json["ExerciseNotes"] ?? '',
        customerWorkoutId: json["CustomerWorkoutId"] ?? '',
        setType: json["SetType"] ?? '',
        customerWorkoutExerciseSets: json["CustomerWorkoutExerciseSets"] ?? '',
        customerWorkoutExercise: json["CustomerWorkoutExercise"] ?? '',
        customerWorkoutExerciseMaxReps: json["CustomerWorkoutExerciseMaxReps"] ?? '',
        customerWorkoutExerciseBodyPart: json["CustomerWorkoutExerciseBodyPart"] ?? '',
        customerWorkoutDay: json["CustomerWorkoutDay"] ?? '',
        isSingleExercise: json["IsSingleExercise"] ?? '',
        exerciseGif: json["ExerciseGif"] ?? '',
        customerWorkoutExerciseBodyPartId: json["CustomerWorkoutExerciseBodyPartId"] ?? '',
        videoUrl: json["VideoURL"] ?? '',
        customerWorkoutExerciseTime: json["CustomerWorkoutExerciseTime"] ?? '',
        customerMaxWeight: json["CustomerMaxWeight"] ?? '',
        customerWorkoutExerciseType: json["CustomerWorkoutExerciseType"] ?? '',
        customerWeightUnit: json["CustomerWeightUnit"] ?? '',
        youtubeVideoLink: json["YoutubeVideoLink"] ?? '',
        logOnlyTime: json["logOnlyTime"] ?? '',
        customerWorkoutSetId: json["logOnlyTime"] ?? '',
        exerciseImage: json["ExerciseImage"] ?? '',
        exerciseVideo: json["ExerciseVideo"] ?? '',
        exerciseVideoUrl: json["ExerciseVideoUrl"] ?? '',
        noOfSets: json['NoOfSets'] ?? '',
        isFavorite: json['IsFavorite'] == '1',
        isMyExercise: json['MyExercise'] == '1',
        isTrainer: json['IsTrainerExercise'] == '1',
      );

  Map<String, dynamic> toJson() => {
        "CustomerWorkoutSequence": customerWorkoutSequence,
        "CustomerWorkoutDayCount": customerWorkoutDayCount,
        "CustomerWorkoutExerciseReps": customerWorkoutExerciseReps,
        "CustomerRoundUnit": customerRoundUnit,
        "CustomerMinWeight": customerMinWeight,
        "ThirdPartyVideoLink": thirdPartyVideoLink,
        "CustomerWorkoutExerciseId": customerWorkoutExerciseId,
        "CustomerWorkoutDayValue": customerWorkoutDayValue,
        "VideoThumbnail": videoThumbnail,
        "ExerciseNotes": exerciseNotes,
        "CustomerWorkoutId": customerWorkoutId,
        "SetType": setType,
        "CustomerWorkoutExerciseSets": customerWorkoutExerciseSets,
        "CustomerWorkoutExercise": customerWorkoutExercise,
        "CustomerWorkoutExerciseMaxReps": customerWorkoutExerciseMaxReps,
        "CustomerWorkoutExerciseBodyPart": customerWorkoutExerciseBodyPart,
        "CustomerWorkoutDay": customerWorkoutDay,
        "IsSingleExercise": isSingleExercise,
        "ExerciseGif": exerciseGif,
        "CustomerWorkoutExerciseBodyPartId": customerWorkoutExerciseBodyPartId,
        "VideoURL": videoUrl,
        "CustomerWorkoutExerciseTime": customerWorkoutExerciseTime,
        "CustomerMaxWeight": customerMaxWeight,
        "CustomerWorkoutExerciseType": customerWorkoutExerciseType,
        "CustomerWeightUnit": customerWeightUnit,
        "YoutubeVideoLink": youtubeVideoLink,
        "logOnlyTime": logOnlyTime,
        "CustomerWorkoutSetId": customerWorkoutSetId,
        "ExerciseImage": exerciseImage,
        "ExerciseVideo": exerciseVideo,
        "ExerciseVideoUrl": exerciseVideoUrl,
        "NoOfSets": noOfSets,
        "IsFavorite": isFavorite ? '1' : '0',
        "MyExercise": isMyExercise ? '1' : '0',
        "IsTrainerExercise": isTrainer ? '1' : '0',
      };

  bool get isGif {
    return exerciseGif.contains('.gif') || exerciseGif.endsWith('.gif');
  }

  String get imageUrl {
    if (videoUrl.isNotEmpty) {
      return videoUrl;
    } else if (exerciseVideoUrl.isNotEmpty) {
      return exerciseVideoUrl.trim();
    } else if (youtubeVideoLink.isNotEmpty) {
      return youtubeVideoLink.trim();
    } else if (thirdPartyVideoLink.isNotEmpty) {
      return thirdPartyVideoLink.trim();
    } else if (exerciseGif.isNotEmpty) {
      return exerciseGif.trim();
    } else if (exerciseImage.isNotEmpty) {
      return exerciseImage.trim();
    }
    return AppString.noImageFound;
  }

  String get thumbnail {
    if (exerciseGif.isNotEmpty) {
      return exerciseGif.trim();
    } else if (exerciseImage.isNotEmpty) {
      return exerciseImage.trim();
    }
    return AppString.noImageFound;
  }
}

class EUnit {
  String unitValue;
  String unitName;

  EUnit({
    required this.unitValue,
    required this.unitName,
  });

  factory EUnit.fromJson(Map<String, dynamic> json) => EUnit(
        unitValue: json["UnitValue"] ?? "",
        unitName: json["UnitName"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "UnitValue": unitValue,
        "UnitName": unitName,
      };
}

class RoundInfo {
  String roundName;

  RoundInfo({
    required this.roundName,
  });

  factory RoundInfo.fromJson(Map<String, dynamic> json) => RoundInfo(
        roundName: json["RoundName"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "RoundName": roundName,
      };
}

class Promotion {
  String link;
  String body;
  String actionTitle;
  String webUrl;
  String image;
  String subTitle;
  String promoId;
  String description;
  String categoryId;
  String appendData;
  String isExternalLink;
  String smallPicture;
  String title;
  String trainerId;

  Promotion({
    required this.link,
    required this.body,
    required this.actionTitle,
    required this.webUrl,
    required this.image,
    required this.subTitle,
    required this.promoId,
    required this.description,
    required this.categoryId,
    required this.appendData,
    required this.isExternalLink,
    required this.smallPicture,
    required this.title,
    required this.trainerId,
  });

  factory Promotion.fromJson(Map<String, dynamic> json) => Promotion(
        link: json["Link"] ?? "",
        body: json["Body"] ?? "",
        actionTitle: json["ActionTitle"] ?? "",
        webUrl: json["WebURL"] ?? "",
        image: json["Image"] ?? "",
        subTitle: json["SubTitle"] ?? "",
        promoId: json["PromoId"] ?? "",
        description: json["Description"] ?? "",
        categoryId: json["CategoryId"] ?? "",
        appendData: json["AppendData"] ?? "",
        isExternalLink: json["IsExternalLink"] ?? "",
        smallPicture: json["SmallPicture"] ?? "",
        title: json["Title"] ?? "",
        trainerId: json["TrainerId"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "Link": link,
        "Body": body,
        "ActionTitle": actionTitle,
        "WebURL": webUrl,
        "Image": image,
        "SubTitle": subTitle,
        "PromoId": promoId,
        "Description": description,
        "CategoryId": categoryId,
        "AppendData": appendData,
        "IsExternalLink": isExternalLink,
        "SmallPicture": smallPicture,
        "Title": title,
        "TrainerId": trainerId,
      };
}

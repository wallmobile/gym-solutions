// To parse this JSON data, do
//
//     final trainerMultipleBranchesModel = trainerMultipleBranchesModelFromJson(jsonString);

import 'dart:convert';

TrainerMultipleBranchesModel trainerMultipleBranchesModelFromJson(String str) => TrainerMultipleBranchesModel.fromJson(json.decode(str));

String trainerMultipleBranchesModelToJson(TrainerMultipleBranchesModel data) => json.encode(data.toJson());

class TrainerMultipleBranchesModel {
  List<FitnessCenterList>? fitnessCenterList;

  TrainerMultipleBranchesModel({this.fitnessCenterList});

  TrainerMultipleBranchesModel.fromJson(Map<String, dynamic> json) {
    if (json['FitnessCenterList'] != null) {
      fitnessCenterList = <FitnessCenterList>[];
      json['FitnessCenterList'].forEach((v) {
        fitnessCenterList!.add(FitnessCenterList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (fitnessCenterList != null) {
      data['FitnessCenterList'] =
          fitnessCenterList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FitnessCenterList {
  String? fitnessCenterName;
  String? fitnessLocality;
  String? trainerId;
  String? payload;
  String? notificationCount;
  String? fitnessCenterLogo;

  FitnessCenterList(
      {this.fitnessCenterName,
        this.fitnessLocality,
        this.trainerId,
        this.payload,
        this.notificationCount,
        this.fitnessCenterLogo});

  FitnessCenterList.fromJson(Map<String, dynamic> json) {
    fitnessCenterName = json['FitnessCenterName'];
    fitnessLocality = json['FitnessLocality'];
    trainerId = json['TrainerId'];
    payload = json['Payload'];
    notificationCount = json['NotificationCount'];
    fitnessCenterLogo = json['FitnessCenterLogo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FitnessCenterName'] = fitnessCenterName;
    data['FitnessLocality'] = fitnessLocality;
    data['TrainerId'] = trainerId;
    data['Payload'] = payload;
    data['NotificationCount'] = notificationCount;
    data['FitnessCenterLogo'] = fitnessCenterLogo;
    return data;
  }
}

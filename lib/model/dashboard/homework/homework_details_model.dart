// To parse this JSON data, do
//
//     final homeWorkDetailsModel = homeWorkDetailsModelFromJson(jsonString);

import 'dart:convert';

HomeWorkDetailsModel homeWorkDetailsModelFromJson(String str) => HomeWorkDetailsModel.fromJson(json.decode(str));

String homeWorkDetailsModelToJson(HomeWorkDetailsModel data) => json.encode(data.toJson());

class HomeWorkDetailsModel {
  String description;
  String name;
  String image;
  String challengeId;
  String termsConditions;
  String video;
  String showTabLayout;
  String freeUsersCanViewBoard;

  HomeWorkDetailsModel({
    required this.description,
    required this.name,
    required this.image,
    required this.challengeId,
    required this.termsConditions,
    required this.video,
    required this.showTabLayout,
    required this.freeUsersCanViewBoard,
  });

  factory HomeWorkDetailsModel.fromJson(Map<String, dynamic> json) => HomeWorkDetailsModel(
    description: json["Description"] ?? '',
    name: json["Name"] ?? '',
    image: json["Image"] ?? '',
    challengeId: json["ChallengeId"] ?? '',
    termsConditions: json["TermsConditions"] ?? '',
    video: json["Video"] ?? '',
    showTabLayout: json["ShowTabLayout"] ?? '',
    freeUsersCanViewBoard: json["FreeUsersCanViewBoard"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Description": description,
    "Name": name,
    "Image": image,
    "ChallengeId": challengeId,
    "TermsConditions": termsConditions,
    "Video": video,
    "ShowTabLayout": showTabLayout,
    "FreeUsersCanViewBoard": freeUsersCanViewBoard,
  };
}

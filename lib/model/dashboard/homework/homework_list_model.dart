// To parse this JSON data, do
//
//     final homeWorkListModel = homeWorkListModelFromJson(jsonString);

import 'dart:convert';

HomeWorkListModel homeWorkListModelFromJson(String str) => HomeWorkListModel.fromJson(json.decode(str));

String homeWorkListModelToJson(HomeWorkListModel data) => json.encode(data.toJson());

class HomeWorkListModel {
  List<Challenge> challenges;

  HomeWorkListModel({
    required this.challenges,
  });

  factory HomeWorkListModel.fromJson(Map<String, dynamic> json) => HomeWorkListModel(
    challenges: List<Challenge>.from(json["Challenges"].map((x) => Challenge.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Challenges": List<dynamic>.from(challenges.map((x) => x.toJson())),
  };
}

class Challenge {
  String id;
  String image;
  String showTabLayout;
  String challengeName;

  Challenge({
    required this.id,
    required this.image,
    required this.showTabLayout,
    required this.challengeName,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) => Challenge(
    id: json["Id"],
    image: json["Image"],
    showTabLayout: json["ShowTabLayout"],
    challengeName: json["ChallengeName"],
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "Image": image,
    "ShowTabLayout": showTabLayout,
    "ChallengeName": challengeName,
  };
}

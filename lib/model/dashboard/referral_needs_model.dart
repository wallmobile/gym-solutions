// To parse this JSON data, do
//
//     final referralNeedsModel = referralNeedsModelFromJson(jsonString);

import 'dart:convert';

ReferralNeedsModel referralNeedsModelFromJson(String str) => ReferralNeedsModel.fromJson(json.decode(str));

String referralNeedsModelToJson(ReferralNeedsModel data) => json.encode(data.toJson());

class ReferralNeedsModel {
  List<GiveReferralNeedList> giveReferralNeedList;

  ReferralNeedsModel({
    this.giveReferralNeedList = const [],
  });

  factory ReferralNeedsModel.fromJson(Map<String, dynamic> json) => ReferralNeedsModel(
    giveReferralNeedList: json["GiveReferralNeedList"] == null ? [] : List<GiveReferralNeedList>.from(json["GiveReferralNeedList"]!.map((x) => GiveReferralNeedList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "GiveReferralNeedList": List<dynamic>.from(giveReferralNeedList.map((x) => x.toJson())),
  };
}

class GiveReferralNeedList {
  String referralNeedId;
  String referralNeedTitle;

  GiveReferralNeedList({
    this.referralNeedId = '',
    this.referralNeedTitle = '',
  });

  factory GiveReferralNeedList.fromJson(Map<String, dynamic> json) => GiveReferralNeedList(
    referralNeedId: json["ReferralNeedId"] ?? '',
    referralNeedTitle: json["ReferralNeedTitle"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "ReferralNeedId": referralNeedId,
    "ReferralNeedTitle": referralNeedTitle,
  };
}

// To parse this JSON data, do
//
//     final communityPosLikeModel = communityPosLikeModelFromJson(jsonString);

import 'dart:convert';

CommunityPosLikeModel communityPosLikeModelFromJson(String str) => CommunityPosLikeModel.fromJson(json.decode(str));

String communityPosLikeModelToJson(CommunityPosLikeModel data) => json.encode(data.toJson());

class CommunityPosLikeModel {
  List<AllMember> allMembers;
  String totalMembers;
  CommunityPosLikeModel({
    required this.allMembers,
    required this.totalMembers,
  });

  factory CommunityPosLikeModel.fromJson(Map<String, dynamic> json) => CommunityPosLikeModel(
    allMembers: List<AllMember>.from(json["AllMembers"].map((x) => AllMember.fromJson(x))),
    totalMembers: json["TotalMembers"],
  );


  Map<String, dynamic> toJson() => {
    "AllMembers": List<dynamic>.from(allMembers.map((x) => x.toJson())),
    "TotalMembers": totalMembers,
  };
}

class AllMember {
  String memberUserId;
  String memberType;
  String mutualStatus;
  String memberProfilePic;
  String memberCreatedAt;
  String memberName;

  AllMember({
    required this.memberUserId,
    required this.memberType,
    required this.mutualStatus,
    required this.memberProfilePic,
    required this.memberCreatedAt,
    required this.memberName,
  });

  factory AllMember.fromJson(Map<String, dynamic> json) => AllMember(
    memberUserId: json["MemberUserId"],
    memberType: json["MemberType"],
    mutualStatus: json["MutualStatus"],
    memberProfilePic: json["MemberProfilePic"],
    memberCreatedAt: json["MemberCreatedAt"],
    memberName: json["MemberName"],
  );

  Map<String, dynamic> toJson() => {
    "MemberUserId": memberUserId,
    "MemberType": memberType,
    "MutualStatus": mutualStatus,
    "MemberProfilePic": memberProfilePic,
    "MemberCreatedAt": memberCreatedAt,
    "MemberName": memberName,
  };
}

// To parse this JSON data, do
//
//     final challengeLeaderBoardModel = challengeLeaderBoardModelFromJson(jsonString);

import 'dart:convert';

ChallengeLeaderBoardModel challengeLeaderBoardModelFromJson(String str) => ChallengeLeaderBoardModel.fromJson(json.decode(str));

String challengeLeaderBoardModelToJson(ChallengeLeaderBoardModel data) => json.encode(data.toJson());

class ChallengeLeaderBoardModel {
  String? challengeTeamName;
  String? totalCount;
  List<ChallengeLeaders>? challengeLeaders;
  ChallengeLeaders? playerOfTheDay;
  String errorMessage = "";

  ChallengeLeaderBoardModel(
      {this.challengeTeamName,
        this.totalCount,
        this.challengeLeaders,
        this.playerOfTheDay});

  ChallengeLeaderBoardModel.fromJson(Map<String, dynamic> json) {
    challengeTeamName = json['ChallengeTeamName'];
    totalCount = json['TotalCount'];
    if (json['ChallengeLeaders'] != null) {
      challengeLeaders = <ChallengeLeaders>[];
      json['ChallengeLeaders'].forEach((v) {
        challengeLeaders!.add(ChallengeLeaders.fromJson(v));
      });
    }
    playerOfTheDay = json['PlayerOfTheDay'] != null
        ? ChallengeLeaders.fromJson(json['PlayerOfTheDay'])
        : null;
  }

  ChallengeLeaderBoardModel.withError(String errorMessage)
  {
    errorMessage = errorMessage;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ChallengeTeamName'] = challengeTeamName;
    data['TotalCount'] = totalCount;
    if (challengeLeaders != null) {
      data['ChallengeLeaders'] =
          challengeLeaders!.map((v) => v.toJson()).toList();
    }
    if (playerOfTheDay != null) {
      data['PlayerOfTheDay'] = playerOfTheDay!.toJson();
    }
    return data;
  }
}

class ChallengeLeaders {
  String? memberPoint;
  String? memberCreatedAt;
  String? memberProfilePic;
  String? memberRank;
  String? memberName;
  String? memberUserId;
  String? memberType;

  ChallengeLeaders(
      {this.memberPoint,
        this.memberCreatedAt,
        this.memberProfilePic,
        this.memberRank,
        this.memberName,
        this.memberUserId,
        this.memberType});

  ChallengeLeaders.fromJson(Map<String, dynamic> json) {
    memberPoint = json['MemberPoint'];
    memberCreatedAt = json['MemberCreatedAt'];
    memberProfilePic = json['MemberProfilePic'];
    memberRank = json['MemberRank'];
    memberName = json['MemberName'];
    memberUserId = json['MemberUserId'];
    memberType = json['MemberType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['MemberPoint'] = memberPoint;
    data['MemberCreatedAt'] = memberCreatedAt;
    data['MemberProfilePic'] = memberProfilePic;
    data['MemberRank'] = memberRank;
    data['MemberName'] = memberName;
    data['MemberUserId'] = memberUserId;
    data['MemberType'] = memberType;
    return data;
  }
}
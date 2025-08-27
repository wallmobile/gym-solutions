import 'dart:convert';

ChallengeBoardModel challengeBoardModelFromJson(String str) => ChallengeBoardModel.fromJson(json.decode(str));

String challengeBoardModelToJson(ChallengeBoardModel data) => json.encode(data.toJson());
class ChallengeBoardModel {
  String? totalCount;
  List<ChallengeBoard>? challengeBoard;
  String? totalClap;
  String? image;
  String? rank;
  String? challengeName;
  String errorMessage = '';

  ChallengeBoardModel(
      {this.totalCount,
        this.challengeBoard,
        this.totalClap,
        this.image,
        this.rank,
        this.challengeName});

  ChallengeBoardModel.fromJson(Map<String, dynamic> json) {
    totalCount = json['TotalCount'];
    if (json['ChallengeBoard'] != null) {
      challengeBoard = <ChallengeBoard>[];
      json['ChallengeBoard'].forEach((v) {
        challengeBoard!.add(ChallengeBoard.fromJson(v));
      });
    }
    totalClap = json['TotalClap'];
    image = json['Image'];
    rank = json['Rank'];
    challengeName = json['ChallengeName'];
  }


  ChallengeBoardModel.withError(String errorMessage)
  {
    errorMessage = errorMessage;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TotalCount'] = totalCount;
    if (challengeBoard != null) {
      data['ChallengeBoard'] =
          challengeBoard!.map((v) => v.toJson()).toList();
    }
    data['TotalClap'] = totalClap;
    data['Image'] = image;
    data['Rank'] = rank;
    data['ChallengeName'] = challengeName;
    return data;
  }
}

class ChallengeBoard {
  String? userProfilePic;
  String? userType;
  String? postId;
  String? image;
  String? duration;
  String? s24HrsTime;
  String? taskName;
  String? comment;
  String? description;
  String? date;
  String? video;
  String? time;
  String? userId;
  String? status;
  String? userName;
  String? clap;

  ChallengeBoard(
      {this.userProfilePic,
        this.userType,
        this.postId,
        this.image,
        this.duration,
        this.s24HrsTime,
        this.taskName,
        this.comment,
        this.description,
        this.date,
        this.video,
        this.time,
        this.userId,
        this.status,
        this.userName,
        this.clap});

  ChallengeBoard.fromJson(Map<String, dynamic> json) {
    userProfilePic = json['UserProfilePic'];
    userType = json['UserType'];
    postId = json['PostId'];
    image = json['Image'];
    duration = json['Duration'];
    s24HrsTime = json['24HrsTime'];
    taskName = json['TaskName'];
    comment = json['Comment'];
    description = json['Description'];
    date = json['Date'];
    video = json['Video'];
    time = json['Time'];
    userId = json['UserId'];
    status = json['Status'];
    userName = json['UserName'];
    clap = json['Clap'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserProfilePic'] = userProfilePic;
    data['UserType'] = userType;
    data['PostId'] = postId;
    data['Image'] = image;
    data['Duration'] = duration;
    data['24HrsTime'] = s24HrsTime;
    data['TaskName'] = taskName;
    data['Comment'] = comment;
    data['Description'] = description;
    data['Date'] = date;
    data['Video'] = video;
    data['Time'] = time;
    data['UserId'] = userId;
    data['Status'] = status;
    data['UserName'] = userName;
    data['Clap'] = clap;
    return data;
  }
}
// class ChallengeBoardModel {
//   String challengeName;
//   String totalCount;
//   String rank;
//   String totalClap;
//   List<ChallengeBoard> challengeBoard;
//   String image;
//   String errorMessage = "";
//
//   ChallengeBoardModel({
//     required this.challengeName,
//     required this.totalCount,
//     required this.rank,
//     required this.totalClap,
//     required this.challengeBoard,
//     required this.image,
//   });
//
//   factory ChallengeBoardModel.fromJson(Map<String, dynamic> json) => ChallengeBoardModel(
//     challengeName: json["ChallengeName"],
//     totalCount: json["TotalCount"],
//     rank: json["Rank"],
//     totalClap: json["TotalClap"],
//     challengeBoard: List<ChallengeBoard>.from(json["ChallengeBoard"].map((x) => ChallengeBoard.fromJson(x))),
//     image: json["Image"],
//   );
//
//
//   Map<String, dynamic> toJson() => {
//     "ChallengeName": challengeName,
//     "TotalCount": totalCount,
//     "Rank": rank,
//     "TotalClap": totalClap,
//     "ChallengeBoard": List<dynamic>.from(challengeBoard.map((x) => x.toJson())),
//     "Image": image,
//   };
// }
//
// class ChallengeBoard {
//   String clap;
//   String taskName;
//   String duration;
//   String userType;
//   String time;
//   String userName;
//   String video;
//   String comment;
//   String date;
//   String description;
//   String status;
//   String userId;
//   String the24HrsTime;
//   String userProfilePic;
//   String postId;
//   String image;
//
//   ChallengeBoard({
//     required this.clap,
//     required this.taskName,
//     required this.duration,
//     required this.userType,
//     required this.time,
//     required this.userName,
//     required this.video,
//     required this.comment,
//     required this.date,
//     required this.description,
//     required this.status,
//     required this.userId,
//     required this.the24HrsTime,
//     required this.userProfilePic,
//     required this.postId,
//     required this.image,
//   });
//
//   factory ChallengeBoard.fromJson(Map<String, dynamic> json) => ChallengeBoard(
//     clap: json["Clap"],
//     taskName: json["TaskName"],
//     duration: json["Duration"],
//     userType: json["UserType"],
//     time: json["Time"],
//     userName: json["UserName"],
//     video: json["Video"],
//     comment: json["Comment"],
//     date: json["Date"],
//     description: json["Description"],
//     status: json["Status"],
//     userId: json["UserId"],
//     the24HrsTime: json["24HrsTime"],
//     userProfilePic: json["UserProfilePic"],
//     postId: json["PostId"],
//     image: json["Image"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "Clap": clap,
//     "TaskName": taskName,
//     "Duration": duration,
//     "UserType": userType,
//     "Time": time,
//     "UserName": userName,
//     "Video": video,
//     "Comment": comment,
//     "Date": date,
//     "Description": description,
//     "Status": status,
//     "UserId": userId,
//     "24HrsTime": the24HrsTime,
//     "UserProfilePic": userProfilePic,
//     "PostId": postId,
//     "Image": image,
//   };
//
// }
//

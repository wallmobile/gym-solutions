import 'dart:convert';

ChallengeTasksModel challengeTasksModelFromJson(String str) => ChallengeTasksModel.fromJson(json.decode(str));

String challengeTasksModelToJson(ChallengeTasksModel data) => json.encode(data.toJson());

class ChallengeTasksModel {
  String rank;
  List<ChallengeTask> challengeTasks;
  String totalClap;
  String image;
  String challengeName;

  ChallengeTasksModel({
    required this.rank,
    required this.challengeTasks,
    required this.totalClap,
    required this.image,
    required this.challengeName,
  });

  factory ChallengeTasksModel.fromJson(Map<String, dynamic> json) => ChallengeTasksModel(
    rank: json["Rank"],
    challengeTasks: List<ChallengeTask>.from(json["ChallengeTasks"].map((x) => ChallengeTask.fromJson(x))),
    totalClap: json["TotalClap"],
    image: json["Image"],
    challengeName: json["ChallengeName"],
  );

  Map<String, dynamic> toJson() => {
    "Rank": rank,
    "ChallengeTasks": List<dynamic>.from(challengeTasks.map((x) => x.toJson())),
    "TotalClap": totalClap,
    "Image": image,
    "ChallengeName": challengeName,
  };
}

class ChallengeTask {
  String linkId;
  String taskType;
  String viewImage;
  String viewVideo;
  String link;
  String webUrl;
  String blogId;
  String taskPoint;
  String isExternalLink;
  String viewDescription;
  String isCompleted;
  String customerUserType;
  DateTime taskStartDate;
  String linkSubId;
  String appendData;
  String taskId;
  String blogTitle;
  String blogBody;
  String blogSubTitle;
  String pointType;
  String maxLimit;
  String taskStartTime;
  DateTime taskEndDate;
  String taskEndTime;
  String programId;
  String taskName;

  ChallengeTask({
    required this.linkId,
    required this.taskType,
    required this.viewImage,
    required this.viewVideo,
    required this.link,
    required this.webUrl,
    required this.blogId,
    required this.taskPoint,
    required this.isExternalLink,
    required this.viewDescription,
    required this.isCompleted,
    required this.customerUserType,
    required this.taskStartDate,
    required this.linkSubId,
    required this.appendData,
    required this.taskId,
    required this.blogTitle,
    required this.blogBody,
    required this.blogSubTitle,
    required this.pointType,
    required this.maxLimit,
    required this.taskStartTime,
    required this.taskEndDate,
    required this.taskEndTime,
    required this.programId,
    required this.taskName,
  });

  factory ChallengeTask.fromJson(Map<String, dynamic> json) => ChallengeTask(
    linkId: json["LinkId"],
    taskType: json["TaskType"],
    viewImage: json["ViewImage"],
    viewVideo: json["ViewVideo"],
    link: json["Link"],
    webUrl: json["WebURL"],
    blogId: json["BlogId"],
    taskPoint: json["TaskPoint"],
    isExternalLink: json["IsExternalLink"],
    viewDescription: json["ViewDescription"],
    isCompleted: json["IsCompleted"],
    customerUserType: json["CustomerUserType"],
    taskStartDate: DateTime.parse(json["TaskStartDate"]),
    linkSubId: json["LinkSubId"],
    appendData: json["AppendData"],
    taskId: json["TaskId"],
    blogTitle: json["BlogTitle"],
    blogBody: json["BlogBody"],
    blogSubTitle: json["BlogSubTitle"],
    pointType: json["PointType"],
    maxLimit: json["MaxLimit"],
    taskStartTime: json["TaskStartTime"],
    taskEndDate: DateTime.parse(json["TaskEndDate"]),
    taskEndTime: json["TaskEndTime"],
    programId: json["ProgramId"],
    taskName: json["TaskName"],
  );

  Map<String, dynamic> toJson() => {
    "LinkId": linkId,
    "TaskType": taskType,
    "ViewImage": viewImage,
    "ViewVideo": viewVideo,
    "Link": link,
    "WebURL": webUrl,
    "BlogId": blogId,
    "TaskPoint": taskPoint,
    "IsExternalLink": isExternalLink,
    "ViewDescription": viewDescription,
    "IsCompleted": isCompleted,
    "CustomerUserType": customerUserType,
    "TaskStartDate": "${taskStartDate.year.toString().padLeft(4, '0')}-${taskStartDate.month.toString().padLeft(2, '0')}-${taskStartDate.day.toString().padLeft(2, '0')}",
    "LinkSubId": linkSubId,
    "AppendData": appendData,
    "TaskId": taskId,
    "BlogTitle": blogTitle,
    "BlogBody": blogBody,
    "BlogSubTitle": blogSubTitle,
    "PointType": pointType,
    "MaxLimit": maxLimit,
    "TaskStartTime": taskStartTime,
    "TaskEndDate": "${taskEndDate.year.toString().padLeft(4, '0')}-${taskEndDate.month.toString().padLeft(2, '0')}-${taskEndDate.day.toString().padLeft(2, '0')}",
    "TaskEndTime": taskEndTime,
    "ProgramId": programId,
    "TaskName": taskName,
  };
}

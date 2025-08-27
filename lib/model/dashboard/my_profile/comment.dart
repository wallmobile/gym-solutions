import 'dart:convert';

Comment commentFromJson(String str) => Comment.fromJson(json.decode(str));

String commentToJson(Comment data) => json.encode(data.toJson());

class Comment {
  String totalCommentCount;
  List<AllCommentElement> allComments;
  String mainCommentCount;

  Comment({
    this.totalCommentCount = '0',
    this.allComments = const [],
    this.mainCommentCount = '0',
  });

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
    totalCommentCount: json["TotalCommentCount"],
    allComments: List<AllCommentElement>.from(json["AllComments"].map((x) => AllCommentElement.fromJson(x))),
    mainCommentCount: json["MainCommentCount"],
  );

  Map<String, dynamic> toJson() => {
    "TotalCommentCount": totalCommentCount,
    "AllComments": List<dynamic>.from(allComments.map((x) => x.toJson())),
    "MainCommentCount": mainCommentCount,
  };
}

class AllCommentElement {
  String customerUserId;
  String customerUserType;
  String createdAt;
  List<AllCommentElement> subComments;
  String? subCommentsCount;
  String customerUserProfilePic;
  String customerUserName;
  String commentId;
  String comment;
  bool vieMoreReply;

  AllCommentElement({
    required this.customerUserId,
    required this.customerUserType,
    required this.createdAt,
    this.subComments = const [],
    this.subCommentsCount,
    required this.customerUserProfilePic,
    required this.customerUserName,
    required this.commentId,
    required this.comment,
    this.vieMoreReply = false,
  });

  factory AllCommentElement.fromJson(Map<String, dynamic> json) => AllCommentElement(
    customerUserId: json["CustomerUserId"],
    customerUserType: json["CustomerUserType"],
    createdAt: json["CreatedAt"],
    subComments: json["SubComments"] == null ? [] : List<AllCommentElement>.from(json["SubComments"]!.map((x) => AllCommentElement.fromJson(x))),
    subCommentsCount: json["SubCommentsCount"],
    customerUserProfilePic: json["CustomerUserProfilePic"],
    customerUserName: json["CustomerUserName"],
    commentId: json["CommentId"],
    comment: json["Comment"],
  );

  Map<String, dynamic> toJson() => {
    "CustomerUserId": customerUserId,
    "CustomerUserType": customerUserType,
    "CreatedAt": createdAt,
    "SubComments": List<dynamic>.from(subComments.map((x) => x.toJson())),
    "SubCommentsCount": subCommentsCount,
    "CustomerUserProfilePic": customerUserProfilePic,
    "CustomerUserName": customerUserName,
    "CommentId": commentId,
    "Comment": comment,
  };
}

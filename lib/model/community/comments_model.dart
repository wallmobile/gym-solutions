import 'dart:convert';

CommentsModel commentsModelFromJson(String str) => CommentsModel.fromJson(json.decode(str));
String commentsModelToJson(CommentsModel data) => json.encode(data.toJson());

class CommentsModel {
  List<AllComments>? allComments;
  String? totalCommentCount;
  String? mainCommentCount;
  String errorMessage = '';

  CommentsModel(
      {this.allComments, this.totalCommentCount, this.mainCommentCount});

  CommentsModel.fromJson(Map<String, dynamic> json) {
    if (json['AllComments'] != null) {
      allComments = <AllComments>[];
      json['AllComments'].forEach((v) {
        allComments!.add(AllComments.fromJson(v));
      });
    }
    totalCommentCount = json['TotalCommentCount'];
    mainCommentCount = json['MainCommentCount'];
  }
  CommentsModel.withError(String errorMessage)
  {
    errorMessage = errorMessage;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (allComments != null) {
      data['AllComments'] = allComments!.map((v) => v.toJson()).toList();
    }
    data['TotalCommentCount'] = totalCommentCount;
    data['MainCommentCount'] = mainCommentCount;
    return data;
  }
}

class AllComments {
  String? customerUserType;
  String? subCommentsCount;
  String? comment;
  String? customerUserId;
  String? customerUserName;
  List<SubComments>? subComments;
  String? customerUserProfilePic;
  String? commentId;
  String? createdAt;

  AllComments(
      {this.customerUserType,
        this.subCommentsCount,
        this.comment,
        this.customerUserId,
        this.customerUserName,
        this.subComments,
        this.customerUserProfilePic,
        this.commentId,
        this.createdAt});

  AllComments.fromJson(Map<String, dynamic> json) {
    customerUserType = json['CustomerUserType'];
    subCommentsCount = json['SubCommentsCount'];
    comment = json['Comment'];
    customerUserId = json['CustomerUserId'];
    customerUserName = json['CustomerUserName'];
    if (json['SubComments'] != null) {
      subComments = <SubComments>[];
      json['SubComments'].forEach((v) {
        subComments!.add(SubComments.fromJson(v));
      });
    }
    customerUserProfilePic = json['CustomerUserProfilePic'];
    commentId = json['CommentId'];
    createdAt = json['CreatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CustomerUserType'] = customerUserType;
    data['SubCommentsCount'] = subCommentsCount;
    data['Comment'] = comment;
    data['CustomerUserId'] = customerUserId;
    data['CustomerUserName'] = customerUserName;
    if (subComments != null) {
      data['SubComments'] = subComments!.map((v) => v.toJson()).toList();
    }
    data['CustomerUserProfilePic'] = customerUserProfilePic;
    data['CommentId'] = commentId;
    data['CreatedAt'] = createdAt;
    return data;
  }
}

class SubComments {
  String? customerUserProfilePic;
  String? customerUserType;
  String? comment;
  String? customerUserId;
  String? customerUserName;
  String? commentId;
  String? createdAt;

  SubComments(
      {this.customerUserProfilePic,
        this.customerUserType,
        this.comment,
        this.customerUserId,
        this.customerUserName,
        this.commentId,
        this.createdAt});

  SubComments.fromJson(Map<String, dynamic> json) {
    customerUserProfilePic = json['CustomerUserProfilePic'];
    customerUserType = json['CustomerUserType'];
    comment = json['Comment'];
    customerUserId = json['CustomerUserId'];
    customerUserName = json['CustomerUserName'];
    commentId = json['CommentId'];
    createdAt = json['CreatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CustomerUserProfilePic'] = customerUserProfilePic;
    data['CustomerUserType'] = customerUserType;
    data['Comment'] = comment;
    data['CustomerUserId'] = customerUserId;
    data['CustomerUserName'] = customerUserName;
    data['CommentId'] = commentId;
    data['CreatedAt'] = createdAt;
    return data;
  }
}

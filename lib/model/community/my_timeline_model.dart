import 'dart:convert';

MyTimeLineModel myTimeLineModelFromJson(String str) => MyTimeLineModel.fromJson(json.decode(str));

String myTimeLineModelToJson(MyTimeLineModel data) => json.encode(data.toJson());

class MyTimeLineModel {
  final String totalCount;
  final String unreadNotificationCount;
  final List<AllPost> allPost;
  final String categoryType;
  final String memberRequestCount;
  final String errorMessage;

  MyTimeLineModel({
    this.totalCount = '0',
    this.unreadNotificationCount = '0',
    this.allPost = const [],
    this.categoryType = '',
    this.memberRequestCount = '0',
    this.errorMessage = '',
  });

  factory MyTimeLineModel.fromJson(Map<String, dynamic> json) {
    return MyTimeLineModel(
      totalCount: json['TotalCount'] ?? '0',
      unreadNotificationCount: json['UnreadNotificationCount'] ?? '0',
      allPost: json['AllPost'] != null ? List<AllPost>.from(json['AllPost'].map((v) => AllPost.fromJson(v))) : [],
      categoryType: json['CategoryType'] ?? '',
      memberRequestCount: json['MemberRequestCount'] ?? '0',
    );
  }

  factory MyTimeLineModel.withError(String error) {
    return MyTimeLineModel(
      allPost: [],
      categoryType: '',
      memberRequestCount: '0',
      totalCount: '0',
      unreadNotificationCount: '0',
      errorMessage: error,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TotalCount'] = totalCount;
    data['UnreadNotificationCount'] = unreadNotificationCount;
    if (allPost.isNotEmpty) {
      data['AllPost'] = allPost.map((v) => v.toJson()).toList();
    }
    data['CategoryType'] = categoryType;
    data['MemberRequestCount'] = memberRequestCount;
    return data;
  }
}

class AllPost {
  final bool isPostPublished;
  final String categoryId;
  final String customerUserProfilePic;
  final String categoryType;
  final String postText;
  final String customerUserType;
  final String post;
  final String customerUserId;
  final String customerUserName;
  String likesCount;
  final String isPostReported;
  final List<RecentComment> recentComment;
  final String postCreatedAt;
  final String likedPost;
  bool isLiked;
  final String postId;
  String commentsCount;
  final String videoURL;

  AllPost({
    this.isPostPublished = false,
    this.categoryId = '',
    this.customerUserProfilePic = '',
    this.categoryType = '',
    this.postText = '',
    this.customerUserType = '',
    this.post = '',
    this.customerUserId = '',
    this.customerUserName = '',
    this.likesCount = '',
    this.isPostReported = '',
    this.recentComment = const [],
    this.postCreatedAt = '',
    this.likedPost = '',
    this.postId = '',
    this.commentsCount = '',
    this.videoURL = '',
    this.isLiked = false,
  });

  factory AllPost.fromJson(Map<String, dynamic> json) {
    return AllPost(
      isPostPublished: json['IsPostPublished'] ?? "",
      categoryId: json['CategoryId'] ?? "",
      customerUserProfilePic: json['CustomerUserProfilePic'] ?? "",
      categoryType: json['CategoryType'] ?? "",
      postText: json['PostText'] ?? "",
      customerUserType: json['CustomerUserType'] ?? "",
      post: json['Post'] ?? "",
      customerUserId: json['CustomerUserId'] ?? "",
      customerUserName: json['CustomerUserName'] ?? "",
      likesCount: json['LikesCount'] ?? "",
      isPostReported: json['IsPostReported'] ?? "",
      recentComment: json['RecentComment'] != null ? (json['RecentComment'] as List).map((v) => RecentComment.fromJson(v)).toList() : [],
      postCreatedAt: json['PostCreatedAt'] ?? "",
      likedPost: json['LikedPost'] ?? "",
      isLiked: json['LikedPost'] == "1",
      postId: json['PostId'] ?? "",
      commentsCount: json['CommentsCount'] ?? "",
      videoURL: json['VideoURL'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsPostPublished'] = isPostPublished;
    data['CategoryId'] = categoryId;
    data['CustomerUserProfilePic'] = customerUserProfilePic;
    data['CategoryType'] = categoryType;
    data['PostText'] = postText;
    data['CustomerUserType'] = customerUserType;
    data['Post'] = post;
    data['CustomerUserId'] = customerUserId;
    data['CustomerUserName'] = customerUserName;
    data['LikesCount'] = likesCount;
    data['IsPostReported'] = isPostReported;
    if (recentComment.isNotEmpty) {
      data['RecentComment'] = recentComment.map((v) => v.toJson()).toList();
    }
    data['PostCreatedAt'] = postCreatedAt;
    data['LikedPost'] = isLiked ? '1' : '0';
    data['PostId'] = postId;
    data['CommentsCoRecentCommentunt'] = commentsCount;
    data['VideoURL'] = videoURL;
    return data;
  }
}

class RecentComment {
  final String customerUserId;
  final String createdAt;
  final String customerUserName;
  final String commentId;
  final String customerUserType;
  final String customerUserProfilePic;
  final String comment;

  RecentComment({
    this.customerUserId = '',
    this.createdAt = '',
    this.customerUserName = '',
    this.commentId = '',
    this.customerUserType = '',
    this.customerUserProfilePic = '',
    this.comment = '',
  });

  factory RecentComment.fromJson(Map<String, dynamic> json) {
    return RecentComment(
      customerUserId: json['CustomerUserId'] ?? '',
      createdAt: json['CreatedAt'] ?? '',
      customerUserName: json['CustomerUserName'] ?? '',
      commentId: json['CommentId'] ?? '',
      customerUserType: json['CustomerUserType'] ?? '',
      customerUserProfilePic: json['CustomerUserProfilePic'] ?? '',
      comment: json['Comment'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CustomerUserId'] = customerUserId;
    data['CreatedAt'] = createdAt;
    data['CustomerUserName'] = customerUserName;
    data['CommentId'] = commentId;
    data['CustomerUserType'] = customerUserType;
    data['CustomerUserProfilePic'] = customerUserProfilePic;
    data['Comment'] = comment;
    return data;
  }
}

// import 'dart:convert';
//
// import 'my_timeline_model.dart';
//
// CustomerCommunityHomePage customerCommunityHomePageFromJson(String str) => CustomerCommunityHomePage.fromJson(json.decode(str));
// String customerCommunityHomePageToJson(CustomerCommunityHomePage data) => json.encode(data.toJson());
//
// class CustomerCommunityHomePage {
//   String totalCount;
//   String unreadNotificationCount;
//   String memberRequestCount;
//   List<AllPost> allPost;
//   String categoryType;
//   String errorMessage = '';
//
//   CustomerCommunityHomePage(
//       {this.totalCount = '0',
//         this.unreadNotificationCount = '0',
//         this.memberRequestCount = '0',
//         this.allPost = const [],
//         this.categoryType = '',
//         required String trainerUserId,
//       });
//
//   CustomerCommunityHomePage.fromJson(Map<String, dynamic> json) {
//     totalCount = json['TotalCount'];
//     unreadNotificationCount = json['UnreadNotificationCount'];
//     memberRequestCount = json['MemberRequestCount'];
//     if (json['AllPost'] != null) {
//       allPost = <AllPost>[];
//       json['AllPost'].forEach((v) {
//         allPost.add(AllPost.fromJson(v));
//       });
//     }
//     categoryType = json['CategoryType'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['TotalCount'] = totalCount;
//     data['UnreadNotificationCount'] = unreadNotificationCount;
//     data['MemberRequestCount'] = memberRequestCount;
//     data['AllPost'] = allPost.map((v) => v.toJson()).toList();
//       data['CategoryType'] = categoryType;
//     return data;
//   }
// }
//

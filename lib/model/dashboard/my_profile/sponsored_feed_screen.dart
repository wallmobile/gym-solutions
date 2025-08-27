// To parse this JSON data, do
//
//     final soponsoredFeedModel = soponsoredFeedModelFromJson(jsonString);

import 'dart:convert';

SoponsoredFeedModel soponsoredFeedModelFromJson(String str) => SoponsoredFeedModel.fromJson(json.decode(str));

String soponsoredFeedModelToJson(SoponsoredFeedModel data) => json.encode(data.toJson());

class SoponsoredFeedModel {
  String? feedTitle;
  String? screenName;
  List<SponsoredFeed>? sponsoredFeed;

  SoponsoredFeedModel({
    this.feedTitle,
    this.screenName,
    this.sponsoredFeed,
  });

  factory SoponsoredFeedModel.fromJson(Map<String, dynamic> json) => SoponsoredFeedModel(
    feedTitle: json["FeedTitle"],
    screenName: json["ScreenName"],
    sponsoredFeed: json["SponsoredFeed"] == null ? [] : List<SponsoredFeed>.from(json["SponsoredFeed"]!.map((x) => SponsoredFeed.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "FeedTitle": feedTitle,
    "ScreenName": screenName,
    "SponsoredFeed": sponsoredFeed == null ? [] : List<dynamic>.from(sponsoredFeed!.map((x) => x.toJson())),
  };
}

class SponsoredFeed {
  String? blogId;
  String? webUrl;
  String? blogShortDescription;
  String? blogTitle;
  String? blogSubTitle;
  String? blogImage;
  String? category;
  String? blogGif;
  String? appendData;
  String? createdAt;
  String? type;
  String? blogBody;
  String? isExternalLink;

  SponsoredFeed({
    this.blogId,
    this.webUrl,
    this.blogShortDescription,
    this.blogTitle,
    this.blogSubTitle,
    this.blogImage,
    this.category,
    this.blogGif,
    this.appendData,
    this.createdAt,
    this.type,
    this.blogBody,
    this.isExternalLink,
  });

  factory SponsoredFeed.fromJson(Map<String, dynamic> json) => SponsoredFeed(
    blogId: json["BlogId"],
    webUrl: json["WebURL"],
    blogShortDescription: json["BlogShortDescription"],
    blogTitle: json["BlogTitle"],
    blogSubTitle: json["BlogSubTitle"],
    blogImage: json["BlogImage"],
    category: json["Category"],
    blogGif: json["BlogGif"],
    appendData: json["AppendData"],
    createdAt: json["CreatedAt"],
    type: json["Type"],
    blogBody: json["BlogBody"],
    isExternalLink: json["IsExternalLink"],
  );

  Map<String, dynamic> toJson() => {
    "BlogId": blogId,
    "WebURL": webUrl,
    "BlogShortDescription": blogShortDescription,
    "BlogTitle": blogTitle,
    "BlogSubTitle": blogSubTitle,
    "BlogImage": blogImage,
    "Category": category,
    "BlogGif": blogGif,
    "AppendData": appendData,
    "CreatedAt": createdAt,
    "Type": type,
    "BlogBody": blogBody,
    "IsExternalLink": isExternalLink,
  };
}

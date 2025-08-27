// To parse this JSON data, do
//
//     final articleMaster = articleMasterFromJson(jsonString);

import 'dart:convert';

ArticleMaster articleMasterFromJson(String str) => ArticleMaster.fromJson(json.decode(str));

String articleMasterToJson(ArticleMaster data) => json.encode(data.toJson());

class ArticleMaster {
  List<Article> articles;

  ArticleMaster({
    required this.articles,
  });

  factory ArticleMaster.fromJson(Map<String, dynamic> json) => ArticleMaster(
        articles: List<Article>.from(json["Articles"].map((x) => Article.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "Articles": List<dynamic>.from(articles.map((x) => x.toJson())),
      };
}

class Article {
  String articleId;
  String articleTags;
  String articleCategory;
  String articleImage;
  String articleViewCount;
  String articleMinutesRead;
  String articleSubTitle;
  String articleLikesCount;
  String articleShortDescription;
  String articleWebUrl;
  String articleTitle;
  String articleCreatedAt;
  String articleOrdering;
  String articleBody;
  bool articleFavorite;

  Article({
    required this.articleId,
    required this.articleTags,
    required this.articleCategory,
    required this.articleImage,
    required this.articleViewCount,
    required this.articleMinutesRead,
    required this.articleSubTitle,
    required this.articleLikesCount,
    required this.articleShortDescription,
    required this.articleWebUrl,
    required this.articleTitle,
    required this.articleCreatedAt,
    required this.articleOrdering,
    required this.articleBody,
    required this.articleFavorite,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        articleId: json["ArticleId"] ?? "",
        articleTags: json["ArticleTags"] ?? "",
        articleCategory: json["ArticleCategory"] ?? "",
        articleImage: json["ArticleImage"] ?? "",
        articleViewCount: json["ArticleViewCount"] ?? "",
        articleMinutesRead: json["ArticleMinutesRead"] ?? "",
        articleSubTitle: json["ArticleSubTitle"] ?? "",
        articleLikesCount: json["ArticleLikesCount"],
        articleShortDescription: json["ArticleShortDescription"] ?? "",
        articleWebUrl: json["ArticleWebURL"] ?? "",
        articleTitle: json["ArticleTitle"] ?? "",
        articleCreatedAt: json["ArticleCreatedAt"] ?? "",
        articleOrdering: json["ArticleOrdering"] ?? "",
        articleBody: json["ArticleBody"] ?? "",
        articleFavorite: json.containsKey("ArticleFavorite") ? json["ArticleFavorite"] == "1" : false,
      );

  Map<String, dynamic> toJson() => {
        "ArticleId": articleId,
        "ArticleTags": articleTags,
        "ArticleCategory": articleCategory,
        "ArticleImage": articleImage,
        "ArticleViewCount": articleViewCount,
        "ArticleMinutesRead": articleMinutesRead,
        "ArticleSubTitle": articleSubTitle,
        "ArticleLikesCount": articleLikesCount,
        "ArticleShortDescription": articleShortDescription,
        "ArticleWebURL": articleWebUrl,
        "ArticleTitle": articleTitle,
        "ArticleCreatedAt": articleCreatedAt,
        "ArticleOrdering": articleOrdering,
        "ArticleBody": articleBody,
        "ArticleFavorite": articleFavorite ? "1" : "0",
      };
}

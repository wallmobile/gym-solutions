// To parse this JSON data, do
//
//     final articleCategory = articleCategoryFromJson(jsonString);

import 'dart:convert';

ArticleCategory articleCategoryFromJson(String str) => ArticleCategory.fromJson(json.decode(str));

String articleCategoryToJson(ArticleCategory data) => json.encode(data.toJson());

class ArticleCategory {
  String categoryImage;
  String categoryDescription;
  String categoryThumbnail;
  String categoryId;
  String categoryName;
  bool isSelected;

  ArticleCategory({
    required this.categoryImage,
    required this.categoryDescription,
    required this.categoryThumbnail,
    required this.categoryId,
    required this.categoryName,
    this.isSelected = false,
  });

  factory ArticleCategory.fromJson(Map<String, dynamic> json) => ArticleCategory(
        categoryImage: json["CategoryImage"] ?? "",
        categoryDescription: json["CategoryDescription"] ?? "",
        categoryThumbnail: json["CategoryThumbnail"] ?? "",
        categoryId: json["CategoryId"] ?? "",
        categoryName: json["CategoryName"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "CategoryImage": categoryImage,
        "CategoryDescription": categoryDescription,
        "CategoryThumbnail": categoryThumbnail,
        "CategoryId": categoryId,
        "CategoryName": categoryName,
      };
}

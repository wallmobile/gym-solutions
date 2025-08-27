import 'dart:convert';

Category categoryFromJson(String str) => Category.fromJson(json.decode(str));

String categoryToJson(Category data) => json.encode(data.toJson());

class Category {
  String categoryName;
  String categoryId;
  String assignCount;
  String isSelf;

  Category({
    required this.categoryName,
    required this.categoryId,
    required this.assignCount,
    required this.isSelf,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    categoryName: json["CategoryName"] ?? '',
    categoryId: json.containsKey("CategoryId") ? json["CategoryId"].toString() : '',
    assignCount: json["AssignCount"] ?? '',
    isSelf: json["IsSelf"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "CategoryName": categoryName,
    "CategoryId": categoryId,
    "AssignCount": assignCount,
    "IsSelf": isSelf,
  };
}

import 'dart:convert';

DietCategory dietCategoryFromJson(String str) => DietCategory.fromJson(json.decode(str));

String dietCategoryToJson(DietCategory data) => json.encode(data.toJson());

class DietCategory {
  List<DietCategoryItem>? dietCategory;

  DietCategory({
     this.dietCategory,
  });

  factory DietCategory.fromJson(Map<String, dynamic> json) => DietCategory(
    dietCategory: List<DietCategoryItem>.from(json["DietCategory"].map((x) => DietCategoryItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "DietCategory": List<dynamic>.from(dietCategory!.map((x) => x.toJson())),
  };
}

class DietCategoryItem {
  String? isSelf;
  String? dietCategoryId;
  String? dietCategoryName;
  bool isSelected;

  DietCategoryItem({
    this.isSelf,
    this.dietCategoryId,
    this.dietCategoryName,
    this.isSelected = false,
  });

  factory DietCategoryItem.fromJson(Map<String, dynamic> json) => DietCategoryItem(
    isSelf: json["IsSelf"],
    dietCategoryId: json["DietCategoryId"],
    dietCategoryName: json["DietCategoryName"],
  );

  Map<String, dynamic> toJson() => {
    "IsSelf": isSelf,
    "DietCategoryId": dietCategoryId,
    "DietCategoryName": dietCategoryName,
  };
}

import 'dart:convert';

RecipeDiet recipeDietFromJson(String str) => RecipeDiet.fromJson(json.decode(str));

String recipeDietToJson(RecipeDiet data) => json.encode(data.toJson());

class RecipeDiet {
  List<Diet> dietList;
  String totalCount;
  String errorMessage = "";

  RecipeDiet({
    this.dietList = const [],
    this.totalCount = '0',
  });

  factory RecipeDiet.fromJson(Map<String, dynamic> json) => RecipeDiet(
        dietList: json["DietList"] == null ? [] : List<Diet>.from(json["DietList"]!.map((x) => Diet.fromJson(x))),
        totalCount: json["TotalCount"],
      );

  static withError(String errorMessage) {
    errorMessage = errorMessage;
  }

  Map<String, dynamic> toJson() => {
        "DietList": dietList.isEmpty ? [] : List<dynamic>.from(dietList.map((x) => x.toJson())),
        "TotalCount": totalCount,
      };
}

class Diet {
  String prepTime;
  String protiensInGms;
  String isSelfAdded;
  String isLogged;
  String masterItemId;
  String primarySource;
  String fibersInGms;
  String carbsInGms;
  String foodSubType;
  String catergoryName;
  String image;
  String pdfLink;
  String quantity;
  String quantityInGms;
  List<Variant> variants;
  String videoLink;
  String date;
  String fatsInGms;
  String isVerified;
  String catergoryId;
  String isVeg;
  bool isFavorite;
  String calories;
  String notes;
  String isRecipe;
  String quantityUnits;
  String quantityInMl;
  String itemName;

  Diet({
    required this.prepTime,
    required this.protiensInGms,
    required this.isSelfAdded,
    required this.isLogged,
    required this.masterItemId,
    required this.primarySource,
    required this.fibersInGms,
    required this.carbsInGms,
    required this.foodSubType,
    required this.catergoryName,
    required this.image,
    required this.pdfLink,
    required this.quantity,
    required this.quantityInGms,
    required this.variants,
    required this.videoLink,
    required this.date,
    required this.fatsInGms,
    required this.isVerified,
    required this.catergoryId,
    required this.isVeg,
    required this.isFavorite,
    required this.calories,
    required this.notes,
    required this.isRecipe,
    required this.quantityUnits,
    required this.quantityInMl,
    required this.itemName,
  });

  factory Diet.fromJson(Map<String, dynamic> json) => Diet(
        prepTime: json["PrepTime"] ?? "",
        protiensInGms: json["ProtiensInGms"] ?? "0",
        isSelfAdded: json["IsSelfAdded"] ?? "",
        isLogged: json["IsLogged"] ?? "",
        masterItemId: json["MasterItemId"] ?? "",
        primarySource: json["PrimarySource"] ?? "",
        fibersInGms: json["FibersInGms"] ?? "0",
        carbsInGms: json["CarbsInGms"] ?? "0",
        foodSubType: json["FoodSubType"] ?? "",
        catergoryName: json["CatergoryName"] ?? "",
        image: json["Image"] ?? "",
        pdfLink: json["PDFLink"] ?? "",
        quantity: json["Quantity"] ?? "",
        quantityInGms: json["QuantityInGms"] ?? "",
        variants: json["Variants"] != null ? List<Variant>.from(json["Variants"].map((x) => Variant.fromJson(x))) : [],
        videoLink: json["VideoLink"] ?? "",
        date: json["Date"] ?? "",
        fatsInGms: json["FatsInGms"] ?? "0",
        isVerified: json["IsVerified"] ?? "",
        catergoryId: json["CatergoryId"] ?? "",
        isVeg: json["IsVeg"] ?? "",
        isFavorite: json['IsFavorite'] == '1',
        calories: json["Calories"] != null && json["Calories"].toString().isNotEmpty ? double.tryParse(json["Calories"].toString())?.toStringAsFixed(2) ?? "0" : "0",
        notes: json["Notes"] ?? "",
        isRecipe: json["IsRecipe"] ?? "",
        quantityUnits: json["QuantityUnits"] ?? "",
        quantityInMl: json["QuantityInMl"] ?? "",
        itemName: json["ItemName"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "PrepTime": prepTime,
        "ProtiensInGms": protiensInGms,
        "IsSelfAdded": isSelfAdded,
        "IsLogged": isLogged,
        "MasterItemId": masterItemId,
        "PrimarySource": primarySource,
        "FibersInGms": fibersInGms,
        "CarbsInGms": carbsInGms,
        "FoodSubType": foodSubType,
        "CatergoryName": catergoryName,
        "Image": image,
        "PDFLink": pdfLink,
        "Quantity": quantity,
        "QuantityInGms": quantityInGms,
        "Variants": List<dynamic>.from(variants.map((x) => x.toJson())),
        "VideoLink": videoLink,
        "Date": date,
        "FatsInGms": fatsInGms,
        "IsVerified": isVerified,
        "CatergoryId": catergoryId,
        "IsVeg": isVeg,
        "IsFavorite": isFavorite,
        "Calories": calories,
        "Notes": notes,
        "IsRecipe": isRecipe,
        "QuantityUnits": quantityUnits,
        "QuantityInMl": quantityInMl,
        "ItemName": itemName,
      };

  bool get isVegBool {
    return isVeg == '1';
  }

  String get ingredients {
    return notes.toLowerCase().replaceAll('Ingredients:\r\n'.toLowerCase(), '');
  }
}

class Variant {
  String protiensInGms;
  String quantityUnits;
  String fatsInGms;
  String masterItemId;
  String calories;
  String fibersInGms;
  String carbsInGms;
  String foodSubType;
  String quantity;
  String quantityInMl;
  String quantityInGms;

  Variant({
    required this.protiensInGms,
    required this.quantityUnits,
    required this.fatsInGms,
    required this.masterItemId,
    required this.calories,
    required this.fibersInGms,
    required this.carbsInGms,
    required this.foodSubType,
    required this.quantity,
    required this.quantityInMl,
    required this.quantityInGms,
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        protiensInGms: json["ProtiensInGms"] ?? "",
        quantityUnits: json["QuantityUnits"] ?? "",
        fatsInGms: json["FatsInGms"] ?? "",
        masterItemId: json["MasterItemId"] ?? "",
        calories: json["Calories"] ?? "",
        fibersInGms: json["FibersInGms"] ?? "",
        carbsInGms: json["CarbsInGms"] ?? "",
        foodSubType: json["FoodSubType"] ?? "",
        quantity: json["Quantity"] ?? "",
        quantityInMl: json["QuantityInMl"] ?? "",
        quantityInGms: json["QuantityInGms"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "ProtiensInGms": protiensInGms,
        "QuantityUnits": quantityUnits,
        "FatsInGms": fatsInGms,
        "MasterItemId": masterItemId,
        "Calories": calories,
        "FibersInGms": fibersInGms,
        "CarbsInGms": carbsInGms,
        "Quantity": quantity,
        "FoodSubType": foodSubType,
        "QuantityInMl": quantityInMl,
        "QuantityInGms": quantityInGms,
      };
}

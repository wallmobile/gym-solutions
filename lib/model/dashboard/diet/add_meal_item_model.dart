import 'dart:convert';

AddFoodItem foodItemFromJson(String str) => AddFoodItem.fromJson(json.decode(str));

String foodItemToJson(AddFoodItem data) => json.encode(data.toJson());



class AddFoodItem {
  String? trainerUserId;
  String? customerUserId;
  String? itemId;
  String? itemName;
  String? foodType;
  int? quantity;
  String? quantityUnits;
  int? calories;
  double? proteinsInGms;
  double? fatsInGms;
  double? carbsInGms;
  double? fibreInGms;
  String? primarySource;
  double? quantityInGms;
  double? quantityInMl;
  String? dietCategoryId;
  String? foodSubType;
  bool? isRecipe;
  int? prepTime;
  String? notes;
  String? videoLink;
  String? pdfLink;
  String? image;
  String? extension;

  AddFoodItem({
    this.trainerUserId,
    this.customerUserId,
    this.itemId,
    this.itemName,
    this.foodType,
    this.quantity,
    this.quantityUnits,
    this.calories,
    this.proteinsInGms,
    this.fatsInGms,
    this.carbsInGms,
    this.fibreInGms,
    this.primarySource,
    this.quantityInGms,
    this.quantityInMl,
    this.dietCategoryId,
    this.foodSubType,
    this.isRecipe,
    this.prepTime,
    this.notes,
    this.videoLink,
    this.pdfLink,
    this.image,
    this.extension,
  });

  AddFoodItem.withError(String errorMessage)
  {
    errorMessage = errorMessage;
  }

  factory AddFoodItem.fromJson(Map<String, dynamic> json) => AddFoodItem(
    trainerUserId: json["TrainerUserId"],
    customerUserId: json["CustomerUserId"],
    itemId: json["ItemId"],
    itemName: json["ItemName"],
    foodType: json["FoodType"],
    quantity: json["Quantity"],
    quantityUnits: json["QuantityUnit"],
    calories: json["calories"],
    proteinsInGms: json["ProtiensInGms"]?.toDouble(),
    fatsInGms: json["FatsInGms"]?.toDouble(),
    carbsInGms: json["CarbsInGram"]?.toDouble(),
    fibreInGms: json["FibersInGms"]?.toDouble(),
    primarySource: json["PrimarySource"],
    quantityInGms: json["QuantityInGms"]?.toDouble(),
    quantityInMl: json["QuantityInMl"]?.toDouble(),
    dietCategoryId: json["DietCategoryId"],
    foodSubType: json["FoodSubType"],
    isRecipe: json["IsRecipe"],
    prepTime: json["PrepTime"],
    notes: json["Notes"],
    videoLink: json["VideoLink"],
    pdfLink: json["PDFLink"],
    image: json["Image"],
    extension: json["Extension"],
  );

  Map<String, dynamic> toJson() => {
    "TrainerUserId": trainerUserId,
    "CustomerUserId": customerUserId,
    "ItemId": itemId,
    "ItemName": itemName,
    "FoodType": foodType,
    "Quantity": quantity,
    "QuantityUnit": quantityUnits,
    "calories": calories,
    "ProtiensInGms": proteinsInGms,
    "FatsInGms": fatsInGms,
    "CarbsInGram": carbsInGms,
    "FibersInGms": fibreInGms,
    "PrimarySource": primarySource,
    "QuantityInGms": quantityInGms,
    "QuantityInMl": quantityInMl,
    "DietCategoryId": dietCategoryId,
    "FoodSubType": foodSubType,
    "IsRecipe": isRecipe,
    "PrepTime": prepTime,
    "Notes": notes,
    "VideoLink": videoLink,
    "PDFLink": pdfLink,
    "Image": image,
    "Extension": extension,
  };
}

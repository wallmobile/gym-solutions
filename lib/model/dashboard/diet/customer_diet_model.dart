// import 'dart:convert';
//
// CustomerDietModel customerDietModelFromJson(String str) => CustomerDietModel.fromJson(json.decode(str));
//
// String customerDietModelToJson(CustomerDietModel data) => json.encode(data.toJson());
//
// class CustomerDietModel {
//   String? canNotify;
//   String? totalFats;
//   String? assignedDate;
//   List<DietPlanList>? dietPlanList;
//   String? planName;
//   String? notes;
//   String? dietPlanId;
//   String? pdfLink;
//   String? targetCalories;
//   String? totalFibers;
//   String? totalDays;
//   String? totalCalories;
//   String? totalCarbs;
//   String? createdBy;
//   String? isAssignedByTrainer;
//   String? totalProtiens;
//
//   CustomerDietModel({
//      this.canNotify,
//      this.totalFats,
//      this.assignedDate,
//      this.dietPlanList,
//      this.planName,
//      this.notes,
//      this.dietPlanId,
//      this.pdfLink,
//      this.targetCalories,
//      this.totalFibers,
//      this.totalDays,
//      this.totalCalories,
//      this.totalCarbs,
//      this.createdBy,
//      this.isAssignedByTrainer,
//      this.totalProtiens,
//   });
//
//   factory CustomerDietModel.fromJson(Map<String, dynamic> json) => CustomerDietModel(
//     canNotify: json["CanNotify "],
//     totalFats: json["TotalFats"],
//     assignedDate: json["AssignedDate"],
//     dietPlanList: List<DietPlanList>.from(json["DietPlanList"].map((x) => DietPlanList.fromJson(x))),
//     planName: json["PlanName"],
//     notes: json["Notes"],
//     dietPlanId: json["DietPlanId"],
//     pdfLink: json["PDFLink"],
//     targetCalories: json["TargetCalories"],
//     totalFibers: json["TotalFibers"],
//     totalDays: json["total_days"],
//     totalCalories: json["TotalCalories"],
//     totalCarbs: json["TotalCarbs"],
//     createdBy: json["CreatedBy"],
//     isAssignedByTrainer: json["IsAssignedByTrainer"],
//     totalProtiens: json["TotalProtiens"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "CanNotify ": canNotify,
//     "TotalFats": totalFats,
//     "AssignedDate": assignedDate,
//     "DietPlanList": List<dynamic>.from(dietPlanList!.map((x) => x.toJson())),
//     "PlanName": planName,
//     "Notes": notes,
//     "DietPlanId": dietPlanId,
//     "PDFLink": pdfLink,
//     "TargetCalories": targetCalories,
//     "TotalFibers": totalFibers,
//     "total_days": totalDays,
//     "TotalCalories": totalCalories,
//     "TotalCarbs": totalCarbs,
//     "CreatedBy": createdBy,
//     "IsAssignedByTrainer": isAssignedByTrainer,
//     "TotalProtiens": totalProtiens,
//   };
// }
//
// class DietPlanList {
//   List<MealItem>? mealItems;
//   String? mealName;
//   String? mealImage;
//   String? mealNotes;
//   String? showMealToCustomer;
//   String? mealId;
//   String? clientMealNotes;
//   String? mealTime;
//
//   DietPlanList({
//      this.mealItems,
//      this.mealName,
//      this.mealImage,
//      this.mealNotes,
//      this.showMealToCustomer,
//      this.mealId,
//      this.clientMealNotes,
//      this.mealTime,
//   });
//
//   factory DietPlanList.fromJson(Map<String, dynamic> json) => DietPlanList(
//     mealItems: List<MealItem>.from(json["MealItems"].map((x) => x)),
//     mealName: json["MealName"],
//     mealImage: json["MealImage"],
//     mealNotes: json["MealNotes"],
//     showMealToCustomer: json["ShowMealToCustomer"],
//     mealId: json["MealId"],
//     clientMealNotes: json["ClientMealNotes"],
//     mealTime: json["MealTime"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "MealItems": List<dynamic>.from(mealItems!.map((x) => x)),
//     "MealName": mealName,
//     "MealImage": mealImage,
//     "MealNotes": mealNotes,
//     "ShowMealToCustomer": showMealToCustomer,
//     "MealId": mealId,
//     "ClientMealNotes": clientMealNotes,
//     "MealTime": mealTime,
//   };
// }
//
//
// class MealItem {
//   String? mealId;
//   String? recordId;
//   String? itemName;
//   String? quantityInGms;
//   String? protiensInGms;
//   String? quantity;
//   String? calories;
//   String? quantityInMl;
//   String? quantityUnits;
//   String? recordDate;
//
//   String? ogTargetCarbs;
//   String? fibersInGms;
//   String? fatsInGms;
//   String? ogTargetQuantity;
//   String? ogTargetCalories;
//   String? foodSubType;
//   String? itemId;
//   List<dynamic>? alternateFoods;
//   String? ogTargetFats;
//   String? isVeg;
//   String? isAddedByTrainer;
//   String? ogTargetProteins;
//   String? carbsInGms;
//   String? masterItemId;
//   String? isAlternateFood;
//   String? ogTargetFibers;
//   String? isRecipe;
//   String? dietCategoryId;
//
//
//   MealItem({
//      this.recordId,
//      this.itemName,
//      this.ogTargetCarbs,
//      this.protiensInGms,
//      this.fibersInGms,
//      this.fatsInGms,
//      this.ogTargetQuantity,
//      this.quantityInGms,
//      this.ogTargetCalories,
//      this.foodSubType,
//      this.itemId,
//      this.alternateFoods,
//      this.calories,
//      this.quantityUnits,
//      this.ogTargetFats,
//      this.isVeg,
//      this.isAddedByTrainer,
//      this.ogTargetProteins,
//      this.quantity,
//      this.carbsInGms,
//      this.masterItemId,
//      this.isAlternateFood,
//      this.ogTargetFibers,
//      this.recordDate,
//      this.mealId,
//      this.isRecipe,
//      this.quantityInMl,
//      this.dietCategoryId,
//
//   });
//
//   factory MealItem.fromJson(Map<String, dynamic> json) => MealItem(
//     protiensInGms: json["ProtiensInGms"],
//     recordId: json["RecordId"],
//     itemName: json["ItemName"],
//     ogTargetCarbs: json["OGTargetCarbs"],
//     fibersInGms: json["FibersInGms"],
//     fatsInGms: json["FatsInGms"],
//     ogTargetQuantity: json["OGTargetQuantity"],
//     quantityInGms: json["QuantityInGms"],
//     ogTargetCalories: json["OGTargetCalories"],
//     foodSubType: json["FoodSubType"],
//     itemId: json["ItemId"],
//     alternateFoods: List<dynamic>.from(json["AlternateFoods"].map((x) => x)),
//     calories: json["Calories"],
//     quantityUnits: json["QuantityUnits"],
//     ogTargetFats: json["OGTargetFats"],
//     isVeg: json["IsVeg"],
//     isAddedByTrainer: json["IsAddedByTrainer"],
//     ogTargetProteins: json["OGTargetProteins"],
//     quantity: json["Quantity"],
//     carbsInGms: json["CarbsInGms"],
//     masterItemId: json["MasterItemId"],
//     isAlternateFood: json["IsAlternateFood"],
//     ogTargetFibers: json["OGTargetFibers"],
//     recordDate: json["RecordDate"],
//     mealId: json["MealId"],
//     isRecipe: json["IsRecipe"],
//     quantityInMl: json["QuantityInMl"],
//     dietCategoryId: json["DietCategoryId"],
//
//   );
//
//   Map<String, dynamic> toJson() => {
//     "ProtiensInGms": protiensInGms,
//     "RecordId": recordId,
//     "ItemName": itemName,
//     "OGTargetCarbs": ogTargetCarbs,
//     "FibersInGms": fibersInGms,
//     "FatsInGms": fatsInGms,
//     "OGTargetQuantity": ogTargetQuantity,
//     "QuantityInGms": quantityInGms,
//     "OGTargetCalories": ogTargetCalories,
//     "FoodSubType": foodSubType,
//     "ItemId": itemId,
//     "AlternateFoods": List<dynamic>.from(alternateFoods!.map((x) => x)),
//     "Calories": calories,
//     "QuantityUnits": quantityUnits,
//     "OGTargetFats": ogTargetFats,
//     "IsVeg": isVeg,
//     "IsAddedByTrainer": isAddedByTrainer,
//     "OGTargetProteins": ogTargetProteins,
//     "Quantity": quantity,
//     "CarbsInGms": carbsInGms,
//     "MasterItemId": masterItemId,
//     "IsAlternateFood": isAlternateFood,
//     "OGTargetFibers": ogTargetFibers,
//     "RecordDate": recordDate,
//     "MealId": mealId,
//     "IsRecipe": isRecipe,
//     "QuantityInMl": quantityInMl,
//     "DietCategoryId": dietCategoryId,
//
//   };
// }
import 'dart:convert';

CustomerDietModel customerDietModelFromJson(String str) => CustomerDietModel.fromJson(json.decode(str));

String customerDietModelToJson(CustomerDietModel data) => json.encode(data.toJson());

class CustomerDietModel {
  String? canNotify;
  String? totalFats;
  String? assignedDate;
  List<DietPlanList> dietPlanList;
  String? planName;
  String notes;
  String dietPlanId;
  String? pdfLink;
  String? targetCalories;
  String? totalFibers;
  String? totalDays;
  String? totalCalories;
  String? totalCarbs;
  String? createdBy;
  String? isAssignedByTrainer;
  String? totalProtiens;
  String? calorieConsumptionTarget;

  CustomerDietModel(
      {this.canNotify,
      this.totalFats,
      this.assignedDate,
      this.dietPlanList = const [],
      this.planName,
      this.notes = '',
      this.dietPlanId = '',
      this.pdfLink,
      this.targetCalories,
      this.totalFibers,
      this.totalDays,
      this.totalCalories,
      this.totalCarbs,
      this.createdBy,
      this.isAssignedByTrainer,
      this.totalProtiens,
      this.calorieConsumptionTarget});

  factory CustomerDietModel.fromJson(Map<String, dynamic> json) => CustomerDietModel(
      canNotify: json["CanNotify "],
      totalFats: json["TotalFats"],
      assignedDate: json["AssignedDate"],
      dietPlanList: List<DietPlanList>.from(json["DietPlanList"].map((x) => DietPlanList.fromJson(x))),
      planName: json["PlanName"],
      notes: json["Notes"] ?? "",
      dietPlanId: json["DietPlanId"] ?? '',
      pdfLink: json["PDFLink"],
      targetCalories: json["TargetCalories"],
      totalFibers: json["TotalFibers"],
      totalDays: json["total_days"],
      totalCalories: json["TotalCalories"],
      totalCarbs: json["TotalCarbs"],
      createdBy: json["CreatedBy"],
      isAssignedByTrainer: json["IsAssignedByTrainer"],
      totalProtiens: json["TotalProtiens"],
      calorieConsumptionTarget: json["CalorieConsumptionTarget"]);

  Map<String, dynamic> toJson() => {
        "CanNotify ": canNotify,
        "TotalFats": totalFats,
        "AssignedDate": assignedDate,
        "DietPlanList": List<dynamic>.from(dietPlanList.map((x) => x.toJson())),
        "PlanName": planName,
        "Notes": notes,
        "DietPlanId": dietPlanId,
        "PDFLink": pdfLink,
        "TargetCalories": targetCalories,
        "TotalFibers": totalFibers,
        "total_days": totalDays,
        "TotalCalories": totalCalories,
        "TotalCarbs": totalCarbs,
        "CreatedBy": createdBy,
        "IsAssignedByTrainer": isAssignedByTrainer,
        "TotalProtiens": totalProtiens,
        "CalorieConsumptionTarget": calorieConsumptionTarget,
      };
}

class DietPlanList {
  List<MealItem> mealItems;
  String? mealName;
  String? mealImage;
  String? mealNotes;
  String? showMealToCustomer;
  String? mealId;
  String? clientMealNotes;
  String? mealTime;
  String? mealImageDescription;
  double? mealTotalCalories;
  String dietPlaId;

  DietPlanList({
    required this.mealItems,
    this.dietPlaId = '',
    this.mealName,
    this.mealImage,
    this.mealNotes,
    this.showMealToCustomer,
    this.mealId,
    this.clientMealNotes,
    this.mealTime,
    this.mealImageDescription,
    this.mealTotalCalories,
  });

  factory DietPlanList.fromJson(Map<String, dynamic> json) => DietPlanList(
        mealItems: List<MealItem>.from(json["MealItems"].map((x) => MealItem.fromJson(x))),
        mealName: json["MealName"],
        mealImage: json["MealImage"],
        mealNotes: json["MealNotes"],
        showMealToCustomer: json["ShowMealToCustomer"],
        mealId: json["MealId"],
        clientMealNotes: json["ClientMealNotes"],
        mealTime: json["MealTime"],
        mealImageDescription: json["MealImageDescription"],
        mealTotalCalories: json["MealTotalCalories"],
        dietPlaId: json["DietPlanId"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "MealItems": List<dynamic>.from(mealItems.map((x) => x.toJson())),
        "MealName": mealName,
        "MealImage": mealImage,
        "MealNotes": mealNotes,
        "ShowMealToCustomer": showMealToCustomer,
        "MealId": mealId,
        "ClientMealNotes": clientMealNotes,
        "MealTime": mealTime,
        "MealImageDescription": mealImageDescription,
        "MealTotalCalories": mealTotalCalories
      };
}

class MealItem {
  String? isAddedByTrainer;
  String? protiensInGms;
  String? fatsInGms;
  String? fibersInGms;
  String? carbsInGms;
  String? mealId;
  String? recordId;
  String? itemName;
  String? quantityInGms;
  String? quantity;
  String? calories;
  String? quantityInMl;
  String? quantityUnits;
  String? recordDate;
  String? ogTargetCalories;
  String? isVeg;
  String? isRecipe;
  String? dietCategoryName;
  String? masterItemId;
  String? foodSubType;
  String? dietCategoryId;
  String? itemId;
  List<AlternateFoods>? alternateFoods;
  double totalCalForDietPlan;

  MealItem({
    this.isAddedByTrainer,
    this.protiensInGms,
    this.fatsInGms,
    this.fibersInGms,
    this.carbsInGms,
    this.recordId,
    this.itemName,
    this.recordDate,
    this.mealId,
    this.quantityInGms,
    this.calories,
    this.quantityUnits,
    this.quantity,
    this.quantityInMl,
    this.ogTargetCalories,
    this.isVeg,
    this.dietCategoryName,
    this.masterItemId,
    this.foodSubType,
    this.dietCategoryId,
    this.itemId,
    this.alternateFoods,
    this.totalCalForDietPlan = 0,
    this.isRecipe = '0',
  });

  factory MealItem.fromJson(Map<String, dynamic> json) => MealItem(
        isAddedByTrainer: json["IsAddedByTrainer"],
        protiensInGms: json["ProtiensInGms"],
        fibersInGms: json["FibersInGms"],
        fatsInGms: json["FatsInGms"],
        carbsInGms: json["CarbsInGms"],
        recordId: json["RecordId"],
        itemName: json["ItemName"],
        calories: json["Calories"] != null && json["Calories"].toString().isNotEmpty ? double.tryParse(json["Calories"].toString())!.toStringAsFixed(2) : "0" ,
        quantity: json["Quantity"],
        recordDate: json["RecordDate"],
        mealId: json["MealId"],
        quantityInGms: json["QuantityInGms"],
        quantityUnits: json["QuantityUnits"],
        quantityInMl: json["QuantityInMl"],
        ogTargetCalories: json['OGTargetCalories'],
        isVeg: json["IsVeg"],
        dietCategoryName: json["DietCategoryName"],
        masterItemId: json["MasterItemId"],
        foodSubType: json["FoodSubType"],
        dietCategoryId: json["DietCategoryId"],
        itemId: json["ItemId"],
        isRecipe: json["IsRecipe"] ?? "0",
        alternateFoods: json["AlternateFoods"] == null ? [] : List<AlternateFoods>.from(json["AlternateFoods"]!.map((x) => AlternateFoods.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "IsAddedByTrainer": isAddedByTrainer,
        "ProtiensInGms": protiensInGms,
        "FibersInGms": fibersInGms,
        "FatsInGms": fatsInGms,
        "CarbsInGms": carbsInGms,
        "RecordId": recordId,
        "ItemName": itemName,
        "QuantityInGms": quantityInGms,
        "Calories": calories,
        "QuantityUnits": quantityUnits,
        "Quantity": quantity,
        "RecordDate": recordDate,
        "MealId": mealId,
        "QuantityInMl": quantityInMl,
        "OGTargetCalories": ogTargetCalories,
        "IsVeg": isVeg,
        "DietCategoryName": dietCategoryName,
        "MasterItemId": masterItemId,
        "FoodSubType": foodSubType,
        "DietCategoryId": dietCategoryId,
        "ItemId": itemId,
        "AlternateFoods": alternateFoods?.map((x) => x.toJson()).toList(),
      };
}

class AlternateFoods {
  String? isAddedByTrainer;
  String? protiensInGms;
  String? recordId;
  String? mealId;
  String? fibersInGms;
  String? quantity;
  String? calories;
  String? foodSubType;
  String? quantityUnits;
  String? itemId;
  String? masterItemId;
  String? quantityInMl;
  String? dietCategoryName;
  String? quantityInGms;
  String? fatsInGms;
  String? itemName;
  String? dietCategoryId;
  String? carbsInGms;
  String? parentItemId;
  String? isVeg;

  AlternateFoods({
    this.isAddedByTrainer,
    this.protiensInGms,
    this.recordId,
    this.mealId,
    this.fibersInGms,
    this.quantity,
    this.calories,
    this.foodSubType,
    this.quantityUnits,
    this.itemId,
    this.masterItemId,
    this.quantityInMl,
    this.dietCategoryName,
    this.quantityInGms,
    this.fatsInGms,
    this.itemName,
    this.dietCategoryId,
    this.carbsInGms,
    this.parentItemId,
    this.isVeg,
  });

  factory AlternateFoods.fromJson(Map<String, dynamic> json) {
    return AlternateFoods(
      isAddedByTrainer: json["IsAddedByTrainer"],
      protiensInGms: json["ProtiensInGms"],
      recordId: json["RecordId"],
      mealId: json["MealId"],
      fibersInGms: json["FibersInGms"],
      quantity: json["Quantity"],
      calories: json["Calories"],
      foodSubType: json["FoodSubType"],
      quantityUnits: json["QuantityUnits"],
      itemId: json["ItemId"],
      masterItemId: json["MasterItemId"],
      quantityInMl: json["QuantityInMl"],
      dietCategoryName: json["DietCategoryName"],
      quantityInGms: json["QuantityInGms"],
      fatsInGms: json["FatsInGms"],
      itemName: json["ItemName"],
      dietCategoryId: json["DietCategoryId"],
      carbsInGms: json["CarbsInGms"],
      parentItemId: json["ParentItemId"],
      isVeg: json["IsVeg"],
    );
  }

  Map<String, dynamic> toJson() => {
        "IsAddedByTrainer": isAddedByTrainer,
        "ProtiensInGms": protiensInGms,
        "RecordId": recordId,
        "MealId": mealId,
        "FibersInGms": fibersInGms,
        "Quantity": quantity,
        "Calories": calories,
        "FoodSubType": foodSubType,
        "QuantityUnits": quantityUnits,
        "ItemId": itemId,
        "MasterItemId": masterItemId,
        "QuantityInMl": quantityInMl,
        "DietCategoryName": dietCategoryName,
        "QuantityInGms": quantityInGms,
        "FatsInGms": fatsInGms,
        "ItemName": itemName,
        "DietCategoryId": dietCategoryId,
        "CarbsInGms": carbsInGms,
        "ParentItemId": parentItemId,
        "IsVeg": isVeg,
      };
}

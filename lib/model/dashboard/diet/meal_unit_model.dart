import 'dart:convert';

MealUnits mealUnitsFromJson(String str) => MealUnits.fromJson(json.decode(str));

String mealUnitsToJson(MealUnits data) => json.encode(data.toJson());

class MealUnits {
  List<MealUnit> primarySource;
  List<MealUnit> mealUnits;

  MealUnits({
    required this.primarySource,
    required this.mealUnits,
  });

  factory MealUnits.fromJson(Map<String, dynamic> json) => MealUnits(
    primarySource: List<MealUnit>.from(json["PrimarySource"].map((x) => MealUnit.fromJson(x))),
    mealUnits: List<MealUnit>.from(json["MealUnits"].map((x) => MealUnit.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "PrimarySource": List<dynamic>.from(primarySource.map((x) => x.toJson())),
    "MealUnits": List<dynamic>.from(mealUnits.map((x) => x.toJson())),
  };
}

class MealUnit {
  String displayName;
  String value;

  MealUnit({
    required this.displayName,
    required this.value,
  });

  factory MealUnit.fromJson(Map<String, dynamic> json) => MealUnit(
    displayName: json["DisplayName"],
    value: json["Value"],
  );

  Map<String, dynamic> toJson() => {
    "DisplayName": displayName,
    "Value": value,
  };
}

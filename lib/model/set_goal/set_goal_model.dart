import 'activity_level_model.dart';
import 'body_fat_model.dart';
import 'food_type_model.dart';
import 'gender_model.dart';
import 'goal_model.dart';
import 'pace_model.dart';

class SetGoalModel {
  List<GenderModel>? gender;
  List<BodyFatModel>? bodyFat;
  List<GoalModel>? goal;
  List<PaceModel>? pace;
  List<ActivityLevelModel>? activityLevel;
  List<FoodTypeModel>? foodType;

  SetGoalModel({
    this.gender,
    this.bodyFat,
    this.goal,
    this.pace,
    this.activityLevel,
    this.foodType,
  });

  SetGoalModel.fromJson(Map<String, dynamic> json) {
    if (json['gender'] != null) {
      gender = <GenderModel>[];
      json['gender'].forEach((v) {
        gender!.add(GenderModel.fromJson(v));
      });
    }
    if (json['bodyFat'] != null) {
      bodyFat = <BodyFatModel>[];
      json['bodyFat'].forEach((v) {
        bodyFat!.add(BodyFatModel.fromJson(v));
      });
    }
    if (json['goal'] != null) {
      goal = <GoalModel>[];
      json['goal'].forEach((v) {
        goal!.add(GoalModel.fromJson(v));
      });
    }
    if (json['pace'] != null) {
      pace = <PaceModel>[];
      json['pace'].forEach((v) {
        pace!.add(PaceModel.fromJson(v));
      });
    }
    if (json['activityLevel'] != null) {
      activityLevel = <ActivityLevelModel>[];
      json['activityLevel'].forEach((v) {
        activityLevel!.add(ActivityLevelModel.fromJson(v));
      });
    }
    if (json['foodType'] != null) {
      foodType = <FoodTypeModel>[];
      json['foodType'].forEach((v) {
        foodType!.add(FoodTypeModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (gender != null) {
      data['gender'] = gender!.map((v) => v.toJson()).toList();
    }
    if (bodyFat != null) {
      data['bodyFat'] = bodyFat!.map((v) => v.toJson()).toList();
    }
    if (goal != null) {
      data['goal'] = goal!.map((v) => v.toJson()).toList();
    }
    if (pace != null) {
      data['pace'] = pace!.map((v) => v.toJson()).toList();
    }
    if (activityLevel != null) {
      data['activityLevel'] = pace!.map((v) => v.toJson()).toList();
    }
    if (foodType != null) {
      data['foodType'] = foodType!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

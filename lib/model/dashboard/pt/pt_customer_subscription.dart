// To parse this JSON data, do
//
//     final ptCustomerSubscription = ptCustomerSubscriptionFromJson(jsonString);

import 'dart:convert';

import 'package:strong_kiddo/model/dashboard/my_profile/membership_plans_model.dart';

PtCustomerSubscription ptCustomerSubscriptionFromJson(String str) => PtCustomerSubscription.fromJson(json.decode(str));

String ptCustomerSubscriptionToJson(PtCustomerSubscription data) => json.encode(data.toJson());

class PtCustomerSubscription {
  List<dynamic> categoryList;
  String isPtActive;
  List<MembershipPlan> ptCustomerSubscriptions;
  String isRequestedButton;
  List<dynamic> trainersList;
  List<dynamic> overAllStats;
  List<dynamic> promotions;

  PtCustomerSubscription({
    required this.categoryList,
    required this.isPtActive,
    required this.ptCustomerSubscriptions,
    required this.isRequestedButton,
    required this.trainersList,
    required this.overAllStats,
    required this.promotions,
  });

  factory PtCustomerSubscription.fromJson(Map<String, dynamic> json) => PtCustomerSubscription(
        categoryList: List<dynamic>.from(json["CategoryList"].map((x) => x)),
        isPtActive: json["IsPTActive"] ?? "",
        ptCustomerSubscriptions: List<MembershipPlan>.from(json["PTCustomerSubscriptions"].map((x) => MembershipPlan.fromJson(x))),
        isRequestedButton: json["IsRequestedButton"] ?? "",
        trainersList: List<dynamic>.from(json["TrainersList"].map((x) => x)),
        overAllStats: List<dynamic>.from(json["OverAllStats"].map((x) => x)),
        promotions: List<dynamic>.from(json["Promotions"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "CategoryList": List<dynamic>.from(categoryList.map((x) => x)),
        "IsPTActive": isPtActive,
        "PTCustomerSubscriptions": List<dynamic>.from(ptCustomerSubscriptions.map((x) => x.toJson())),
        "IsRequestedButton": isRequestedButton,
        "TrainersList": List<dynamic>.from(trainersList.map((x) => x)),
        "OverAllStats": List<dynamic>.from(overAllStats.map((x) => x)),
        "Promotions": List<dynamic>.from(promotions.map((x) => x)),
      };
}

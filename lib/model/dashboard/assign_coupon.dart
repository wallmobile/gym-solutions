// To parse this JSON data, do
//
//     final assignCoupon = assignCouponFromJson(jsonString);

import 'dart:convert';

AssignCoupon assignCouponFromJson(String str) => AssignCoupon.fromJson(json.decode(str));

String assignCouponToJson(AssignCoupon data) => json.encode(data.toJson());

class AssignCoupon {
  String message;
  List<AssignedCoupon> assignedCoupons;
  int assignedCount;
  int maxCount;
  String apiTransactionId;

  AssignCoupon({
    required this.message,
    required this.assignedCoupons,
    required this.assignedCount,
    required this.maxCount,
    required this.apiTransactionId,
  });

  factory AssignCoupon.fromJson(Map<String, dynamic> json) => AssignCoupon(
    message: json["message"],
    assignedCoupons: List<AssignedCoupon>.from(json["assignedCoupons"].map((x) => AssignedCoupon.fromJson(x))),
    assignedCount: json["assignedCount"],
    maxCount: json["maxCount"],
    apiTransactionId: json["apiTransactionID"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "assignedCoupons": List<dynamic>.from(assignedCoupons.map((x) => x.toJson())),
    "assignedCount": assignedCount,
    "maxCount": maxCount,
    "apiTransactionID": apiTransactionId,
  };
}

class AssignedCoupon {
  String offerImage;
  String offerBrandImage;
  String offerBrandName;
  String offerTitle;
  String offerAbout;


  String offerTermsAndConditions;
  String offerFaq;
  String offerImageInside;
  String offerSubTitle;
  String offerHowToRedeem;
  String offerLink;
  String offerAssignmentId;
  String offerId;
  String couponCode;
  DateTime expiry;
  String offerRedirection;
  String offerKeyPoints;
  String couponTerms;
  String offerAchievement;
  String channelName;
  String programName;
  String planId;

  AssignedCoupon({
    required this.offerImage,
    required this.offerBrandImage,
    required this.offerBrandName,
    required this.offerTitle,
    required this.offerAbout,
    required this.offerTermsAndConditions,
    required this.offerFaq,
    required this.offerImageInside,
    required this.offerSubTitle,
    required this.offerHowToRedeem,
    required this.offerLink,
    required this.offerAssignmentId,
    required this.offerId,
    required this.couponCode,
    required this.expiry,
    required this.offerRedirection,
    required this.offerKeyPoints,
    required this.couponTerms,

    required this.offerAchievement,
    required this.channelName,
    required this.programName,
    required this.planId,
  });

  factory AssignedCoupon.fromJson(Map<String, dynamic> json) => AssignedCoupon(
    offerImage: json["OfferImage"],
    offerBrandImage: json["OfferBrandImage"],
    offerBrandName: json["OfferBrandName"],
    offerTitle: json["OfferTitle"],
    offerAbout: json["OfferAbout"],
    offerTermsAndConditions: json["OfferTermsAndConditions"],
    offerFaq: json["OfferFAQ"],
    offerImageInside: json["OfferImageInside"],
    offerSubTitle: json["OfferSubTitle"],
    offerHowToRedeem: json["OfferHowToRedeem"],
    offerLink: json["OfferLink"],
    offerAssignmentId: json["OfferAssignmentId"],
    offerId: json["OfferId"],
    couponCode: json["CouponCode"],
    expiry: DateTime.parse(json["Expiry"]),
    offerRedirection: json["OfferRedirection"],
    offerKeyPoints: json["OfferKeyPoints"],
    couponTerms: json["CouponTerms"],

    offerAchievement: json["OfferAchievement"],
    channelName: json["ChannelName"],
    programName: json["ProgramName"],
    planId: json["PlanId"],

  );

  Map<String, dynamic> toJson() => {
    "OfferImage": offerImage,
    "OfferBrandImage": offerBrandImage,
    "OfferBrandName": offerBrandName,
    "OfferTitle": offerTitle,
    "OfferAbout": offerAbout,
    "OfferTermsAndConditions": offerTermsAndConditions,
    "OfferFAQ": offerFaq,
    "OfferImageInside": offerImageInside,
    "OfferSubTitle": offerSubTitle,
    "OfferHowToRedeem": offerHowToRedeem,
    "OfferLink": offerLink,
    "OfferAssignmentId": offerAssignmentId,
    "OfferId": offerId,
    "CouponCode": couponCode,
    "Expiry": expiry.toIso8601String(),
    "OfferRedirection": offerRedirection,
    "OfferKeyPoints": offerKeyPoints,
    "CouponTerms": couponTerms,
    "OfferAchievement": offerAchievement,
    "ChannelName": channelName,
    "ProgramName": programName,
    "PlanId": planId,
  };
}

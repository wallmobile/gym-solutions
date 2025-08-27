// To parse this JSON data, do
//
//     final myCoupons = myCouponsFromJson(jsonString);

import 'dart:convert';

MyCoupons myCouponsFromJson(String str) => MyCoupons.fromJson(json.decode(str));

String myCouponsToJson(MyCoupons data) => json.encode(data.toJson());

class MyCoupons {
  String message;
  List<AssignedCoupon> assignedCoupons;
  String assignedCouponsCount;

  MyCoupons({
    required this.message,
    required this.assignedCoupons,
    required this.assignedCouponsCount,
  });

  factory MyCoupons.fromJson(Map<String, dynamic> json) => MyCoupons(
    message: json["message"],
    assignedCoupons: List<AssignedCoupon>.from(json["assignedCoupons"].map((x) => AssignedCoupon.fromJson(x))),
    assignedCouponsCount: json["assignedCouponsCount"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "assignedCoupons": List<dynamic>.from(assignedCoupons.map((x) => x.toJson())),
    "assignedCouponsCount": assignedCouponsCount,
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
  OfferRedirection offerRedirection;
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
    offerRedirection: offerRedirectionValues.map[json["OfferRedirection"]]!,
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
    "OfferRedirection": offerRedirectionValues.reverse[offerRedirection],
    "OfferKeyPoints": offerKeyPoints,
    "CouponTerms": couponTerms,
    "OfferAchievement": offerAchievement,
    "ChannelName": channelName,
    "ProgramName": programName,
    "PlanId": planId,
  };
}

enum OfferRedirection {
  BROWSER,
  PLATFORM
}

final offerRedirectionValues = EnumValues({
  "browser": OfferRedirection.BROWSER,
  "platform": OfferRedirection.PLATFORM
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

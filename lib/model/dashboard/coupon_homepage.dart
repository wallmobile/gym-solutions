// To parse this JSON data, do
//
//     final couponHomePage = couponHomePageFromJson(jsonString);

import 'dart:convert';

CouponHomePage couponHomePageFromJson(String str) => CouponHomePage.fromJson(json.decode(str));

String couponHomePageToJson(CouponHomePage data) => json.encode(data.toJson());

class CouponHomePage {
  String message;
  List<AssignedCoupon> assignedCoupons;
  List<Content> carouselContent;
  List<Content> scrollingTopContent;
  String assignedCouponsCount;

  CouponHomePage({
    required this.message,
    required this.assignedCoupons,
    required this.carouselContent,
    required this.scrollingTopContent,
    required this.assignedCouponsCount,
  });

  factory CouponHomePage.fromJson(Map<String, dynamic> json) => CouponHomePage(
    message: json["message"],
    assignedCoupons: List<AssignedCoupon>.from(json["assignedCoupons"].map((x) => AssignedCoupon.fromJson(x))),
    carouselContent: List<Content>.from(json["CarouselContent"].map((x) => Content.fromJson(x))),
    scrollingTopContent: List<Content>.from(json["ScrollingTopContent"].map((x) => Content.fromJson(x))),
    assignedCouponsCount: json["assignedCouponsCount"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "assignedCoupons": List<dynamic>.from(assignedCoupons.map((x) => x.toJson())),
    "CarouselContent": List<dynamic>.from(carouselContent.map((x) => x.toJson())),
    "ScrollingTopContent": List<dynamic>.from(scrollingTopContent.map((x) => x.toJson())),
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

class Content {
  String image;
  String? offerImage;
  String? offerLink;
  String video;
  String id;
  String link;
  String metadata;
  String url;
  String? brand;
  String? smallImage;

  Content({
    required this.image,
    this.offerImage,
    this.offerLink,
    required this.video,
    required this.id,
    required this.link,
    required this.metadata,
    required this.url,
    this.brand,
    this.smallImage,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
    image: json["Image"],
    offerImage: json["OfferImage"],
    offerLink: json["OfferLink"],
    video: json["Video"],
    id: json["ID"],
    link: json["LINK"],
    metadata: json["METADATA"],
    url: json["URL"],
    brand: json["Brand"],
    smallImage: json["SmallImage"],
  );

  Map<String, dynamic> toJson() => {
    "Image": image,
    "OfferImage": offerImage,
    "OfferLink": offerLink,
    "Video": video,
    "ID": id,
    "LINK": link,
    "METADATA": metadata,
    "URL": url,
    "Brand": brand,
    "SmallImage": smallImage,
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

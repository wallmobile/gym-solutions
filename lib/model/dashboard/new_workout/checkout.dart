import 'dart:convert';

Checkout checkoutFromJson(String str) => Checkout.fromJson(json.decode(str));

String checkoutToJson(Checkout data) => json.encode(data.toJson());

class Checkout {
  String blogWebUrl;
  String blogId;
  String redirectLink;
  String todaysBodyPartWorkout;
  String qrCodeType;
  String isCheckedIn;
  String isPersonlized;
  String isRestDay;
  String checkinTime;
  String todaysBodyPartWorkoutId;
  String scanBodyPartId;
  String checkedInId;
  String checkinTimeFormated;

  Checkout({
    required this.blogWebUrl,
    required this.blogId,
    required this.redirectLink,
    required this.todaysBodyPartWorkout,
    required this.qrCodeType,
    required this.isCheckedIn,
    required this.isPersonlized,
    required this.isRestDay,
    required this.checkinTime,
    required this.todaysBodyPartWorkoutId,
    required this.scanBodyPartId,
    required this.checkedInId,
    required this.checkinTimeFormated,
  });

  factory Checkout.fromJson(Map<String, dynamic> json) => Checkout(
    blogWebUrl: json["BlogWebURL"]??"",
    blogId: json["BlogId"]??"",
    redirectLink: json["RedirectLink"]??"",
    todaysBodyPartWorkout: json["TodaysBodyPartWorkout"]??"",
    qrCodeType: json["QRCodeType"]??"",
    isCheckedIn: json["IsCheckedIn"]??"",
    isPersonlized: json["isPersonlized"]??"",
    isRestDay: json["IsRestDay"]??"",
    checkinTime:(json["CheckinTime"])??"",
    todaysBodyPartWorkoutId: json["TodaysBodyPartWorkoutId"]??"",
    scanBodyPartId: json["ScanBodyPartId"]??"",
    checkedInId: json["CheckedInId"]??"",
    checkinTimeFormated: json["CheckinTimeFormated"]??"",
  );

  Map<String, dynamic> toJson() => {
    "BlogWebURL": blogWebUrl,
    "BlogId": blogId,
    "RedirectLink": redirectLink,
    "TodaysBodyPartWorkout": todaysBodyPartWorkout,
    "QRCodeType": qrCodeType,
    "IsCheckedIn": isCheckedIn,
    "isPersonlized": isPersonlized,
    "IsRestDay": isRestDay,
    "CheckinTime": checkinTime,
    "TodaysBodyPartWorkoutId": todaysBodyPartWorkoutId,
    "ScanBodyPartId": scanBodyPartId,
    "CheckedInId": checkedInId,
    "CheckinTimeFormated": checkinTimeFormated,
  };
}

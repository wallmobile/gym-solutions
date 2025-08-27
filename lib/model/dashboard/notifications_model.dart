// To parse this JSON data, do
//
//     final notificationsModel = notificationsModelFromJson(jsonString);

import 'dart:convert';

NotificationsModel notificationsModelFromJson(String str) => NotificationsModel.fromJson(json.decode(str));

String notificationsModelToJson(NotificationsModel data) => json.encode(data.toJson());

class NotificationsModel {
  String totalCount;
  List<NotificationList> notificationList;

  NotificationsModel({
    required this.totalCount,
    required this.notificationList,
  });

  factory NotificationsModel.fromJson(Map<String, dynamic> json) => NotificationsModel(
    totalCount: json["TotalCount"],
    notificationList: List<NotificationList>.from(json["NotificationList"].map((x) => NotificationList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "TotalCount": totalCount,
    "NotificationList": List<dynamic>.from(notificationList.map((x) => x.toJson())),
  };
}

class NotificationList {
  String notificationDescription;
  String createdAt;
  int notificationId;
  String link;
  bool isRead;
  String notificationTitle;

  NotificationList({
    required this.notificationDescription,
    required this.createdAt,
    required this.notificationId,
    required this.link,
    required this.isRead,
    required this.notificationTitle,
  });

  factory NotificationList.fromJson(Map<String, dynamic> json) => NotificationList(
    notificationDescription: json["NotificationDescription"],
    createdAt: json["CreatedAt"],
    notificationId: json["NotificationId"],
    link: json["Link"],
    isRead: json["isRead"],
    notificationTitle: json["NotificationTitle"],
  );

  Map<String, dynamic> toJson() => {
    "NotificationDescription": notificationDescription,
    "CreatedAt": createdAt,
    "NotificationId": notificationId,
    "Link": link,
    "isRead": isRead,
    "NotificationTitle": notificationTitle,
  };
}

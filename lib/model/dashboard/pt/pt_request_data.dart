// To parse this JSON data, do
//
//     final ptRequestsData = ptRequestsDataFromJson(jsonString);

import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:strong_kiddo/utils/app_string.dart';

PtRequestsData ptRequestsDataFromJson(String str) => PtRequestsData.fromJson(json.decode(str));

String ptRequestsDataToJson(PtRequestsData data) => json.encode(data.toJson());

class PtRequestsData {
  List<PtRequest> ptRequests;

  PtRequestsData({
    required this.ptRequests,
  });

  factory PtRequestsData.fromJson(Map<String, dynamic> json) => PtRequestsData(
        ptRequests: List<PtRequest>.from(json["PTRequests"].map((x) => PtRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "PTRequests": List<dynamic>.from(ptRequests.map((x) => x.toJson())),
      };
}

class PtRequest {
  String description;
  String sessionId;
  String noShowButton;
  String title;
  String requestTime;
  String recordTime;
  String isNoShow;
  String checkInId;

  PtRequest({
    required this.description,
    required this.sessionId,
    required this.noShowButton,
    required this.title,
    required this.requestTime,
    required this.recordTime,
    required this.isNoShow,
    required this.checkInId,
  });

  factory PtRequest.fromJson(Map<String, dynamic> json) => PtRequest(
        description: json["Description"] ?? "",
        sessionId: json["SessionId"] ?? "",
        noShowButton: json["NoShowButton"] ?? "",
        title: json["Title"] ?? "-",
        requestTime: json["RequestTime"] ?? "",
        recordTime: json["RecordTime"] ?? "",
        isNoShow: json["IsNoShow"] ?? "",
        checkInId: json["CheckInId"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "Description": description,
        "SessionId": sessionId,
        "NoShowButton": noShowButton,
        "Title": title,
        "RequestTime": requestTime,
        "RecordTime": recordTime,
        "IsNoShow": isNoShow,
        "CheckInId": checkInId,
      };

  String get topic {
    if (title.isNotEmpty) {
      return title;
    }
    return AppString.weightTraining;
  }

  String get time {
    try {
      DateTime parsedDate = DateFormat("dd/MM/yyyy hh:mm a").parse(requestTime);
      String formattedDate = DateFormat("d MMM yyyy, HH:mm").format(parsedDate);
      return formattedDate;
    } catch (_) {
      return requestTime;
    }
  }
}

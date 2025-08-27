import 'dart:convert';

class ApiResponseModel {
  String? extraParam;
  String? status;
  String? data;
  String? statusCode;
  String? message;

  ApiResponseModel({
    this.extraParam,
    this.status,
    this.data,
    this.statusCode,
    this.message,
  });
  factory ApiResponseModel.fromJson(Map<String, dynamic> data) => ApiResponseModel(
        extraParam: data["extra_param"],
        status: data["status"],
        data: json.encode(data["data"]),
        statusCode: data["status_code"],
        message: data["message"],
      );

  Map<String, dynamic> toJson() => {
        "extra_param": extraParam,
        "status": status,
        "data": data,
        "status_code": statusCode,
        "message": message,
      };
}

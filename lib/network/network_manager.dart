import 'dart:convert';
import 'dart:developer';

// import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/api_response_model.dart';
import 'package:strong_kiddo/network/api_constants.dart';
// import 'package:http_parser/http_parser.dart';

class NetworkManager {
  static Future<ApiResponseModel> makeAPICall({String? path, Map<String, dynamic>? params, Map<String, String>? header}) async {
    final prefs = await SharedPreferences.getInstance();
    ApiResponseModel parsedJson = ApiResponseModel();
    try {
      Map<String, String>? headers;
      if (header == null) {
        headers = <String, String>{
          'Content-Type': ApiConstants().defaultContentType,
          'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!,
        };
      }
      if(params!.containsKey("CustomerUserId")) {
        debugPrint("INSIDE MODIFIED");
        if(params["CustomerUserId"].toString().isEmpty) {
          final prefs = await SharedPreferences.getInstance();
          params["CustomerUserId"] = await prefs.getString("CUSTOMER_USER_ID") ?? "";

        }
      }
      String encodedBody = params!.entries.map((e) => "${e.key}=${Uri.encodeQueryComponent(e.value.toString())}").join("&");
      final response = await http.post(
        Uri.parse(ApiConstants().apiBaseUrl + ApiConstants().apiVersion + path!.trim()),
        headers: headers,
        body: encodedBody,
      );
      if (kDebugMode) {
        String api1 = appConfig!.apiKey!;
        String appName = appConfig!.appName!;
        String? api2 = prefs.getString("FITNESS_CENTER_PAYLOAD");
        // mujjafarLog('NETWORK RESPONSE FOR PATH $path WITH PARAMS $params -> ${response.request.toString()} IS : ${response.body} AND ${response.reasonPhrase}');
        log("App Name ===> $appName & Selected API  $api2");
        log("API  ===> ${appConfig?.appName} ${ApiConstants().apiVersion + api1}");
        log("API KEY  ===> ${headers?['Authorization']}");
        log("URL  ===> ${response.request}");
        log('PARAMS ===> $params');
        log('Response ===> ${response.body}');
      }
      if (response.statusCode == 200) {
        parsedJson = ApiResponseModel.fromJson(json.decode(response.body));
      } else {
        parsedJson.statusCode = response.statusCode.toString();
        parsedJson.message = "REQUEST FAILED WITH SOME ERROR";
      }
      return parsedJson;
    } catch (exception) {
      if (kDebugMode) {
        print('CATCH ERROR ==> ${exception.toString()}');
      }
      rethrow;
    }
  }

  ///      -------------------------- Multipart request --------------------------------------
/*
  static Future<dynamic> multiPartApiCall({
    required String path,
    Map<String, dynamic>? params,
    Map<String, String>? header,
    MediaType? mediaType,
    required String field,
    required String fileName,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    try {
      Map<String, String>? headers;
      if (header == null) {
        headers = <String, String> {
          'Content-Type': ApiConstants().defaultContentType,
          'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!,
        };
      }
      var request = http.MultipartRequest('POST', Uri.parse(ApiConstants().apiBaseUrl + ApiConstants().apiVersion + path.trim()));
      request.files.add(http.MultipartFile(
        field,
        File(fileName).readAsBytes().asStream(),
        File(fileName).lengthSync(),
        filename: fileName.split("/").last,
        contentType: mediaType ?? MediaType('image', 'png'),
      ));

      params?.forEach((key, value) => request.fields[key] = value.toString());

      var response = await request.send();
      if (kDebugMode) {
        String api1 = appConfig!.apiKey!;
        String appName = appConfig!.appName!;
        String? api2 = prefs.getString("FITNESS_CENTER_PAYLOAD");
        log("App Name ===> $appName & Selected API  $api2");
        log("API  ===> ${ApiConstants().apiVersion + api1}");
        log("URL  ===> ${response.request}");
        request.files.forEach((element) {
        log("files  ===> ${element.field} : ${element.filename}");
        },);
        log('PARAMS ===> $params');
        log('Response ===> ${response.statusCode}');
        log('Response ===> ${response.stream}');
      }
      return response;
    } catch (exception) {
      if (kDebugMode) {
        print('CATCH ERROR ==> ${exception.toString()}');
      }
      rethrow;
    }
  }
*/

  // static Future<ApiResponseModel> makeMeasurementAPICall({String? path, Map<String, dynamic>? params, Map<String, String>? header}) async
  // {
  //   ApiResponseModel parsedJson = ApiResponseModel();
  //   try
  //   {
  //     Map<String, String>? headers;
  //     if (header == null)
  //     {
  //       headers = <String, String>
  //       {
  //         'Content-Type': ApiConstants().defaultContentType,
  //         'Authorization': ApiConstants().measurementApiKey,
  //       };
  //     }
  //     String encodedBody = params!.entries.map((e) => "${e.key}=${Uri.encodeQueryComponent(e.value.toString())}").join("&");
  //     // String encodedBody = params!.keys.map((key) => "$key=${params[key]}").join("&");
  //     final response = await http.post(
  //       Uri.parse(ApiConstants().apiBaseUrl + ApiConstants().apiVersion + path!),
  //       headers: headers,
  //       body: encodedBody,
  //     );
  //     if (kDebugMode)
  //     {
  //       final prefs = await SharedPreferences.getInstance();
  //       String api1 = appConfig!.apiKey!;
  //       String appName = appConfig!.appName!;
  //       String? api2 = prefs.getString("FITNESS_CENTER_PAYLOAD");
  //       mujjafarLog("App Name: $appName & API: $api1");
  //       mujjafarLog("App Name: $appName & Selected API: $api2");
  //       print('NETWORK RESPONSE FOR PATH $path WITH PARAMS $params -> ${response.request.toString()} IS : ${response.body} AND ${response.reasonPhrase}');
  //     }
  //     if(response.statusCode == 200)
  //     {
  //       parsedJson = ApiResponseModel.fromJson(json.decode(response.body));
  //     }
  //     else
  //     {
  //       parsedJson.statusCode = response.statusCode.toString();
  //       parsedJson.message = "REQUEST FAILED WITH SOME ERROR";
  //     }
  //     return parsedJson;
  //   }
  //   catch (exception)
  //   {
  //     if (kDebugMode)
  //     {
  //       print('CATCH ERROR ==> ${exception.toString()}');
  //     }
  //     rethrow;
  //   }
  // }

//      -------------------------- DLT OPT SECTION START --------------------------------------

  static Future<ApiResponseModel> makeDLTAPICall({String? path, Map<String, dynamic>? params}) async {
    ApiResponseModel parsedJson = ApiResponseModel();
    try {
      final response = await http.post(Uri.parse(path!), body: params);
      if (response.statusCode == 200) {
        parsedJson = ApiResponseModel.fromJson(json.decode(response.body));
      } else {
        parsedJson.statusCode = response.statusCode.toString();
        parsedJson.message = "REQUEST FAILED WITH SOME ERROR";
      }
      mujjafarLog('DLT OTP API CALL RESPONSE FOR PATH $path WITH PARAMS $params -> ${response.request.toString()} IS : ${response.body} AND ${response.reasonPhrase}');

      return parsedJson;
    } catch (exception) {
      if (kDebugMode) {
        print('CATCH ERROR ==> ${exception.toString()}');
      }
      rethrow;
    }
  }
//      -------------------------- DLT OPT SECTION END --------------------------------------
}

void mujjafarLog(String value) {
  if (kDebugMode) {
    print(value);
  }
}

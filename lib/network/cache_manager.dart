/*
 * Created or updated by Mujjafar Momin on 16/09/24, 6:16 pm
 *  Copyright (c) 2024 . All rights reserved for Ask Qx Lab.
 * Last modified on 16/09/24, 6:16 pm
 */

import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/model/api_response_model.dart';
import 'package:strong_kiddo/utils/data_persistence.dart';

import 'network_manager.dart';
class CacheManager {
  CacheManager._();

  static final CacheManager _manager = CacheManager._();

  static CacheManager get instance => _manager;

  void setSyncTime(String key) async {
    saveStringToSharedPreferences("${key}_datetime", DateTime.now().toIso8601String());
  }

  Future<bool> needToSync(String key, int cacheForTime) async {
    DateTime now = DateTime.now();
    final oldTime = await retrieveStringFromSharedPreferences("${key}_datetime");
    if (oldTime == null || oldTime.toString().isEmpty) {
      return true;
    }
    final diff = now.difference(DateTime.parse(oldTime)).inHours > cacheForTime;
    return diff;
  }

  Future<bool> cacheData(String data, String key) async {
    log("CacheManager cacheData :->  $data");
    saveStringToSharedPreferences(key, data);
    setSyncTime(key);
    return true;
  }

  Future<bool> removeFromCache(List<String> list) async {
    log("CacheManager removed :->  $list");
    final prefs = await SharedPreferences.getInstance();
    list.forEach((key) async {
      await prefs.remove(key);
      await prefs.remove("${key}_datetime");
    });
    return true;
  }

  Future<ApiResponseModel> cache(String key) async {
    final data = await retrieveStringFromSharedPreferences(key);
    if (data != null && data.toString().isNotEmpty) {
      Map<String, dynamic> jsonData = json.decode(data);
      if (jsonData['data'] is String) {
        try {
          jsonData['data'] = json.decode(jsonData['data']);
        } catch (e) {
          log("CacheManager error decoding 'data' field: $e");
        }
      }

      ApiResponseModel response = ApiResponseModel.fromJson(jsonData);
      log("CacheManager : $key\n ${response.toJson()} \n");
      return response;
    }
    return ApiResponseModel();
  }

  Future<ApiResponseModel> makeAPICall({
    required String path,
    required Map<String, dynamic> params,
    Map<String, String>? header,
    int cacheForTime = 4,
  }) async {
    ApiResponseModel jsonResponse;
    final syncTime = await needToSync(path, cacheForTime);

    if (syncTime) {
      jsonResponse = await NetworkManager.makeAPICall(path: path, params: params, header: header);
      log("CacheManager saved data  :->  ${jsonEncode(jsonResponse.toJson())}");
      cacheData(jsonEncode(jsonResponse.toJson()), path);
    } else {
      jsonResponse = await cache(path);
    }

    if (jsonResponse.data == null) {
      jsonResponse = await NetworkManager.makeAPICall(path: path, params: params, header: header);
    }

    return jsonResponse;
  }
}

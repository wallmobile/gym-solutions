import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:strong_kiddo/model/dashboard/assign_coupon.dart' as assign_coupon;
import 'package:strong_kiddo/model/dashboard/my_coupons.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/utils.dart';

import '../main_common.dart';
import '../model/dashboard/coupon_homepage.dart';
import 'api_constants.dart';

class OfferManager
{
  OfferManager._();

  static final OfferManager _instance = OfferManager._();

  static OfferManager get instance => _instance;

  /*Future<bool> isBetrFit() async
  {
    final prefs = await SharedPreferences.getInstance();
    String apikey = (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD") ?? "";
    return apikey == AppString.offerBetrFitApiKey;
    //return false;
  }*/

  static String callCDSAPI(Map json)
  {
    String cal = '';
    if (json.containsKey('CallCDSAPI'))
    {
      cal = json['CallCDSAPI'];
    }
    return cal;
  }


  Future<MyCoupons?> myCoupons({required Map<String, String> params, required String callCDSAPI}) async
  {
   // bool isB = await isBetrFit();
    debugPrint("CALL CDS API $callCDSAPI");
    // @Deepak - Remove other packages
    //if (isB || callCDSAPI == '1')
    if (callCDSAPI == '1')
    {
      debugPrint("BETR FIT OR ALLOWED");
    }
    else
    {
      print("CONDITION FAILED TO CALL API");
      return null;
    }

    final prefs = await SharedPreferences.getInstance();
    String platform = "";
    if(kIsWeb) {
      platform = "web";
    } else if(Platform.isIOS) {
      platform = "ios";
    } else if(Platform.isAndroid){
      platform = "android";
    } else {
      platform = "smartphone";
    }
    params.addAll({"device": platform});
    params.addAll({"platform": appConfig!.appName!});
    try
    {
      Map<String, String>? headers = <String, String>{'Content-Type': ApiConstants().defaultContentType, 'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!};
      final response = await http.post(Uri.parse('https://ydads.in/api/v1/my-coupons'), headers: headers, body: params);
      print(response);
      if (response.statusCode == 200)
      {
        debugPrint("MY COUPONS API CALLED ${response.body}");
        debugPrint("MY COUPONS API CALLED ${utf8.decode(response.bodyBytes)}");

        try {
          if(myCouponsFromJson(utf8.decode(response.bodyBytes)).assignedCoupons.isEmpty) {
            Utils().showInfoMessage(navigatorKey.currentContext!, "No Coupons Found", "Sorry, You don't have any coupons");
            Navigator.of(navigatorKey.currentContext!).pop();
            return myCouponsFromJson(utf8.decode(response.bodyBytes));
          } else {
            return myCouponsFromJson(utf8.decode(response.bodyBytes));
          }
        } catch(e) {
          return myCouponsFromJson(utf8.decode(response.bodyBytes));
        }


      }
      else
      {
        debugPrint("MY COUPONS API CALLED ${response.body}");
        Utils().showErrorMessage(navigatorKey.currentContext!, response.statusCode.toString(), AppString.somethingWentWrong);
      }
      return null;
    }
    catch (exception)
    {
      if (kDebugMode)
      {
        print('CATCH ERROR ==> ${exception.toString()}');
      }
      rethrow;
    }
  }

  Future<CouponHomePage?> couponHomePage({required Map<String, String> params, required String callCDSAPI}) async
  {
    // @Deepak - Remove other packages
    //bool isB = await isBetrFit();
    debugPrint("CALL CDS API $callCDSAPI");
   // if (isB || callCDSAPI == '1')
    if (callCDSAPI == '1')
    {
      debugPrint("BETR FIT OR ALLOWED");
    }
    else
    {
      return null;
    }
    final prefs = await SharedPreferences.getInstance();
    String platform = "";
    if(kIsWeb) {
      platform = "web";
    } else if(Platform.isIOS) {
      platform = "ios";
    } else if(Platform.isAndroid){
      platform = "android";
    } else {
      platform = "smartphone";
    }
    params.addAll({"device": platform});
    params.addAll({"platform": appConfig!.appName!});
    try
    {
      Map<String, String>? headers = <String, String>{'Content-Type': ApiConstants().defaultContentType, 'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!,};
      final response = await http.post(Uri.parse('https://ydads.in/api/v1/coupon-homepage'), headers: headers, body: params);
      if (response.statusCode == 200)
      {
        debugPrint("COUPON HOMEPAGE API CALLED ${response.body}");
        return couponHomePageFromJson(utf8.decode(response.bodyBytes));
      }
      else
      {
        debugPrint("COUPON HOMEPAGE API FAILED ${response.body}");
        //Utils().showErrorMessage(navigatorKey.currentContext!, response.statusCode.toString(), AppString.somethingWentWrong);
      }
      return null;
    }
    catch (exception)
    {
      if (kDebugMode)
      {
        print('CATCH ERROR ==> ${exception.toString()}');
      }
      rethrow;
    }
  }


  Future<CouponHomePage?> redeemCoupon({required Map<String, String> params, required String callCDSAPI, required String source}) async
  {
// @Deepak - Remove other packages
  //  bool isB = await isBetrFit();
    debugPrint("CALL CDS API $callCDSAPI");
   // if (isB || callCDSAPI == '1')
    if (callCDSAPI == '1')
    {
      debugPrint("BETR FIT OR ALLOWED");
    }
    else
    {
      return null;
    }
    final prefs = await SharedPreferences.getInstance();
    try
    {
      String platform = "";
      if(kIsWeb) {
        platform = "web";
      } else if(Platform.isIOS) {
        platform = "ios";
      } else if(Platform.isAndroid){
        platform = "android";
      } else {
        platform = "smartphone";
      }
      params.addAll({"device": platform});
      params.addAll({"platform": appConfig!.appName!});
      params.addAll({"winnings": source});
      print(params);
      debugPrint("REDEEM COUPON API CALLED");
      Map<String, String>? headers = <String, String>{'Content-Type': ApiConstants().defaultContentType, 'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!,};
      final response = await http.post(Uri.parse('https://ydads.in/api/v1/redeem-coupon'), headers: headers, body: params);
      if (response.statusCode == 200)
      {
        debugPrint("REDEEM COUPON API CALLED ${response.body}");
        // return couponHomePageFromJson(response.body);
      }
      else
      {
        debugPrint("REDEEM COUPON API FAILED ${response.body}");
        // Utils().showErrorMessage(navigatorKey.currentContext!, response.statusCode.toString(), AppString.somethingWentWrong);
      }
      return null;
    }
    catch (exception)
    {
      if (kDebugMode)
      {
        print('CATCH ERROR ==> ${exception.toString()}');
      }
      rethrow;
    }
  }



  Future<assign_coupon.AssignCoupon?> assignCoupon({required String programType, required String callCDSAPI, required String achievementType, required String useCase}) async
  {
    // @Deepak - Remove other packages
    //bool isB = await isBetrFit();
    debugPrint("CALL CDS API $callCDSAPI");
    //if (isB || callCDSAPI == '1')
    if (callCDSAPI == '1')
    {
      try
      {
        final prefs = await SharedPreferences.getInstance();

        String customerMobileNumber = await prefs.getString("CUSTOMER_MOB_NUMBER") ?? "";
        Map<String, String>? headers = <String, String>{'Content-Type': ApiConstants().defaultContentType, 'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!,};
        final bodyParams = {'program_name': programType, 'achievement_name': achievementType, 'customer_user_id': customerMobileNumber, 'use_case': useCase,};
        String platform = "";
        if(kIsWeb) {
          platform = "web";
        } else if(Platform.isIOS) {
          platform = "ios";
        } else if(Platform.isAndroid){
          platform = "android";
        } else {
          platform = "smartphone";
        }
        bodyParams.addAll({"device": platform});
        bodyParams.addAll({"platform": appConfig!.appName!});
        final response = await http.post(Uri.parse('https://ydads.in/api/v1/assign-coupon'), headers: headers, body: bodyParams);
        if (response.statusCode == 200)
        {
          debugPrint("ASSIGN COUPON API CALLED ${response.body}");
          return assign_coupon.assignCouponFromJson(response.body);
        }
        else
        {
          debugPrint("ASSIGN COUPON API FAILED ${response.body}");
          //Utils().showErrorMessage(navigatorKey.currentContext!, response.statusCode.toString(), AppString.somethingWentWrong);
        }
        return null;
      }
      catch (exception)
      {
        if (kDebugMode)
        {
          print('CATCH ERROR ==> ${exception.toString()}');
        }
        rethrow;
      }
    }
    else
    {
      return null;
    }
  }
}

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/confirmation_pop_up.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

import '../model/api_response_model.dart';
import '../model/dashboard/advertisement_content.dart';
import '../network/api_constants.dart';
import '../network/network_manager.dart';
import '../network/offer_manager.dart';
import '../view/dashboard/home/normal_bottom_navigation_bar.dart';
import '../view/dashboard/offers/congratulation_offer_screen.dart';
import 'data_persistence.dart';

class CommonApiHelper {
  CommonApiHelper._();

  static final CommonApiHelper _commonApiHelper = CommonApiHelper._();

  static CommonApiHelper get instance => _commonApiHelper;

  String trainerUserId = '';
  String trainerId = '';
  String customerUserId = '';

  Future<String> customerTrainerUser({required BuildContext context, required String customerUserId}) async {
    try {
      this.customerUserId = customerUserId;
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerTrainerUser,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        trainerUserId = data['TrainerUserId'] ?? "";
        trainerId = data['TrainerId'] ?? "";
        saveStringToSharedPreferences('TRAINER_ID', trainerId);
      }
      return trainerUserId;
    } catch (e, s) {
      debugPrint('customerTrainerUser=========>$e $s');
      return '';
    }
  }

  String noOfDaysRemained = '';

  bool get goalEnded {
    if (noOfDaysRemained.isNotEmpty) {
      int d = int.tryParse(noOfDaysRemained) ?? 0;
      return d <= 0;
    }
    return noOfDaysRemained == '0';
  }

  Future<String> setGoalDaysRemained({required BuildContext context, required String customerUserId}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().setGoalDaysRemained,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        noOfDaysRemained = data['NoOfDaysRemained'] ?? "0";
        debugPrint('noOfDaysRemained=========>$noOfDaysRemained');
      } else {
        noOfDaysRemained == '0';
      }
      return noOfDaysRemained;
    } catch (e) {
      noOfDaysRemained == '0';
      debugPrint('customerTrainerUser=========>$e');
      return '';
    }
  }
  Future<bool> makePayment({required Map<String, dynamic> params, bool showPopUp = true}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().makePayment,
        params: params,
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        if (showPopUp) {
          /*final isbetrfit = await OfferManager.instance.isBetrFit();
          if(isbetrfit){
            String callCDSAPI  = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
            OfferManager.instance
                .assignCoupon(
              programType: 'membership',
              callCDSAPI: callCDSAPI,
              achievementType: 'new_membership_general',
              useCase: "usecase4"
              //customerUserId: customerUserId,

            ).then(
                  (value) {
                if (value!.assignedCoupons.isNotEmpty) {
                  Future.delayed(Duration(milliseconds: 800), () {
                    navigateToScreen(
                      navigatorKey.currentContext!,
                      CongratulationOfferScreen(
                        assignedCoupons: value.assignedCoupons,
                        customerUserId: customerUserId,
                        trainerId: trainerId, callCDSApi: callCDSAPI,
                      ),
                    );
                  });
                }
              },
            );
            Loader.hide(navigatorKey.currentContext!);
          }else{*/
            final prefs = await SharedPreferences.getInstance();
            showConfirmationPopup(
              context: navigatorKey.currentContext!,
              onConfirm: () {
                navigateToPushAndRemoveUntilScreen(
                  navigatorKey.currentContext!,
                  NormalBottomNavigationBar(customerUserId: prefs.getString("CUSTOMER_USER_ID")!, trainerId: prefs.getString("TRAINER_ID")!),
                );
              },
              isConfirmOnly: false,
              confirmText: AppString.continueWord,
              title: AppString.purchasedMemberShip,
              subTitle: AppString.purchasedMemberShipMsg,
              imagePath: AppString.successCheckSvg,
            );
            Loader.hide(navigatorKey.currentContext!);
         // }
        }
      }else{
        Loader.hide(navigatorKey.currentContext!);
      }
      return true;
    } catch (e) {
      Loader.hide(navigatorKey.currentContext!);
      return false;
    }
  }
  void likeUnlikePost({required BuildContext context, required String customerUserId, required String postID, required String userType}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().likeUnlikePost,
        params: {
          "PostId": postID,
          "CustomerUserId": customerUserId,
          "CustomerUserType": userType,
          "ProfileUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {}
    } catch (e) {
      debugPrint('likePost=========>$e');
    }
  }

  Future<AdvertisementContent> getAdvertisementContent({required String screenName}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().getAdvertisementContent,
        params: {
          "ScreenName": screenName,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        return advertisementContentFromJson(jsonResponse.data!);
      } else {
        return AdvertisementContent();
      }
    } catch (e) {
      debugPrint('getAdvertisementContent=========>$e');
      return AdvertisementContent();
    }
  }
}

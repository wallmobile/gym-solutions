import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/my_coupons.dart';
import 'package:strong_kiddo/network/offer_manager.dart';
import 'package:strong_kiddo/utils/data_persistence.dart';

import '../../../model/dashboard/advertisement_content.dart';
import '../../../model/dashboard/new_workout/filter.dart';
import '../../../model/dashboard/assign_coupon.dart' as assign_coupon;
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/utils.dart';

class OffersViewModel with ChangeNotifier {
  ///Boleans
  bool get offersLoaded {
    return offerContent.isNotEmpty;
  }
  final searchController = TextEditingController();
  ///Lists
  List<Filter> offersFilterList = [
    Filter(name: AppString.all, value: 'all', isSelected: true),
    Filter(name: 'Essentials'),
    Filter(name: 'Fitness'),
    Filter(name: 'Food'),
    Filter(name: 'Lifestyle'),
  ];

  List<Filter> detailsPageWrap = [
    Filter(name: AppString.aboutTheOffer, value: 'about', isSelected: true),
    // Filter(name: AppString.termsAndConditions, value: 'terms'),
  ];

  var offerFilter = [
    Filter(name: "Latest offer", isSelected: true),
    Filter(name: "Popular", isSelected: false),
  ];
  List<AssignedCoupon> offerContent = [];

  ///Variables
  String selectedDetails = '';
  String customerUserId = '';
  String customerMobileNumber = '';
  String trainerId = '';
  List<AssignedCoupon> tempFitnessList = [];
  void localSearchOffer() {
    var text = searchController.text.trim().toLowerCase();
    if (tempFitnessList.isEmpty) {
      return;
    }
    try {
      offerContent.clear();
      if (text.isEmpty) {
        offerContent.addAll(tempFitnessList);
        notifyListeners();
        return;
      }
      setLoading(true);
      notifyListeners();

      Future.delayed(const Duration(milliseconds: 50), () {
        final data = tempFitnessList.where((e) => e.offerTitle.toLowerCase().contains(text) || e.offerBrandName.toLowerCase().contains(text));
        offerContent.clear();
        offerContent.addAll(data);
        if (tempFitnessList.length == 1) {}
        setLoading(false);
        notifyListeners();
      });
    } catch (e) {
      setLoading(false);
      offerContent.addAll(tempFitnessList);
      notifyListeners();
    }
  }

  ///Methods
  void onFilterSelect(Filter filter) {
    offerFilter.forEach((element) {
      if (element == filter) {
        element.isSelected = true;
      } else {
        element.isSelected = false;
      }
      notifyListeners();
    });
  }

  bool isLoading = true;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<void> initData({required String customerUserId, required String trainerId}) async {
    String? customerMobile = await retrieveStringFromSharedPreferences("CUSTOMER_MOB_NUMBER");
    this.trainerId = trainerId;
    this.customerUserId = customerUserId;
    customerMobileNumber = customerMobile ?? "";
    notifyListeners();
  }

  void refreshFilter() {
    detailsPageWrap = [
      Filter(name: AppString.aboutTheOffer, value: 'about', isSelected: true),
      // Filter(name: AppString.termsAndConditions, value: 'terms'),
    ];
    notifyListeners();
  }

  void onSelected(Filter filter, assign_coupon.AssignedCoupon content) {
    detailsPageWrap.forEach((element) {
      if (element == filter) {
        element.isSelected = true;
      } else {
        element.isSelected = false;
      }
      notifyListeners();
    });
    if (filter.value == 'about') {
      setSelectedDetails(content.offerAbout);
    }

  }

  void setSelectedDetails(String value) {
    selectedDetails = value;
    notifyListeners();
  }

  Future getOfferContent({required BuildContext context, required String callCDSApi}) async {
    try {
      setLoading(true);
      MyCoupons? jsonResponse = await OfferManager.instance.myCoupons(
        params: {
          'customer_user_id': customerMobileNumber,
        }, callCDSAPI: callCDSApi,
      );
      offerContent.clear();
      if (jsonResponse!.assignedCoupons.isNotEmpty) {
        setLoading(false);
        offerContent = jsonResponse.assignedCoupons;
        tempFitnessList = offerContent;
      } else {
        setLoading(false);
      }
      notifyListeners();
    } catch (e, s) {
      setLoading(false);
      mujjafarLog('getOfferContent=========>$e $s');
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future redeemCoupon({required String programName, required String couponCode, required String achievementName, required String planId, required String assignmentId,  required String link, required BuildContext context, required String callCDSApi, required String channelName, required String source}) async {
    try {
      var params = {
        "program_name": programName,
        "customer_user_id": customerMobileNumber,
        "coupon_code": couponCode,
        "achievement_name": achievementName,
        "plan_id": planId,
        "channel_name": channelName,
        "coupon_assignment_id": assignmentId,
      };

      Utils.copyToClipboard2(text: couponCode, context: context);
      Utils().toastMessage(message: "Coupon Code copied to the clipboard.... Please wait we are redirecting you to the partner website...", backgroundColor: AppColors.secondaryColor);
      await OfferManager.instance.redeemCoupon(params: params, callCDSAPI: callCDSApi, source: source);
      Timer(Duration(seconds: 3), () {
        Utils.launchUrlINAppBrowser(link);
      });

      notifyListeners();
    } catch (_) {}
  }

  AdvertisementContent advertisementContent = AdvertisementContent();

// Future<void> getBanners() async {
//   try {
//     advertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'ARTICALS');
//     notifyListeners();
//   } catch (_) {}
// }
}

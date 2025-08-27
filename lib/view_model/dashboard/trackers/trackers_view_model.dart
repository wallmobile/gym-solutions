import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/network/offer_manager.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

import '../../../model/api_response_model.dart';
import '../../../model/dashboard/advertisement_content.dart';
import '../../../model/dashboard/trackers/customer_weight_graph_model.dart';
import '../../../model/dashboard/trackers/customer_weight_list_model.dart';
import '../../../model/dashboard/trackers/water_intake_target_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_api_helper.dart';
import '../../../utils/utils.dart';
import '../../../view/dashboard/new_workout/widgets/date_range_calender.dart';
import '../../../view/dashboard/offers/congratulation_offer_screen.dart';
import '../home_screen_view_model.dart';

class TrackersViewModel with ChangeNotifier {
  DateTime todayDate = DateTime.now();

  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  TextEditingController waterController = TextEditingController();
  TextEditingController waterTargetController = TextEditingController();
  // TextEditingController dateController = TextEditingController();
  DateTime selectedLogWaterDate = DateTime.now();

  TextEditingController textLogStepController = TextEditingController();
  DateTime textLogStepDateController = DateTime.now();

  TextEditingController weightController = TextEditingController();

  WaterInTakeTargetModel? waterInTakeTargetModel;
  CustomerWeightGraphModel? customerWeightGraphModel;

  ///------------------------------------Ad Banners-----------------------------------------------------///

  AdvertisementContent advertisementContent = AdvertisementContent();

  Future<void> getBanners() async {
    try {
      advertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'WATER_TRACKER');
    } catch (_) {}
  }

// ========================== Water Tracker Section Start=======================================
  Future fetchWaterInTakeData(String customerUserId, BuildContext context) async {
    try {
      setLoading(true);
      /*if(customerUserId == "" || customerUserId.isEmpty || customerUserId == null) {
        debugPrint("INSIDE HELPER");
        final prefs = await SharedPreferences.getInstance();
        customerUserId = await prefs.getString("CUSTOMER_USER_ID") ?? "";
      }*/
      DateTime previousDate = DateTime(todayDate.year, todayDate.month - 1, 0);
      final todaysDate = DateFormat("yyyy-MM-dd").format(DateTime.now());
      final prevDate = DateFormat("yyyy-MM-dd").format(previousDate);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().waterCountTracker, params: {
        "CustomerUserId": customerUserId,
        "EndDate": todaysDate,
        "StartDate": prevDate,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final waterTargetModels = waterInTakeTargetModelFromJson(jsonResponse.data!);
        waterInTakeTargetModel = waterTargetModels;
        setLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", AppString.checkInternetConnection);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..!", e.toString());
      }
    }
  }

  Future logDailyWaterIntake(
      {required String customerUserId, required String challengeId, required String taskId, required String textLogWater, required String formattedDate, required BuildContext context}) async {
    debugPrint("selected date:::: $formattedDate");
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().logWaterIntake,
      params: {
        "CustomerUserId": customerUserId,
        "ConsumptionQty": textLogWater,
        "RecordDate": formattedDate,
        "ChallengeId": challengeId,
        "TaskId": taskId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      print("CDS API CALLED");
      String callCDSAPI  = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
      //final prefs = await SharedPreferences.getInstance();
      OfferManager.instance.assignCoupon(programType: 'profiling', callCDSAPI: callCDSAPI, achievementType: 'water_log', useCase: "usecase1").then(
            (value) {
          if (value !=null && value.assignedCoupons.isNotEmpty) {
            Future.delayed(Duration(milliseconds: 800), () {
              navigateToScreen(
                navigatorKey.currentContext ?? context,
                CongratulationOfferScreen(
                  assignedCoupons: value.assignedCoupons,
                  customerUserId: customerUserId,
                  trainerId: trainerId,
                  callCDSApi: callCDSAPI,
                  onCancel: () {
                    navigateToPreviousScreen(context);
                  },
                ),
              );
            });
          }
        },
      );
      if (context.mounted) fetchWaterInTakeData(customerUserId, context);
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future updateWaterIntakeAndLog({required String waterValue, required String customerUserId, required String challengeId, required String taskId, required BuildContext context}) async {
    double currentIntake = double.parse(waterInTakeTargetModel!.currentConsumption!);
    double newIntake = double.parse(waterValue);
    double updatedIntake = currentIntake + newIntake;
    waterInTakeTargetModel!.currentConsumption = updatedIntake.toString();
    var homeScreenViewModel = context.read<HomeScreenViewModel>();
    homeScreenViewModel.updateWaterConsumedToday(updatedIntake.toString());
    notifyListeners();
    logDailyWaterIntake(customerUserId: customerUserId, challengeId: challengeId, taskId: taskId, textLogWater: waterValue, formattedDate: Utils().formatDate(todayDate), context: context);
  }

  Future minusWaterIntakeAndLog({
    required String waterValue,
    required String customerUserId,
    required String challengeId,
    required String taskId,
    required BuildContext context,
  }) async {
    double newIntake = double.parse(waterValue);
    if (newIntake <= 0) {
      return;
    }
    double updatedIntake = newIntake - 0.25;
    // double updatedIntake = newIntake - 0.70;
    String updatedIntakeString = updatedIntake.toStringAsFixed(2);
    waterInTakeTargetModel!.currentConsumption = updatedIntakeString;
    var homeScreenViewModel = context.read<HomeScreenViewModel>();
    homeScreenViewModel.updateWaterConsumedToday(updatedIntakeString);
    notifyListeners();
    logDailyWaterIntake(customerUserId: customerUserId, textLogWater: "-0.25", challengeId: challengeId, taskId: taskId, formattedDate: Utils().formatDate(todayDate), context: context);
    // logDailyWaterIntake(customerUserId: customerUserId, textLogWater: "-0.70",challengeId:challengeId ,taskId: taskId, formattedDate: Utils().formatDate(todayDate), context:context);
  }

  Future passLogWaterIntake({required String customerUserId, required String challengeId, required String taskId, required BuildContext context}) async {
    if (waterController.text.isNotEmpty) {
      double currentIntake = double.parse(waterInTakeTargetModel!.currentConsumption!);
      double newIntake = double.parse(waterController.text);
      double updatedIntake = currentIntake + newIntake;
      waterInTakeTargetModel!.currentConsumption = updatedIntake.toString();
      notifyListeners();
      var homeScreenViewModel = context.read<HomeScreenViewModel>();
      homeScreenViewModel.updateWaterConsumedToday(updatedIntake.toString());
      Navigator.pop(context);
      await logDailyWaterIntake(
          customerUserId: customerUserId, textLogWater: waterController.text, challengeId: challengeId, taskId: taskId, formattedDate: Utils().formatDate(selectedLogWaterDate), context: context);
      // await logDailyWaterIntake(customerUserId:customerUserId,textLogWater: waterController.text,challengeId:challengeId,taskId:taskId,formattedDate: dateController.text,context:context);
      customerWeightGraphNew(customerUserId, context);
    } else {
      Utils().showErrorMessage(context, AppString.invalid, AppString.dailyWaterInMl);
    }
  }

  Future addWaterTarget({required String trainerId, required String customerUserId, required String waterTarget, required BuildContext context}) async {
    if (waterTarget.isNotEmpty) {
      waterInTakeTargetModel!.waterTarget = waterTarget;
      notifyListeners();
      Navigator.pop(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().setWaterTarget,
        params: {
          "CustomerUserId": customerUserId,
          "WaterTarget": waterTarget,
          "TrainerUserId": trainerId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Utils().showSuccessMessage(context, AppString.successMsg, 'Water target set successfully.');
        waterTargetController.clear();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } else {
      Utils().toastMessage(message: "Please enter water target", backgroundColor: AppColors.redColor);
    }
  }

// ========================== Water Tracker Section End =======================================

// ========================== Weight Tracker Section Start=======================================

  String customerUserId = '';
  String trainerId = '';

  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime(DateTime.now().year, DateTime.now().month - 3, DateTime.now().day);

  void initData({required String customerUserId, required String trainerId}) {
    this.customerUserId = customerUserId;
    this.trainerId = trainerId;
    DateTime currentDate = DateTime.now();
    endDate = DateTime(currentDate.year, currentDate.month - 6, currentDate.day);
  }

  CustomerWeightListModel? customerWeightListModel;

  Future customerWeightGraphNew(String customerUserId, BuildContext context) async {
    setLoading(true);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().customerWeightGraphNew,
      params: {
        "CustomerUserId": customerUserId,
        'StartDate': DateFormat("yyyy-MM-dd").format(endDate),
        "EndDate": DateFormat("yyyy-MM-dd").format(startDate),
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      final data = customerWeightListModelFromJson(jsonResponse.data!);
      customerWeightListModel = data;
      setLoading(false);
    } else {
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  void showCalender(BuildContext context) async {
    showDialog(
      context: context,
      barrierColor: AppColors.instance.shadowColor,
      builder: (context) {
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
          child: const DateRangeCalender(),
        );
      },
    ).then(
      (value) {
        if (value != null && value is Set<DateTime>) {
          endDate = value.first;
          startDate = value.last;
          customerWeightGraphNew(customerUserId, context);
          Utils().showSuccessMessage(
              navigatorKey.currentContext ?? context, AppString.successMsg, "Filter applied from ${DateFormat("dd-MM-yyyy").format(endDate)} to ${DateFormat("dd-MM-yyyy").format(startDate)}");
        }
      },
    );
  }

  Future deleteWeight({required String measurementId, required BuildContext context}) async {
    customerWeightListModel?.clientMeasurements.removeWhere((element) => element.measurementId == measurementId);
    notifyListeners();
    Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, AppString.weightDeletedMsg);
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().deleteWeight,
        params: {
          "CustomerUserId": customerUserId,
          "MeasurementId": measurementId,
          "LogType": 'weight',
          "TrainerId": "",
        },
      );
    } catch (_) {}
  }

  Future addCustomerCurrentWeight({required String customerUserId, required String trainerId, required BuildContext context}) async {
    try {
      context = navigatorKey.currentContext ?? context ;

      if(weightController.text.isEmpty){
        Utils().toastMessage(message: "Please enter weight in kg", backgroundColor: AppColors.redColor);
        return;
      }
      double weight = double.tryParse(weightController.text) ?? 0.0;
      if(weight == 0.0){
        Utils().toastMessage(message: "Please enter weight in kg", backgroundColor: AppColors.redColor);
        return;
      }
      navigateToPreviousScreen(context);
      Loader.show(context);

      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addMeasurements,
        params: {
          "CustomerUserId": customerUserId,
          "WeightKG": weightController.text,
          "RecordDate": Utils().formatDate(recordDateTime),
          "TimeStamp": DateTime.now().millisecondsSinceEpoch,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        if (recordDateTime.year == DateTime.now().year && recordDateTime.month == DateTime.now().month && recordDateTime.day == DateTime.now().day) {
          final homeScreenViewModel = context.read<HomeScreenViewModel>();
          homeScreenViewModel.updateCurrentWeightInKg(weightController.text);
        }
        weightController.clear();
        setLoading(true);
        recordDateTime = DateTime.now();
        await customerWeightGraphNew(customerUserId, context);
        String callCDSAPI  = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
        OfferManager.instance.assignCoupon(programType: 'profiling', callCDSAPI: callCDSAPI, achievementType: 'add_measurments', useCase: "usecase2").then(
          (value) {
            if (value !=null && value.assignedCoupons.isNotEmpty) {
              Future.delayed(Duration(milliseconds: 800), () {
                navigateToScreen(
                  navigatorKey.currentContext ?? context,
                  CongratulationOfferScreen(
                    assignedCoupons: value.assignedCoupons,
                    customerUserId: customerUserId,
                    trainerId: trainerId,
                    callCDSApi: callCDSAPI,
                    onCancel: () {
                      navigateToPreviousScreen(context);
                    },
                  ),
                );
              });
            }
          },
        );
        Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, AppString.weightAddedMsg);
        notifyListeners();
      } else {
        Loader.hide(context);
        if (context.mounted) Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
      }
    } on Exception catch (_) {
      Loader.hide(context);
      if (context.mounted) Utils().showErrorMessage(context, "Oops!..Error", AppString.somethingWentWrong);
    }
  }

  DateTime recordDateTime = DateTime.now();

  void dateSelection(BuildContext context) {
    FocusScope.of(context).unfocus();
    Future.delayed(Duration(milliseconds: 100), () async {
      recordDateTime = await showDatePicker(context: context, firstDate: DateTime(DateTime.now().year - 2, DateTime.now().month, DateTime.now().day), lastDate: DateTime.now()) ?? DateTime.now();
      notifyListeners();
    });
  }

// ========================== Weight Tracker Section End=======================================
}

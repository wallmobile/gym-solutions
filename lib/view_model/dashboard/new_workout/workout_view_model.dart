import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/dashboard/advertisement_content.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/checkout.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/checkout_details.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/customer_tracker_data.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/filter.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/new_workout_plan.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/previous_exercise_details.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/set_goal_data.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/trainer_workout_plan.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/volume_graph_analysis.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/workout_analysis.dart';
import 'package:strong_kiddo/network/offer_manager.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_report_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/select_activity_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/add_weight_bottom_sheet.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/body_part_filter.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/date_range_calender.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/filter_bottom_sheet.dart';
import 'package:strong_kiddo/view/widgets/month_year_calender.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:universal_html/html.dart' as html;

import '../../../model/api_response_model.dart';
import '../../../model/dashboard/assign_coupon.dart' as assign_coupon;
import '../../../model/dashboard/new_workout/body_part_sessions_log.dart';
import '../../../model/dashboard/new_workout/body_parts_details.dart';
import '../../../model/dashboard/new_workout/category.dart' as c;
import '../../../model/dashboard/new_workout/customer_workout_exercise.dart';
import '../../../model/dashboard/new_workout/exercise_analysis.dart';
import '../../../model/dashboard/my_coupons.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_api_helper.dart';
import '../../../utils/data_persistence.dart';
import '../../../utils/utils.dart';
import '../../../view/dashboard/new_workout/activity_details_screen.dart';
import '../../../view/dashboard/new_workout/select_excercise_screen.dart';
import '../../../view/dashboard/new_workout/widgets/body_part_log_bottomsheet.dart';
import '../../../view/dashboard/new_workout/widgets/category_filter_pop.dart';
import '../../../view/dashboard/new_workout/widgets/days_selection_bottomsheet.dart';
import '../../../view/dashboard/new_workout/widgets/shadow_container.dart';
import '../../../view/dashboard/new_workout/widgets/start_workout_popup.dart';
import '../../../view/dashboard/new_workout/widgets/workout_intensity_pop_up.dart';
import '../../../view/dashboard/offers/congratulation_offer_screen.dart';
import '../home_screen_view_model.dart';

class WorkoutTrackerViewModel with ChangeNotifier {
  DateTime dateTime = DateTime.now();

  ///Booleans
  bool isLoading = true;
  // bool  isFirstCheckout = false;
  bool isExerciseLoading = true;
  bool isDetailsLoading = true;
  bool isSetLoading = true;
  bool setGoalLoading = true;
  bool loadingMore = true;

  setLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  setLoadingMore(bool loading) {
    loadingMore = loading;
    notifyListeners();
  }

  goalLoading(bool loading) {
    setGoalLoading = loading;
    notifyListeners();
  }

  // setFirstCheckout(bool loading) {
  //   isFirstCheckout = loading;
  //   saveBoolToSharedPreferences('FIRST_CHECKOUT', isFirstCheckout);
  //   notifyListeners();
  // }

  // getFirstCheckout() async {
  //   isFirstCheckout = await retrieveBoolFromSharedPreferences('FIRST_CHECKOUT',defaultValue: false) ?? false;
  //   print('isFirstCheckout=====>$isFirstCheckout');
  //   notifyListeners();
  // }

  setExerciseLoading(bool loading) {
    isExerciseLoading = loading;
    notifyListeners();
  }

  setSetLoading(bool loading) {
    isSetLoading = loading;
    notifyListeners();
  }

  setDetailsLoading(bool loading) {
    isDetailsLoading = loading;
    notifyListeners();
  }

  ///Variables
  String customerUserId = '';
  String trainerId = '';
  String trainerUserId = '';
  String checkinID = '';
  NewWorkoutPlan? newWorkoutPlan;
  // List<DietPlanScreenActionModel> actionList = [];
  CustomerWorkoutDatum? selectedCustomerWorkout;
  CustomerWorkoutExerciseData? customerWorkoutExerciseData;
  CustomerWorkoutExercise? customerWorkoutExercise;
  ExerciseDetails? exerciseDetails;
  ExerciseDetails? singleExerciseDetails;
  List<Filter> filters = [];
  PreviousExerciseDetails? previousExerciseDetails;
  Timer? timer;
  DateTime startDateTime = DateTime.now();
  DateTime trackerSelectedDate = DateTime.now();
  String checkoutTime = '';
  String intensity = '';
  String isCheckedIn = '';
  String checkedInFromInside = '';
  CheckoutDetails? checkoutDetails;
  TrainerWorkoutPlanData? trainerWorkoutPlanData;
  List<TrainerWorkoutPlan> tempTrainerWorkoutPlans = [];
  TextEditingController planSearchController = TextEditingController();
  String customerGender = 'male';
  String customerWeightKg = '';
  double totalCalories = 0.0;
  int validDate = 0;
  CustomerTrackerData? customerTrackerData;
  SetGoalData? setGoalData;

  ///Boleans
  bool isStartCheckoutClick = false;
  setIsStartCheckoutClick(bool loading) {
    isStartCheckoutClick = loading;
    notifyListeners();
  }

  bool startWorkoutLoading = false;

  setStartWorkoutLoading(bool value) {
    startWorkoutLoading = value;
    notifyListeners();
  }

  ///Functions Calls

  void initData({required BuildContext context}) async {
    try {
      final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
      final weight = homeScreenViewModel.homeScreenModel?.user.customerWeightKg;
      checkinID = homeScreenViewModel.homeScreenModel?.checkedInId ?? "";
      isCheckedIn = homeScreenViewModel.homeScreenModel?.isCheckedIn ?? "";
      final checkinTime = homeScreenViewModel.homeScreenModel?.checkinTime ?? "";
      checkedInFromInside = homeScreenViewModel.homeScreenModel?.checkedInFromInside ?? "";
      if (homeScreenViewModel.homeScreenModel != null && homeScreenViewModel.homeScreenModel!.checkinTime.isNotEmpty) {
        try {
          startDateTime = DateTime.parse(homeScreenViewModel.homeScreenModel?.checkinTime ?? "");
        } catch (e) {
          startDateTime = DateTime.now();
        }
      }

      mujjafarLog("checkinID ========> $checkinID");
      mujjafarLog("checkedInTime ========> ${homeScreenViewModel.homeScreenModel?.checkinTime}");
      mujjafarLog("startDateTime ========> ${startDateTime.day}, ${startDateTime.hour}, ${startDateTime.minute},${startDateTime.second},");
      mujjafarLog("isCheckedIn ========> $isCheckedIn");
      mujjafarLog("checkedInFromInside ========> $checkedInFromInside");

      if (checkinID.isNotEmpty && isCheckedIn == '1') {
        setStartWorkoutLoading(true);
        startWorkoutTimer(checkedInId: checkinID, checkinTime: checkinTime);
      }
      if (weight != null) {
        customerWeightKg = weight.split(' ').first;
      }

      customerGender = await retrieveStringFromSharedPreferences("CUSTOMER_GENDER") ?? "male";
      if (customerGender.isEmpty) {
        customerGender = 'male';
      }
      customerGender.toLowerCase();
      mujjafarLog("customerGender ========> $customerGender");
      mujjafarLog("customerWeightKg ========> $customerWeightKg");
    } catch (_) {
      customerGender = 'male';
      customerWeightKg = '';
    }
  }

  Future onSelectionOfDay({required CustomerWorkoutDatum customerWorkout, required BuildContext context}) async {
    setExerciseLoading(true);
    clearFilter();
    newWorkoutPlan!.customerWorkoutData.forEach(
      (element) {
        if (element == customerWorkout) {
          element.isSelected = true;
        } else {
          element.isSelected = false;
        }
      },
    );
    selectedCustomerWorkout = customerWorkout;
    fetchCustomerWorkoutExercise(context: context);
  }

  void selectFilter(Filter s) {
    filters.forEach(
      (e) {
        if (e == s) {
          e.isSelected = !e.isSelected;
        }
      },
    );
    notifyListeners();
  }

  void applyWorkoutFilter(context) {
    Navigator.pop(context);
    fetchCustomerWorkoutExercise(context: context);
    // final filter = filters.where((element) => element.isSelected).map((element) => element.name.toString()).join(',');
    // if (filter.isNotEmpty) {
    // }
  }

  void applyExerciseFilter(context) {
    Navigator.pop(context);
    fetchExerciseApi(context: context);
  }

  void clearFilter() {
    filters.forEach(
      (element) {
        element.isSelected = false;
      },
    );
    notifyListeners();
  }

  void loadFilters(CustomerWorkoutExerciseData data) {
    filters.clear();
    data.filters.split(',').forEach((e) {
      filters.add(Filter(name: e, isSelected: false));
    });
    filters.forEach(
      (element) {
        if (data.appliedFilters.contains(element.name)) {
          element.isSelected = true;
        }
      },
    );
    notifyListeners();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  void cancelTimer() {
    timer?.cancel();
    checkoutTime = '';
    notifyListeners();
  }

  void startWorkoutTimer({String checkinTime = '', required String checkedInId}) {
    cancelTimer();
    notifyListeners();
    if (checkedInId.isEmpty && checkinID.isEmpty || isCheckedIn == "0") {
      setStartWorkoutLoading(false);
      return;
    }
    try {
      timer?.cancel();
      // startDateTime = DateTime.now();
      checkoutTime = '';
      checkinID = checkedInId;
      if (checkinTime.isNotEmpty) startDateTime = DateTime.parse(checkinTime);
      timer = Timer.periodic(const Duration(seconds: 1), (_) {
        final diff = DateTime.now().difference(startDateTime);
        checkoutTime = _formatDuration(diff);
        setStartWorkoutLoading(false);
        notifyListeners();
      });
      notifyListeners();
    } catch (e) {
      startDateTime = DateTime.now();
      mujjafarLog("startWorkoutTimer ===>$e");
    }
  }

  void selectPlan({required BuildContext context, required String workoutPlanId, required String maxDays}) async {
    await showModalBottomSheet(
      context: context,
      barrierColor: AppColors.instance.shadowColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
      builder: (context) => DaysSelectionBottomSheet(
        maxDays: int.parse(maxDays),
      ),
      isScrollControlled: true,
      enableDrag: true,
    ).then(
      (value) {
        if (value != null && value.toString().isNotEmpty) {
          Loader.show(context);
          assignWorkoutPlan(context: navigatorKey.currentContext ?? context, workoutDays: value, workoutPlanId: workoutPlanId);
        }
      },
    );
  }

  void localSearchPlans() {
    var text = planSearchController.text.trim().toLowerCase();
    if (trainerWorkoutPlanData == null) {
      return;
    }
    try {
      trainerWorkoutPlanData!.trainerWorkoutPlans.clear();
      if (text.isEmpty) {
        trainerWorkoutPlanData!.trainerWorkoutPlans.addAll(tempTrainerWorkoutPlans);
        notifyListeners();
        return;
      }
      setLoading(true);
      Future.delayed(
        const Duration(milliseconds: 50),
        () {
          final data = tempTrainerWorkoutPlans.where((element) => element.workoutPlanName.toLowerCase().contains(text));
          trainerWorkoutPlanData!.trainerWorkoutPlans.clear();
          trainerWorkoutPlanData!.trainerWorkoutPlans.addAll(data);
          setLoading(false);
          notifyListeners();
        },
      );
    } catch (e) {
      mujjafarLog('localSearchPlans===> $e');
      setLoading(false);
      notifyListeners();
      trainerWorkoutPlanData!.trainerWorkoutPlans.addAll(tempTrainerWorkoutPlans);
    }
  }

  void addMoreSet({required CustomerWorkoutExercise customerWorkoutExercise}) {
    if (previousExerciseDetails == null) return;
    previousExerciseDetails?.currentRecordLogs.add(WorkoutSet(
      timeUnit: previousExerciseDetails!.timeUnits.first.unitName,
      pace: previousExerciseDetails!.distanceUnits.first.unitName,
      time: '',
      secondayTime: "",
      sets: '',
      calories: "",
      recordId: "",
      secondaryDistance: "",
      caloriesUnits: previousExerciseDetails!.caloriesUnits.first.unitName,
      reps: '',
      secondaryDistanceUnits: "",
      exerciseName: previousExerciseDetails!.exerciseDetails.exerciseName,
      poundage: '',
      distanceUnits: previousExerciseDetails!.distanceUnits.first.unitName,
      secondayTimeUnits: "",
      recordDate: DateTime.now().toIso8601String(),
      speedValue: "",
      setType: customerWorkoutExercise.setType,
      poundageUnit: previousExerciseDetails!.poundageUnits.first.unitName,
      distance: '',
      customerWorkoutSetId: customerWorkoutExercise.customerWorkoutSetId,
      isValid: false,
      isAdded: true,
    ));
    notifyListeners();
  }

  void startAndCheckout({required BuildContext context, required WorkoutSet model, required CustomerWorkoutExercise customerWorkoutExercise}) async {
    if (!previousExerciseDetails!.currentRecordLogs.any((element) => element.isSelected == true) && checkinID.isEmpty || isCheckedIn == "0") {
      if (isStartCheckoutClick) return;
      setIsStartCheckoutClick(true);
      FocusManager.instance.primaryFocus?.unfocus();
      showStartWorkoutPopup(
        context: context,
        onConfirm: () async {
          model.isSelected = !model.isSelected;
          notifyListeners();
          Navigator.pop(context);
          if (model.isAdded) {
            noOfSetsForAddedSet(customerWorkoutExercise, true);
          }
          await startWorkout(context: context);
          // setFirstCheckout(true);
          setIsStartCheckoutClick(false);
          saveExerciseToRecently(customerWorkoutExercise);
          await logBodyPart(context: context, bodyPartId: customerWorkoutExercise.customerWorkoutExerciseBodyPartId);
          await recordeExercise(context: context, workoutSet: model, customerWorkoutExercise: customerWorkoutExercise);
        },
        onCancel: () {
          Navigator.pop(context);
          setIsStartCheckoutClick(false);
        },
      );
    } else {
      model.isSelected = !model.isSelected;
      if (model.isAdded) {
        noOfSetsForAddedSet(customerWorkoutExercise, true);
      }
      notifyListeners();
      saveExerciseToRecently(customerWorkoutExercise);
      await recordeExercise(context: context, workoutSet: model, customerWorkoutExercise: customerWorkoutExercise);
    }
    setIsStartCheckoutClick(false);
  }

  void noOfSetsForAddedSet(CustomerWorkoutExercise customerWorkoutExercise, bool isAdd) {
    if (customerWorkoutExerciseData == null) return;
    customerWorkoutExerciseData!.customerWorkoutExercise.forEach(
      (element) {
        if (element.customerWorkoutExerciseId == customerWorkoutExercise.customerWorkoutExerciseId) {
          if (isAdd) {
            int no = int.tryParse(element.noOfSets) ?? 0;
            no++;
            element.noOfSets = no.toString();
          } else {
            int no = int.tryParse(element.noOfSets) ?? 0;
            no--;
            element.noOfSets = no.toString();
          }
          notifyListeners();
        }
      },
    );
  }

  String calculateCalories() {
    try {
      final activity = Activity(
        activityId: '5',
        activityName: "Weight Training",
        displayName: AppString.weightTraining,
        imagePath: '',
        metaValues: [4.0, 5.25, 7.0],
        repsController: TextEditingController(),
        hrsController: TextEditingController(),
        weightController: TextEditingController(),
        calorieController: TextEditingController(),
        minController: TextEditingController(),
      );

      final weight = double.tryParse(customerWeightKg) ?? 1.0;
      final hrs = double.tryParse(checkoutTime.split(':').first) ?? 1.0;
      final mins = double.tryParse(checkoutTime.split(':')[1]) ?? 1.0;
      final totalTime = hrs + mins / 60;
      totalCalories = weight * totalTime * getMetValue(activity, intensity);
      totalCalories = weight * totalTime * getMetValue(activity, intensity);
      return totalCalories.toStringAsFixed(2);
    } catch (e) {
      return '';
    }
  }

  ///API Calls

  Future fetchCustomerWorkoutDays({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().fetchCustomerWorkoutDays, params: {
        "CustomerUserId": customerUserId,
        "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        "LogDate": Utils().getDate(dateTime: dateTime),
      });

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final workoutModels = newWorkoutPlanFromJson(jsonResponse.data!);
        newWorkoutPlan = workoutModels;
        newWorkoutPlan?.customerWorkoutData.first.isSelected = true;
        selectedCustomerWorkout = newWorkoutPlan?.customerWorkoutData.first;
        notifyListeners();
        setLoading(false);
      } else {
        setLoading(false);
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  ///------------------------------------Ad Banners-----------------------------------------------------///

  AdvertisementContent advertisementContent = AdvertisementContent();
  AdvertisementContent checkoutAdvertisementContent = AdvertisementContent();
  List<AssignedCoupon> offerContent = [];

  Future<void> getBanners() async {
    try {
      advertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'WORKOUT_TRACKER');
    } catch (_) {}
  }

  Future<void> getCheckoutBanners() async {
    try {
      return;
      checkoutAdvertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'WORKOUT_CHECKOUT');
    } catch (_) {}
  }

  Future<void> getOfferContent({required String callCDSAPI}) async {
    try {
      assign_coupon.AssignCoupon? assignCoupon = await OfferManager.instance.assignCoupon(programType: "profiling", callCDSAPI: callCDSAPI, achievementType: "workout_track", useCase: "usecase1");
      // MANISH COMMENTEED
      //offerContent = assignCoupon!.assignedCoupons;
    } catch (_) {}
  }

  ///------------------------------------Workout Tracker -----------------------------------------------------///

  Future customerWorkoutTrackerScreen({required BuildContext context, required DateTime date}) async {
    try {
      final recordDate = DateFormat("yyyy-MM-dd").format(date);
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerWorkoutTrackerScreen,
        params: {
          "CustomerUserId": customerUserId,
          "TrainerId": trainerId,
          "RecordDate": recordDate,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
          "LogDate": Utils().getDate(dateTime: dateTime),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        customerTrackerData = customerTrackerDataFromJson(jsonResponse.data!);
        var homeScreenViewModel = context.read<HomeScreenViewModel>();
        trainerUserId = customerTrackerData?.trainerUserId ?? '';
        homeScreenViewModel.updateTotalBurnCalInCal(customerTrackerData!.caloriesBurned.replaceAll(",", ""));
        setLoading(false);
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future fetchCustomerWorkoutExercise({required BuildContext context}) async {
    try {
      setExerciseLoading(true);
      if (selectedCustomerWorkout == null) return;
      final appliedFilter = filters.where((element) => element.isSelected).map((element) => element.name.toString()).join(',');
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().fetchCustomerWorkoutExercise, params: {
        "CustomerUserId": customerUserId,
        "CustomerWorkoutDay": selectedCustomerWorkout?.dayOfWeekValue ?? '',
        "Filters": appliedFilter,
        "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        "LogDate": Utils().getDate(dateTime: dateTime),
      });

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = customerWorkoutExerciseDataFromJson(jsonResponse.data!);
        customerWorkoutExerciseData = data;
        checkinID = data.checkedInId;
        loadFilters(data);

        ///-------> Load Filters <----------------///
        startWorkoutTimer(checkedInId: data.checkedInId, checkinTime: data.checkinTime);

        ///-------> Start Timer <----------------///
        setExerciseLoading(false);
        notifyListeners();
      } else {
        setExerciseLoading(false);
        clearFilter();
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setExerciseLoading(false);
      clearFilter();
      customerWorkoutExerciseData?.customerWorkoutExercise.clear();
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future fetchPreviousRecordExercise({
    required BuildContext context,
    required String customerWorkoutExerciseId,
    required String customerWorkoutId,
  }) async {
    try {
      setSetLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().previousRecordExercise, params: {
        "CustomerUserId": customerUserId,
        "CheckInId": isCheckedIn == "1" ? checkinID : "",
        "CustomerWorkoutId": customerWorkoutId,
        "ExerciseId": customerWorkoutExerciseId,
        "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        "LogDate": Utils().getDate(dateTime: dateTime),
      });

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = previousExerciseDetailsFromJson(jsonResponse.data!);
        previousExerciseDetails = data;
        if (previousExerciseDetails!.currentRecordLogs.isNotEmpty) {
          previousExerciseDetails!.currentRecordLogs.forEach(
            (element) {
              if (element.recordId.isNotEmpty) {
                element.isSelected = true;
              }
            },
          );
        }

        exerciseDetails = data.exerciseDetails;
        notifyListeners();
        setSetLoading(false);
      } else {
        setSetLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setSetLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future fetchSingleWorkout({required BuildContext context}) async {
    try {
      setSetLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().singleWorkout, params: {
        "CustomerWorkoutExerciseId": exerciseDetails?.customerWorkoutExerciseId ?? '',
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null && jsonResponse.data!.isNotEmpty) {
        singleExerciseDetails = exerciseDetailsFromJson(jsonResponse.data!);
        setSetLoading(false);
      } else {
        setSetLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setSetLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future recordeExercise({required BuildContext context, required WorkoutSet workoutSet, required CustomerWorkoutExercise customerWorkoutExercise}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().recordExercise, params: {
        "CustomerUserId": customerUserId,
        "ExerciseId": customerWorkoutExercise.customerWorkoutExerciseId,
        "RecordId": workoutSet.recordId,
        "Reps": workoutSet.reps,
        "Poundage": workoutSet.poundage,
        "Time": workoutSet.time,
        "CheckinId": checkinID,
        "RecordDate": DateFormat('dd/MM/yyyy').format(DateTime.now()),
        "PoundageUnit": workoutSet.poundageUnit,
        "TimeUnit": workoutSet.timeUnit,
        "Distance": workoutSet.distance,
        "Calories": workoutSet.calories,
        "DistanceUnits": workoutSet.distanceUnits,
        "CaloriesUnits": workoutSet.caloriesUnits,
        "CustomerWorkoutSetId": workoutSet.customerWorkoutSetId,
        "ExerciseName": customerWorkoutExercise.customerWorkoutExercise,
        "SecondaryDistance": workoutSet.secondaryDistance,
        "SecondaryDistanceUnits": workoutSet.secondaryDistanceUnits,
        "SecondayTime": workoutSet.secondayTime,
        "SecondayTimeUnits": workoutSet.secondayTimeUnits,
        "SpeedValue": workoutSet.speedValue,
        "Pace": workoutSet.pace,
        "SetType": workoutSet.setType,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null && jsonResponse.data!.isNotEmpty) {
        checkedInFromInside = "1";
        final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
        homeScreenViewModel.homeScreenModel?.checkedInFromInside = "1";

      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future recordeExerciseDelete({required BuildContext context, required String recordId}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().recordExercise, params: {
        "CustomerUserId": customerUserId,
        "RecordId": recordId,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null && jsonResponse.data!.isNotEmpty) {
        // if(isFirstCheckout){
        //   cancelTimer();
        //   checkinID = '';
        //   Navigator.pop(context);
        //   Future.delayed(const Duration(milliseconds: 100),() {
        //     checkOut(context: context);
        //   },);
        //   setFirstCheckout(false);
        //   previousExerciseDetails!.currentRecordLogs.forEach((element) => element.isSelected = false);
        //   notifyListeners();
        // }
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future startWorkout({required BuildContext context}) async {
    try {
      setStartWorkoutLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().scanQrCode,
        params: {
          "CustomerUserId": customerUserId,
          "AutoCheckIn": "1",
          "LogDate": Utils().getDate(dateTime: dateTime),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = checkoutFromJson(jsonResponse.data!);
        checkinID = '';
        checkinID = data.checkedInId;
        isCheckedIn = '1';
        startDateTime = DateTime.now();
        final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
        homeScreenViewModel.homeScreenModel?.isCheckedIn = '1';
        homeScreenViewModel.homeScreenModel?.checkedInId = checkinID;
        homeScreenViewModel.homeScreenModel?.checkinTime = startDateTime.toIso8601String();
        startWorkoutTimer(checkedInId: data.checkedInId, checkinTime: data.checkinTime);
        setStartWorkoutLoading(false);
        notifyListeners();
      } else {
        setStartWorkoutLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setStartWorkoutLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future logBodyPart({required BuildContext context, required String bodyPartId}) async {
    if (bodyPartId.isEmpty) {
      return;
    }
    try {
      setStartWorkoutLoading(true);
      await NetworkManager.makeAPICall(path: ApiConstants().logBodyPart, params: {
        "CustomerUserId": customerUserId,
        "CheckedInId": checkinID,
        "BodyPartId": bodyPartId,
      });
    } catch (_) {}
  }

  void updateWeight() async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().addMeasurements,
        params: {
          "CustomerUserId": customerUserId,
          "WeightKG": customerWeightKg,
          "RecordDate": Utils().formatDate(DateTime.now()),
          "TimeStamp": DateTime.now().millisecondsSinceEpoch,
        },
      );
    } catch (_) {}
  }

  void checkoutWithOutside({required BuildContext context}) {
    if (checkedInFromInside == "1") {
      checkOut(context: context);
    } else {
      showBodyPartBottomSheet(context: context,bodyPart: '');
    }
  }

  Future checkOut({required BuildContext context}) async {
    if (customerWeightKg.isEmpty) {
      showModalBottomSheet(
        context: context,
        barrierColor: AppColors.instance.shadowColor,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
        isScrollControlled: true,
        isDismissible: false,
        enableDrag: true,
        builder: (context) => const AddWeightBottomSheet(),
      ).then(
        (value) {
          if (value != null && value.toString().isNotEmpty) {
            customerWeightKg = value.toString();
            final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
            homeScreenViewModel.homeScreenModel?.user.customerWeightKg = value.toString();
            updateWeight();
            notifyListeners();
            showDialog(
                context: context,
                barrierColor: AppColors.instance.shadowColor,
                builder: (context) {
                  return const WorkoutIntensityPop();
                }).then(
              (value) {
                if (value == null || value.toString().isEmpty) {
                  return;
                }
                intensity = value.toString().split(' ').first;
                notifyListeners();
                checkoutApi(context: context);
              },
            );
          }
        },
      );
    } else {
      showDialog(
          context: context,
          barrierColor: AppColors.instance.shadowColor,
          builder: (context) {
            return const WorkoutIntensityPop();
          }).then(
        (value) {
          if (value == null || value.toString().isEmpty) {
            return;
          }
          intensity = value.toString().split(' ').first;
          checkoutApi(context: context);
        },
      );
    }
  }

  void resetTimer(BuildContext context) {
    timer?.cancel();
    checkoutTime = '';
    isCheckedIn = '0';
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    homeScreenViewModel.homeScreenModel?.isCheckedIn = '0';
  }

  Future checkoutApi({required BuildContext context}) async {
    try {
      Loader.show(navigatorKey.currentContext);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().checkOut,
        params: {
          "CustomerUserId": customerUserId,
          "CampaignId": "",
          'CaloriesBurned': calculateCalories(),
          "ActivityId": '5',
          "ActivityName": "Weight Training",
          "Intensity": intensity,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
          "ChallengeId": "",
          "TaskId": "",
          "LogDate": Utils().getDate(dateTime: dateTime),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(navigatorKey.currentContext);
        resetTimer(navigatorKey.currentContext ?? context);
        final data = jsonResponse.data!;
        Map json = jsonDecode(data);
        checkinID = json['CheckedInId'];

        ///From Outside Check in log body part
        if (checkedInFromInside == "0") {
          logBodyPart(context: context, bodyPartId: selectedBodyPartIds);
        }
        String callCDSAPI = '';
        if (json.containsKey('CallCDSAPI')) {
          callCDSAPI = json['CallCDSAPI'];
        }
        getOfferContent(callCDSAPI: callCDSAPI);
        navigateToScreen(navigatorKey.currentContext ?? context, const MyReportScreen());
        customerSetGoalRecord(context: context);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      Loader.hide(navigatorKey.currentContext);
      notifyListeners();
    } catch (e) {
      mujjafarLog('checkoutApi====>$e');
      Loader.hide(navigatorKey.currentContext);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  void markCheckout(context) {
    try {
      final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
      homeScreenViewModel.homeScreenModel?.checkedInId = "";
      homeScreenViewModel.homeScreenModel?.isCheckedIn = "0";
      checkinID = '';
      startWorkoutLoading = false;
      isCheckedIn = '0';
    } catch (_) {}
  }

  Future checkOutDetails({required BuildContext context}) async {
    try {
      setDetailsLoading(true);
      notifyListeners();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().checkOutDetails, params: {
        "CustomerUserId": customerUserId,
        "CampaignId": "",
        "CheckedInId": checkinID,
        "PerformanceFlow": "0",
        "ShowNotification": "0",
        "LogDate": Utils().getDate(dateTime: dateTime),
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        checkoutDetails = checkoutDetailsFromJson(jsonResponse.data!);
        checkinID = '';
        markCheckout(context);
        String callCDSAPI  = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
        OfferManager.instance.assignCoupon(programType: 'profiling', callCDSAPI: callCDSAPI, achievementType: 'workout_track', useCase: "usecase1").then(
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
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      setDetailsLoading(false);
      notifyListeners();
    } catch (e) {
      setDetailsLoading(false);
      notifyListeners();
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future fetchTrainerWorkoutPlan({required BuildContext context}) async {
    try {
      planSearchController.clear();
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().trainerWorkoutPlans,
        params: {
          "CustomerUserId": customerUserId,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        trainerWorkoutPlanData = trainerWorkoutPlanDataFromJson(jsonResponse.data!);
        if (trainerWorkoutPlanData != null) {
          tempTrainerWorkoutPlans.addAll(trainerWorkoutPlanData!.trainerWorkoutPlans);
          notifyListeners();
        }
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future assignWorkoutPlan({required BuildContext context, required String workoutPlanId, required String workoutDays}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().assignWorkoutPlans,
        params: {
          "CustomerUserId": customerUserId,
          "WorkoutPlanId": workoutPlanId,
          "WorkoutDays": workoutDays,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        Navigator.pop(context);
        Navigator.pop(context);
        if (context.mounted) Utils().showSuccessMessage(context, "Success", "Your workout plan is assigned to you successfully!");
      } else {
        Loader.hide(context);
        Navigator.pop(context);
        Navigator.pop(context);
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      Loader.hide(context);
      Navigator.pop(context);
      Navigator.pop(context);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future customerSetGoalRecord({required BuildContext context}) async {
    try {
      goalLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerSetGoalRecord,
        params: {
          "CustomerUserId": customerUserId,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        setGoalData = SetGoalData.fromJson(response["SetGoalData"]);
        goalLoading(false);
      } else {
        goalLoading(false);
        // if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      mujjafarLog('customerSetGoalRecord===>$e');
      goalLoading(false);
      notifyListeners();
      // if (e is IOException) {
      //   if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      // } else {
      //   if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      // }
    }
  }

  /// <------------------------------Exercise Library---------------------------------------->

  ///Booleans
  bool isFront = true;
  int tabIndex = 0;

  setIsFrontBackToggle(int i) {
    if (tabIndex != i) {
      isFront = !isFront;
    }
    tabIndex = i;
    notifyListeners();
  }

  ///Variables
  var frontBodyPart = <BodyPart>[];
  var selectedFrontBodyPart = <BodyPart>[];
  var backBodyPart = <BodyPart>[];
  var selectedBackBodyPart = <BodyPart>[];
  var allBodyPart = <BodyPart>[];
  List<CustomerWorkoutExercise> favourites = [];
  String myExercise = '';
  String isTrainerExercise = '';
  String favoriteExercise = '';
  List<CustomerWorkoutExercise> tempExerciseList = [];
  String selectedIds = '';

  ExerciseData? exerciseData;
  List<CustomerWorkoutExercise> exercisesList = [];

  List<Filter> selectExerciseFilters = [
    Filter(name: AppString.bodyPart, value: 'bodyPart', isSelected: true, isSpecial: true),
    Filter(name: AppString.exerciseType, value: 'exerciseType', isSelected: false, isSpecial: true),
    Filter(name: AppString.favourites, value: "favourites", isSelected: false),
    Filter(name: AppString.recentlyTracked, value: 'recentlyTracked', isSelected: false),
    Filter(name: AppString.allDataBase, value: 'allDataBase', isSelected: true, isSpecial: true),
  ];

  var allDataBaseList = [
    Filter(name: AppString.all, value: 'all', isSelected: true),
    Filter(name: AppString.myExercise, value: 'myExercise', isSelected: false),
    Filter(name: AppString.trainersExercise, value: 'trainersExercise', isSelected: false),
  ];

  ///Function Calls

  void loadExerciseFilters(data) {
    filters.clear();
    data.filters.split(',').forEach((e) {
      filters.add(Filter(name: e, isSelected: false));
    });
    filters.forEach(
      (element) {
        if (data.appliedFilters.contains(element.name)) {
          element.isSelected = true;
        }
      },
    );
    notifyListeners();
  }

  void selectBodyPartFilter(BodyPart model) {
    if (frontBodyPart.contains(model)) {
      selectedFrontBodyPart.clear();
      selectedFrontBodyPart.addAll(frontBodyPart.where((element) => element.isSelected));
    }
    if (backBodyPart.contains(model)) {
      selectedBackBodyPart.clear();
      selectedBackBodyPart.addAll(backBodyPart.where((element) => element.isSelected));
    }
    final combinedBodyParts = [...selectedFrontBodyPart, ...selectedBackBodyPart];

    final selectedIdsList = combinedBodyParts.where((element) => element.isSelected).map((e) => e.bodyPartId.toString()).toList();
    selectedIds = selectedIdsList.join(',');
    for (var bodyPart in allBodyPart) {
      if (selectedIdsList.contains(bodyPart.bodyPartId)) {
        bodyPart.isSelected = true;
        notifyListeners();
      }
    }
    notifyListeners();
  }

  void resetBodyPartFilter() {
    allBodyPart.forEach((element) {
      element.isSelected = false;
    });
    notifyListeners();
  }

  void resetCategoryFilter() {
    filters.forEach((element) {
      element.isSelected = false;
    });
    notifyListeners();
  }

  void navigateToSelectExercise({required BuildContext context}) {
    if (selectedFrontBodyPart.isNotEmpty || selectedBackBodyPart.isNotEmpty) {
      final combinedBodyParts = [...selectedFrontBodyPart, ...selectedBackBodyPart];
      applyFilter('all');
      final selectedIdsList = combinedBodyParts.where((element) => element.isSelected).map((e) => e.bodyPartId.toString()).toList();
      final titleList = combinedBodyParts.where((element) => element.isSelected).map((e) => e.displayLocaleName.toString()).toList();
      selectedIds = selectedIdsList.join(',');
      final title = titleList.join(',');
      searchController.clear();
      filters.clear();
      exerciseData?.appliedFilters = '';
      notifyListeners();
      navigateToScreen(context, SelectExerciseScreen(title: title));
    } else {
      Utils().showErrorMessage(context, 'Warning', "Please select body parts for workout", color: Colors.amber);
    }
  }

  TextEditingController searchController = TextEditingController();

  void searchExercise(BuildContext context) {
    try {
      pageNo = 1;
      setExerciseLoading(true);
      exerciseData = null;
      exercisesList.clear();
      notifyListeners();
      Future.delayed(const Duration(milliseconds: 1500), () {
        fetchExerciseApi(context: context, isClear: true);
        notifyListeners();
      });
    } catch (e) {
      setExerciseLoading(false);
      notifyListeners();
    }
  }

  void cancelExercise(BuildContext context) async {
    if (searchController.text.isEmpty) return;
    pageNo = 1;
    searchController.clear();
    exercisesList.clear();
    exerciseData = null;
    notifyListeners();
    setExerciseLoading(true);
    notifyListeners();
    await fetchExerciseApi(context: context, isClear: true);
  }

  void markRecentFavorites(CustomerWorkoutExercise model) async {
    var recent = await getRecentWorkoutExercises();
    recent.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);
    saveExerciseToRecently(model);
    notifyListeners();
  }

  void removeFavorites(context, CustomerWorkoutExercise model) async {
    removeItemFavoriteExercise(context: context, customerWorkoutExerciseId: model.customerWorkoutExerciseId);
    selectExerciseFilters.forEach((element) {
      if (element.value == 'favourites' && element.isSelected) {
        exercisesList.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);
        notifyListeners();
      }
    });
    exercisesList.forEach((element) {
      if (element.customerWorkoutExerciseId == model.customerWorkoutExerciseId) {
        element.isFavorite = false;
      }
      notifyListeners();
    });
    notifyListeners();
    markRecentFavorites(model);
  }

  void deleteMyCustomExercise(context, CustomerWorkoutExercise model) async {
    deleteMyCustomExerciseApi(context: context, exerciseId: model.customerWorkoutExerciseId);

    var recent = await getRecentWorkoutExercises();
    recent.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);
    String data = jsonEncode(recent.map((e) => e.toJson()).toList());
    saveStringToSharedPreferences('customerWorkoutExercises', data);

    exerciseData?.customerWorkoutData.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);
    exercisesList.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);
    tempExerciseList.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);
    favourites.removeWhere((element) => element.customerWorkoutExerciseId == model.customerWorkoutExerciseId);

    Utils().showSuccessMessage(context, AppString.successMsg, AppString.deleteExerciseSuccessMsg);
    notifyListeners();
  }

  void addFavorites(context, CustomerWorkoutExercise model) {
    addItemFavoriteExercise(context: context, customerWorkoutExerciseId: model.customerWorkoutExerciseId);
    markRecentFavorites(model);
    exercisesList.forEach((element) {
      if (element.customerWorkoutExerciseId == model.customerWorkoutExerciseId) {
        element.isFavorite = true;
      }
      notifyListeners();
    });
    notifyListeners();
  }

  void refreshFilters({bool exerciseType = false}) {
    myExercise = '';
    isTrainerExercise = '';
    favoriteExercise = '';
    selectExerciseFilters = [
      Filter(name: AppString.bodyPart, value: 'bodyPart', isSelected: true, isSpecial: true),
      Filter(name: AppString.exerciseType, value: 'exerciseType', isSelected: false, isSpecial: true),
      Filter(name: AppString.favourites, value: "favourites", isSelected: false),
      Filter(name: AppString.recentlyTracked, value: 'recentlyTracked', isSelected: false),
      Filter(name: AppString.allDataBase, value: 'allDataBase', isSelected: true, isSpecial: true),
    ];
    allDataBaseList = [
      Filter(name: AppString.all, value: 'all', isSelected: true),
      Filter(name: AppString.myExercise, value: 'myExercise', isSelected: false),
      Filter(name: AppString.trainersExercise, value: 'trainersExercise', isSelected: false),
    ];
    notifyListeners();
  }

  void applyFilter(String value) {
    selectExerciseFilters.forEach((element) {
      if (element.value == value) {
        element.isSelected = true;
        notifyListeners();
      } else {
        if (element.value != 'bodyPart') {
          element.isSelected = false;
        }
      }
    });

    if (value == 'recentlyTracked') {
      filters.forEach((element) => element.isSelected = false);
    }

    if (value == 'all') {
      allDataBaseList = [
        Filter(name: AppString.all, value: 'all', isSelected: true),
        Filter(name: AppString.myExercise, value: 'myExercise', isSelected: false),
        Filter(name: AppString.trainersExercise, value: 'trainersExercise', isSelected: false),
      ];
      selectExerciseFilters.last.isSelected = true;
      filters.forEach((element) => element.isSelected = false);
    }

    if (value == "exerciseType" || value == "recentlyTracked") {
      allDataBaseList = [
        Filter(name: AppString.all, value: 'all', isSelected: true),
        Filter(name: AppString.myExercise, value: 'myExercise', isSelected: false),
        Filter(name: AppString.trainersExercise, value: 'trainersExercise', isSelected: false),
      ];
      selectExerciseFilters.last.isSelected = true;
    }

    if (value == 'trainersExercise' || value == 'myExercise') {
      filters.any((element) => element.isSelected = false);
      selectExerciseFilters.last.isSelected = true;
    }
    bool selected = filters.any((element) => element.isSelected);
    if (selected) {
      selectExerciseFilters[1].isSelected = true;
    } else {
      selectExerciseFilters[1].isSelected = false;
    }
    if (value == 'bodyPart') {
      selectExerciseFilters[0].isSelected = true;
    }

    notifyListeners();
  }

  void refreshAllFilters(){}

  Future<void> onTapExerciseFilters(BuildContext context, Filter model) async {
    refreshFilters();
    mujjafarLog('model=========>${model.value}');

    switch (model.value) {
      case "allDataBase":
        showFilterSheet(
          context: context,
          onTap: (p0) {
            onTapExerciseFilters(context, allDataBaseList.firstWhere((element) => element.value == p0));
            allDataBaseList.forEach((element) {
              if (element.value == p0) element.isSelected = true;
            });
          },
          onPopInvoked: (p0) {
            bool b = allDataBaseList.any((element) => element.isSelected);
            selectExerciseFilters.forEach((element) {
              if (element.value == 'allDataBase') {
                element.isSelected = b;
              }
            });
            notifyListeners();
          },
          list: allDataBaseList,
          previousSelected: allDataBaseList.firstWhereOrNull((element) => element.isSelected),
          title: AppString.allDataBase,
        );
        notifyListeners();
        break;

      case "all":
        pageNo = 1;
        searchController.clear();
        favoriteExercise = '';
        myExercise = '';
        isTrainerExercise = '';
        applyFilter('all');
        setExerciseLoading(true);
        exerciseData = null;
        exercisesList.clear();
        fetchExerciseApi(context: context);
        break;
      case "myExercise":
        pageNo = 1;
        searchController.clear();
        favoriteExercise = '';
        myExercise = '1';
        isTrainerExercise = '';
        setExerciseLoading(true);
        exercisesList.clear();
        applyFilter('myExercise');
        exerciseData = null;
        fetchExerciseApi(context: context);
        break;
      case "trainersExercise":
        pageNo = 1;
        searchController.clear();
        favoriteExercise = '';
        myExercise = '';
        isTrainerExercise = '1';
        setExerciseLoading(true);
        applyFilter('trainersExercise');
        exercisesList.clear();
        fetchExerciseApi(context: context);
        notifyListeners();
        break;
      case "bodyPart":
        pageNo = 1;
        searchController.clear();
        favoriteExercise = '';
        myExercise = '';
        isTrainerExercise = '';
        applyFilter('bodyPart');
        notifyListeners();
        showBodyPartFilterBottomSheet(context);
        notifyListeners();
        break;
      case "exerciseType":
        pageNo = 1;
        searchController.clear();
        favoriteExercise = '';
        myExercise = '';
        applyFilter('exerciseType');
        isTrainerExercise = '';
        shoCategoryBottomsheet(context);
        notifyListeners();
        break;
      case "favourites":
        pageNo = 1;
        searchController.clear();
        setExerciseLoading(true);
        exerciseData = null;
        exercisesList.clear();
        favoriteExercise = '1';
        myExercise = '';
        isTrainerExercise = '';
        applyFilter('favourites');
        fetchExerciseApi(context: context);
        notifyListeners();
        break;
      case "recentlyTracked":
        applyFilter('recentlyTracked');
        final list = await getRecentWorkoutExercises();
        exercisesList.clear();
        exercisesList.addAll(list);
        notifyListeners();
        break;
      default:
        fetchExercise(context: context);
        notifyListeners();
        break;
    }
  }

  Future<void> saveExerciseToRecently(CustomerWorkoutExercise e) async {
    try {
      final exercises = await getRecentWorkoutExercises();
      exercises.removeWhere((element) => element.customerWorkoutExerciseBodyPart == e.customerWorkoutExerciseBodyPart);
      if (!exercises.any(
        (element) => element.customerWorkoutExerciseId == e.customerWorkoutExerciseId,
      )) {
        exercises.add(e);
      }
      String data = jsonEncode(exercises.map((e) => e.toJson()).toList());
      saveStringToSharedPreferences('customerWorkoutExercises', data);
    } on Exception catch (e) {
      mujjafarLog('saveWorkoutExercises Error ===> $e');
    }
  }

  Future<List<CustomerWorkoutExercise>> getRecentWorkoutExercises() async {
    try {
      String recentlyData = await retrieveStringFromSharedPreferences('customerWorkoutExercises') ?? '';
      if (recentlyData.isNotEmpty) {
        List<dynamic> decodedData = jsonDecode(recentlyData);
        final data = decodedData.map((e) => CustomerWorkoutExercise.fromJson(e)).toList();
        return data;
      }
      return [];
    } on Exception catch (e) {
      mujjafarLog('getWorkoutExercisesError ===> $e');
      return [];
    }
  }

  Future fetchExerciseTypeBodyParts({required BuildContext context}) async {
    try {
      setLoading(true);
      final data = await rootBundle.loadString('assets/jsons/body_part_jsons.json');
      var json = jsonDecode(data);
      frontBodyPart.clear();
      selectedFrontBodyPart.clear();
      backBodyPart.clear();
      selectedBackBodyPart.clear();
      allBodyPart.clear();
      notifyListeners();
      frontBodyPart = List<BodyPart>.from(json[customerGender.toLowerCase()]["front_body_parts"].map((x) => BodyPart.fromJson(x)));
      backBodyPart = List<BodyPart>.from(json[customerGender.toLowerCase()]["back_body_parts"].map((x) => BodyPart.fromJson(x)));
      allBodyPart.addAll(frontBodyPart);
      allBodyPart.addAll(backBodyPart);
      setLoading(false);
      notifyListeners();
    } catch (e) {
      setLoading(false);
      mujjafarLog('error=========>$e');
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
    }
  }

  Future fetchExerciseApi({required BuildContext context, bool isClear = false}) async {
    if (trainerUserId.isEmpty) {
      trainerUserId = await CommonApiHelper.instance.customerTrainerUser(context: context, customerUserId: customerUserId);
    }

    try {
      setExerciseLoading(true);
      final appliedFilter = filters.where((element) => element.isSelected).map((element) => element.name.toString()).join(',');
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().fetchExercise,
        params: {
          "CustomerUserId": customerUserId,
          "TrainerUserId": trainerUserId,
          "BodyPartId": selectedIds,
          "Filters": appliedFilter,
          "BodyPartFilters": "",
          "CheckInId": "",
          "MyExercise": myExercise,
          "Favorite": favoriteExercise,
          "IsTrainerExercise": isTrainerExercise,
          "PageNo": '$pageNo',
          "Search": searchController.text.trim(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = exerciseDataFromJson(jsonResponse.data!);
        exerciseData?.customerWorkoutData.clear();
        exerciseData = null;
        if (isClear) {
          exercisesList.clear();
        }
        notifyListeners();
        exerciseData = data;
        exercisesList.addAll(exerciseData!.customerWorkoutData);
        loadExerciseFilters(data);
        setExerciseLoading(false);
        setLoadingMore(false);
        startWorkoutTimer(checkedInId: checkinID);
        notifyListeners();
      } else {
        setExerciseLoading(false);
        setLoadingMore(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      mujjafarLog('fetchExerciseApi=========>$e');
      setExerciseLoading(false);
      setLoadingMore(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  int pageNo = 1;

  final exerciseScrollController = ScrollController();

  void paginateExercise({required BuildContext context}) {
    exerciseScrollController.addListener(() async {
      if (exerciseScrollController.position.pixels == exerciseScrollController.position.maxScrollExtent) {
        pageNo++;
        setLoadingMore(true);
        if (pageNo <= int.parse(exerciseData?.totalCount ?? '0')) {
          await fetchExerciseApi(context: context);
        }
        if (exerciseData == null || int.parse(exerciseData?.totalCount ?? '0') == exerciseData?.customerWorkoutData.length || exerciseData!.customerWorkoutData.isEmpty) {
          setLoadingMore(false);
          notifyListeners();
        }
      }
    });
    setLoadingMore(false);
    notifyListeners();
  }

  Future fetchExercise({required BuildContext context}) async {
    searchController.clear();
    pageNo = 1;
    exercisesList.clear();
    setLoading(true);
    notifyListeners();
    await fetchExerciseApi(context: context);
    paginateExercise(context: context);
    setLoading(false);
    notifyListeners();
  }

  void addItemFavoriteExercise({required BuildContext context, required String customerWorkoutExerciseId}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().addItemFavoriteExercise,
        params: {
          "CustomerUserId": customerUserId,
          "CustomerWorkoutExerciseId": customerWorkoutExerciseId,
        },
      );
    } catch (e) {
      debugPrint('addItemFavoriteExercise=========>$e');
    }
  }

  void deleteMyCustomExerciseApi({required BuildContext context, required String exerciseId}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().deleteMyCustomExercise,
        params: {
          "CustomerUserId": customerUserId,
          "ExerciseId": exerciseId,
        },
      );
    } catch (e) {
      debugPrint('deleteMyCustomExercise=========>$e');
    }
  }

  void removeItemFavoriteExercise({required BuildContext context, required String customerWorkoutExerciseId}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().removeItemFavoriteExercise,
        params: {
          "CustomerUserId": customerUserId,
          "CustomerWorkoutExerciseId": customerWorkoutExerciseId,
        },
      );
    } catch (e) {
      debugPrint('removeItemFavoriteExercise=========>$e');
    }
  }

  /// ----------------------------------- Graphs and analysis ------------------------------------///
  ExerciseAnalysis? exerciseAnalysis;
  // var caloriesData = <DailyCaloriesBurned>[];
  WorkoutAnalysis? workoutAnalysis;
  bool get isReset {
    return exerciseAnalysis != null && (exerciseAnalysis!.targetCaloies.isNotEmpty && double.parse(exerciseAnalysis!.targetCaloies) != 0);
  }

  var dropDownList = [
    (AppString.currentWeek, 'currentweek'),
    (AppString.lastWeek, 'lastweek'),
    (AppString.currentMonth, 'currentmonth'),
    (AppString.lastMonth, 'lastmonth'),
    (AppString.custom.capitalizeFirst, 'custom'),
  ];

  var exerciseDropDown = (AppString.currentWeek, 'currentweek');
  bool get isCurrentWeek => exerciseDropDown.$2 == 'currentweek';

  var bodyPartSessionsLogList = <BodyPartSessionsLog>[];
  var bodyPartSessionsForInsights = <BodyPartSessionsLog>[];
  var selectedSessionsList = <BodyPartSessionsLog>[];
  final DateTime today = DateTime.now();
  Set<DateTime> selectedDays = {};

  var bodyPartSession = <BodyPartSession>[];
  BodyPartSession? selectedBodyPartSession;

  var explodeIndex = 0;

  ///Functions & Calls
  void onTap(int index) {
    explodeIndex = index;
    selectedBodyPartSession = bodyPartSession[index];
    notifyListeners();
  }

  void onDropDownChanged(BuildContext context, (String, String)? newValue) {
    if (newValue == null || exerciseDropDown == newValue) return;
    exerciseDropDown = newValue;
    notifyListeners();
    DateTime now = DateTime.now();
    switch (newValue.$2) {
      case 'currentweek':
        startDate = now.subtract(Duration(days: now.weekday - 1));
        endDate = startDate.add(const Duration(days: 6));
        exerciseAnalysisApi(context: context);
        break;
      case 'lastweek':
        startDate = now.subtract(Duration(days: now.weekday - 1)).subtract(const Duration(days: 7));
        endDate = startDate.add(const Duration(days: 6));
        exerciseAnalysisApi(context: context);
        break;
      case 'currentmonth':
        startDate = DateTime(now.year, now.month, 1);
        endDate = DateTime(now.year, now.month + 1, 0);
        exerciseAnalysisApi(context: context);
        break;
      case 'lastmonth':
        startDate = DateTime(now.year, now.month - 1, 1);
        endDate = DateTime(now.year, now.month, 0);
        exerciseAnalysisApi(context: context);
        break;
      case 'custom':
        showCalender(context);
        break;
      default:
        startDate = now.subtract(Duration(days: now.weekday - 1));
        endDate = startDate.add(const Duration(days: 6));
        exerciseAnalysisApi(context: context);
        break;
    }
  }

  List<CircularSeries<BodyPartSession, String>> getRoundedDoughnutSeries() {
    return <CircularSeries<BodyPartSession, String>>[
      DoughnutSeries<BodyPartSession, String>(
        dataSource: bodyPartSession,
        explode: true,
        explodeIndex: explodeIndex,
        dataLabelSettings: DataLabelSettings(
            useSeriesColor: true,
            isVisible: true,
            labelPosition: ChartDataLabelPosition.inside,
            alignment: ChartAlignment.near,
            overflowMode: OverflowMode.shift,
            labelAlignment: ChartDataLabelAlignment.outer,
            textStyle: textStyle(color: Colors.white, fontSize: 10)),
        onPointTap: (pointInteractionDetails) {
          onTap(pointInteractionDetails.pointIndex ?? 0);
        },
        xValueMapper: (BodyPartSession data, _) => "${data.bodyPartName} ${data.customerSessions}",
        yValueMapper: (BodyPartSession data, _) => data.customerSessions,
        dataLabelMapper: (datum, index) {
          final percentage = ((datum.customerSessions / (workoutAnalysis?.totalCustomerSessions ?? 1)) * 100).toStringAsFixed(2);
          return "$percentage % \n${datum.bodyPartName}";
        },
      )
    ];
  }

  List<CircularSeries<ActivityDatum, String>> getRoundedDoughnutSeriesForActivity() {
    return <CircularSeries<ActivityDatum, String>>[
      DoughnutSeries<ActivityDatum, String>(
        dataSource: exerciseAnalysis?.activityData ?? [],
        explode: true,
        explodeIndex: (exerciseAnalysis?.activityData.length ?? 1) - 1,
        dataLabelSettings: const DataLabelSettings(
          useSeriesColor: true,
          isVisible: true,
          labelPosition: ChartDataLabelPosition.inside,
          alignment: ChartAlignment.near,
          overflowMode: OverflowMode.shift,
        ),
        xValueMapper: (ActivityDatum data, _) => data.activityName,
        yValueMapper: (ActivityDatum data, _) => data.caloriesInInt,
        dataLabelMapper: (datum, index) {
          return " ${datum.activityName}";
        },
      )
    ];
  }

  void showCalender(BuildContext context, {bool isWorkoutInsight = false}) async {
    showDialog(
      context: context,
      barrierColor: AppColors.instance.shadowColor,
      builder: (context) {
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
          child: const DateRangeCalender(allowedDays: 60),
        );
      },
    ).then(
      (value) {
        if (value != null && value is Set<DateTime>) {
          endDate = value.last;
          startDate = value.first;
          Utils().showSuccessMessage(
              navigatorKey.currentContext ?? context, AppString.successMsg, "Filter applied from ${DateFormat("dd-MM-yyyy").format(startDate)} to ${DateFormat("dd-MM-yyyy").format(endDate)}");
          if (isWorkoutInsight) {
            bodyPartStats(context: context);
          } else {
            exerciseAnalysisApi(context: context);
          }
        }
      },
    );
  }

  void showCalenderForInsights(BuildContext context) async {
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
          filterStartDate = value.first;
          filterEndDate = value.last;
          Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg,
              "Filter applied from ${DateFormat("dd-MM-yyyy").format(filterStartDate)} to ${DateFormat("dd-MM-yyyy").format(filterEndDate)}");
          checkinLogsDateWise(context: context);
        }
      },
    );
  }

  List<String> months = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];

 void showMonthYearPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext builder) {
        return MonthYearCalender(months: months);
      },
    ).then((value) {
      if(value != null){
        if (value != null && value is DateTime) {
          filterStartDate = value;
          var nextMonth = DateTime(value.year,value.month +1);
          filterEndDate = nextMonth.subtract(Duration(days: 1));
          Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, "Filter applied from ${DateFormat("dd-MM-yyyy").format(filterStartDate)} to ${DateFormat("dd-MM-yyyy").format(filterEndDate)}");
          checkinLogsDateWise(context: context);
        }
      }
    });
  }

  void showExerciseGraphCalender(BuildContext context) async {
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
          exerciseGraphEndDate = value.last;
          exerciseGraphStartDate = value.first;
          Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg,
              "Filter applied from ${DateFormat("dd-MM-yyyy").format(exerciseGraphStartDate)} to ${DateFormat("dd-MM-yyyy").format(exerciseGraphEndDate)}");
          exerciseGraph(context: context);
        }
      },
    );
  }

  void selectDate(DateTime date, DateTime focusedDay) {
    selectedSessionsList.clear();
    notifyListeners();
    var data = bodyPartSessionsForInsights.where((element) => element.calenderDate.year == date.year && element.calenderDate.month == date.month && element.calenderDate.day == date.day);
    selectedSessionsList.addAll(data);
    notifyListeners();
  }

  ///Api's

  // Future exerciseGraph({required BuildContext context}) async {
  //   try {
  //     setExerciseLoading(true);
  //     ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
  //       path: ApiConstants().exerciseGraph,
  //       params: {
  //         "CustomerUserId": customerUserId,
  //         "BodyPartId": "12",
  //         "ExerciseIds": "",
  //         "PageNo": '1',
  //         "EndDate":  DateFormat("yyyy-MM-dd").format(DateTime.now()),
  //         "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
  //         "StartDate": DateFormat("yyyy-MM-dd").format(DateTime.now().subtract(const Duration(days: 90))),
  //       },
  //     );
  //
  //     if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
  //       exerciseAnalysis = exerciseAnalysisFromJson(jsonResponse.data!);
  //       setExerciseLoading(false);
  //       notifyListeners();
  //     } else {
  //       setExerciseLoading(false);
  //       if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
  //     }
  //     notifyListeners();
  //   } catch (e) {
  //     setExerciseLoading(false);
  //     print('object=======$e');
  //     if (e is IOException) {
  //       if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
  //     } else {
  //       if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
  //     }
  //   }
  // }

  DateTime startDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));
  DateTime endDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).add(const Duration(days: 6));
  var filterStartDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  var filterEndDate = DateTime.now();

  Future exerciseAnalysisApi({required BuildContext context}) async {
    try {
      setExerciseLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().exerciseAnalysis,
        params: {
          "CustomerUserId": customerUserId,
          "StartDate": DateFormat("yyyy-MM-dd").format(startDate),
          "EndDate": DateFormat("yyyy-MM-dd").format(endDate),
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        exerciseAnalysis = exerciseAnalysisFromJson(jsonResponse.data!);
        try {
          exerciseAnalysis!.caloiesData.sort((a, b) => DateTime.parse(a.recordDate).compareTo(DateTime.parse((b.recordDate))));
          notifyListeners();
        } catch (_) {}
        setExerciseLoading(false);
      } else {
        setExerciseLoading(false);
        // if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('exerciseAnalysisApi====>$e');
      setExerciseLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future checkinLogs({required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().checkinLogs,
        params: {
          "CustomerUserId": customerUserId,
          "LogType": "All",
          "StatType": "TOTAL_CHECKINS",
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonResponse.data!;
        final json = jsonDecode(data);
        bodyPartSessionsLogList.clear();
        bodyPartSessionsLogList = List<BodyPartSessionsLog>.from(json["BodyPartSessionsLog"].map((x) => BodyPartSessionsLog.fromJson(x)));
        setLoading(false);
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('checkinLogs====>$e');
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future checkinLogsDateWise({required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().checkinLogs,
        params: {
          "CustomerUserId": customerUserId,
          // "LogType": "ALL",
          "StatType": "RECORDED_WORKOUTS",
          "FilterStartDate": DateFormat("yyyy-MM-dd").format(filterStartDate),
          "FilterEndDate": DateFormat("yyyy-MM-dd").format(filterEndDate),
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonResponse.data!;
        final json = jsonDecode(data);
        bodyPartSessionsForInsights.clear();
        bodyPartSessionsForInsights = List<BodyPartSessionsLog>.from(json["BodyPartSessionsLog"].map((x) => BodyPartSessionsLog.fromJson(x)));
        if (bodyPartSessionsForInsights.isNotEmpty) {
          bodyPartSessionsForInsights = bodyPartSessionsForInsights
              .where(
                (e) => e.title.isNotEmpty,
              )
              .toList();
          bodyPartSessionsForInsights.forEach((element) => selectedDays.add(element.calenderDate));
          selectDate(DateTime.now().subtract(const Duration(days: 1)), filterEndDate);
          notifyListeners();
        }
        setLoading(false);
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('checkinLogsDateWise====>$e');
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future bodyPartStats({required BuildContext context}) async {
    // try {
    setExerciseLoading(true);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().bodyPartStats,
      params: {
        "EndDate": DateFormat("yyyy-MM-dd").format(endDate),
        "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        "StartDate": DateFormat("yyyy-MM-dd").format(startDate),
        "CustomerUserId": customerUserId,
      },
    );

    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
      workoutAnalysis = workoutAnalysisFromJson(jsonResponse.data!);
      selectedBodyPartSession = null;
      notifyListeners();
      if (workoutAnalysis!.bodyPartSession.isNotEmpty) {
        bodyPartSession.clear();
        bodyPartSession = workoutAnalysis!.bodyPartSession.where((element) => element.customerSessions != 0 || element.customerSessions != 0.0).toList();
        selectedBodyPartSession = bodyPartSession.first;
        if (bodyPartSession.isNotEmpty && bodyPartSession.length > 1) {
          explodeIndex = 1;
          selectedBodyPartSession = bodyPartSession[explodeIndex];
        }
      }
      setExerciseLoading(false);
      notifyListeners();
    } else {
      setExerciseLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
    }
    notifyListeners();
    // } catch (e) {
    //   debugPrint('bodyPartStats====>$e');
    //   setExerciseLoading(false);
    //   if (e is IOException) {
    //     if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
    //   } else {
    //     // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
    //   }
    // }
  }

  Future storeWorkoutCalories({required BuildContext context, required String burnedCalories, required String intensity, required Activity activity}) async {
    try {
      setExerciseLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().storeWorkoutCalories,
        params: {
          "CustomerUserId": customerUserId,
          "BurnedCalories": burnedCalories,
          "ActivityID": activity.activityId,
          "ActivityName": activity.activityName.trim(),
          "Intensity": intensity.split(' ').first,
          "RecordDate": DateFormat("dd-MM-yyyy").format(trackerSelectedDate),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        setExerciseLoading(false);
        navigateToPreviousScreen(context);
      } else {
        setExerciseLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('storeWorkoutCalories====>$e');
      setExerciseLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  ///---------------------- Exercise Graph ------------------------------///

  List<BodyPart> recordBodyPartList = [];
  BodyPart? recordBodyPartSelected;
  VolumeGraphAnalysis? volumeGraphAnalysis;

  void selectRecordBodypartList(context, model) {
    recordBodyPartSelected = model;
    recordBodyPartList.forEach((element) {
      if (element == model) {
        element.isSelected = true;
      } else {
        element.isSelected = false;
      }
    });
    // startDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));
    // endDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).add(const Duration(days: 6));

    Future.delayed(const Duration(milliseconds: 100), () {
      exerciseGraph(context: context);
    });
  }

  Future recordSeesionNBodypart({required BuildContext context}) async {
    try {
      setExerciseLoading(true);
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().recordSeesionNBodypart,
        params: {
          "CustomerUserId": customerUserId,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonResponse.data!;
        final json = jsonDecode(data);
        recordBodyPartList.clear();
        recordBodyPartList = List<BodyPart>.from(json["BodyParts"].map((x) => BodyPart.fromJson(x)));
        recordBodyPartSelected = recordBodyPartList.first;
        recordBodyPartSelected!.isSelected = true;
        exerciseGraph(context: context);
        notifyListeners();
        setExerciseLoading(false);
      } else {
        setExerciseLoading(false);
        // if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('recordSeesionNBodypart======>${e}');
      setExerciseLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  DateTime exerciseGraphStartDate = DateTime(DateTime.now().year, DateTime.now().month - 6, DateTime.now().day);
  DateTime exerciseGraphEndDate = DateTime.now();

  Future exerciseGraph({required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().exerciseGraph,
        params: {
          "CustomerUserId": customerUserId,
          "BodyPartId": recordBodyPartSelected?.bodyPartId ?? "1",
          "PageNo": 1,
          "ExerciseIds": "",
          "StartDate": DateFormat("yyyy-MM-dd").format(exerciseGraphStartDate),
          "EndDate": DateFormat("yyyy-MM-dd").format(exerciseGraphEndDate),
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        volumeGraphAnalysis = null;
        notifyListeners();
        volumeGraphAnalysis = volumeGraphAnalysisFromJson(jsonResponse.data!);
        debugPrint('exerciseGraph=====>${volumeGraphAnalysis!.volumeGraphs.length}');
        setLoading(false);
      } else {
        setLoading(false);
        // if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('exerciseGraph=====>$e');
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  /// ----------------------------- Add Own Exercise flow ----------------------------- ///

  final exerciseNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final videoLinkController = TextEditingController();

  Filter? selectBodyPartDropDown;

  var selectBodyPartDropDownList = <Filter>[];

  void selectBodyPartDropDownChanged(Filter? newValue) {
    if (newValue == null || selectBodyPartDropDown == newValue) return;
    selectBodyPartDropDown = newValue;
    notifyListeners();
  }

  Filter? selectCategoryDropDown;

  var selectCategoryDropDownList = <Filter>[];

  void selectCategoryDropDownChanged(Filter? newValue) {
    if (newValue == null || selectCategoryDropDown == newValue) return;
    selectCategoryDropDown = newValue;
    notifyListeners();
  }

  Filter? selectSetTypeDropDown;

  var selectSetTypeDropDownList = [
    Filter(name: AppString.setType1, value: '1'),
    Filter(name: AppString.setType2, value: '2'),
    Filter(name: AppString.setType3, value: '3'),
    Filter(name: AppString.setType4, value: '4'),
  ];

  void selectSetTypeDropDownChanged(Filter? newValue, CustomerWorkoutExercise c) {
    if (newValue == null || selectSetTypeDropDown == newValue) return;
    previousExerciseDetails?.currentRecordLogs.clear();
    notifyListeners();
    addMoreSet(customerWorkoutExercise: c);
    selectSetTypeDropDown = newValue;
    notifyListeners();
  }

  PlatformFile? selectedFile;
  String? selectedFilePath;
  String? selectedFileName;
  String? selectedFileExtension;
  String? selectedFileSize;
  String? imageBase64;

  void clearFile() {
    selectedFile = null;
    selectedFileName = null;
    selectedFilePath = null;
    selectedFileExtension = null;
    selectedFileSize = null;
    imageBase64 = '';
    notifyListeners();
  }

  void checkExtension(BuildContext context) {
    if (selectedFileExtension == null) return;
    final formats = ['jpg', 'png', 'mov', 'mp4'];
    if (!formats.contains(selectedFileExtension)) {
      Utils().showErrorMessage(context, AppString.warning, AppString.supportedFormatsNote);
      clearFile();
    }
  }

  void selectFile(BuildContext context) async {
    try {
      clearFile();
      selectedFile = (await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'png', 'mov', 'mp4'],
        allowMultiple: false,
        onFileLoading: (FilePickerStatus status) => debugPrint("Selected File Status: $status"),
      ))
          ?.files
          .first;
      if (selectedFile != null) {
        if (kIsWeb) {
          selectedFilePath = selectedFile!.bytes.toString();
          selectedFileName = selectedFile!.name;
          selectedFileExtension = selectedFile!.extension!;
          selectedFileSize = selectedFile != null && selectedFile!.size != 0 ? "${selectedFile!.size.toString()} KB" : '';
          checkExtension(context);
          debugPrint("Web Selected File Name==> $selectedFileName");
          debugPrint("Web Selected File Extension==> $selectedFileExtension");
          if (selectedFile != null) {
            final Uint8List? bytes = selectedFile!.bytes;
            imageBase64 = base64Encode(bytes!);
          }
          notifyListeners();
        } else {
          selectedFilePath = selectedFile!.path!;
          selectedFileName = selectedFile!.name;
          selectedFileExtension = selectedFile!.extension!;
          selectedFileSize = selectedFile != null && selectedFile!.size != 0 ? "${selectedFile!.size.toString()} KB" : '';
          checkExtension(context);
          debugPrint("App Selected File Path==> $selectedFilePath");
          debugPrint("App Selected File Name==> $selectedFileName");
          debugPrint("App Selected File Extension==> $selectedFileExtension");
          notifyListeners();
          if (selectedFilePath != null) {
            final bytes = File(selectedFilePath!).readAsBytesSync();
            imageBase64 = base64Encode(bytes);
          }
        }
      }
    } on PlatformException catch (e) {
      if (context.mounted) Utils().showInfoMessage(context, AppString.warning, e.toString());
    }
  }

  void clearAddExerciseField() {
    selectBodyPartDropDown = null;
    selectCategoryDropDown = null;
    exerciseNameController.clear();
    videoLinkController.clear();
    descriptionController.clear();
    clearFile();
    notifyListeners();
  }

  Future createCustomExerciseNew({required BuildContext context, required String exerciseId}) async {
    try {
      if (exerciseNameController.text.trim().isEmpty) {
        Utils().showErrorMessage(context, AppString.warning, AppString.enterExerciseName, color: Colors.amber);
        return;
      } else if (selectBodyPartDropDown == null) {
        Utils().showErrorMessage(context, AppString.warning, AppString.selectBodyPart, color: Colors.amber);
        return;
      } else if (selectCategoryDropDown == null) {
        Utils().showErrorMessage(context, AppString.warning, AppString.selectCategory, color: Colors.amber);
        return;
      } else if (videoLinkController.text.trim().isNotEmpty && !videoLinkController.text.contains('http')) {
        Utils().showErrorMessage(context, AppString.warning, "${AppString.addVideoLink} ${AppString.or}  ${AppString.addImageVideo} ", color: Colors.amber);
        return;
      }
      Loader.show(context);
      final jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().createCustomExerciseNew,
        params: {
          "CustomerUserId": customerUserId,
          "TrainerId": trainerId,
          "TrainerUserId": trainerUserId,
          "IsSingleExercise": "1",
          "ExistingVideoUrl": "",
          "Tips": "",
          "ThirdPartyVideoLink": "",
          "ExerciseId": exerciseId,
          "BodyPartId": selectBodyPartDropDown?.value ?? '',
          "CategoryTypeId": selectCategoryDropDown?.value ?? '',
          "Extension": selectedFileExtension ?? "",
          "Image": imageBase64,
          "ExerciseName": exerciseNameController.text.trim(),
          "VideoLink": videoLinkController.text.trim(),
          "Instructions": "",
          "Description": descriptionController.text.trim(),
          "SetType": '',
          "ExerciseFilter": "Custom",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        refreshFilters();
        clearAddExerciseField();
        fetchExercise(context: context);
        Utils().showSuccessMessage(context, AppString.successMsg, AppString.exerciseAdded);
        Navigator.pop(context);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      Loader.hide(context);
      notifyListeners();
    } catch (e) {
      Loader.hide(context);
      debugPrint('createCustomExerciseNew=====>$e');
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.warning, e.toString());
      }
    }
  }

  Future bodyPartList({required BuildContext context, CustomerWorkoutExercise? customerWorkoutExercise}) async {
    setDetailsLoading(true);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().bodyPartList,
        params: {
          "TrainerId": trainerId,
          "TrainerUserId": trainerUserId,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        final bodyPartList = List.of(data['BodyPartsList'].map((e) => BodyPart.fromJson(e)));
        final categoryList = List.of(data['CategoryList'].map((e) => c.Category.fromJson(e)));
        bodyPartList.forEach((e) => selectBodyPartDropDownList.add(Filter(name: e.bodyPartName, value: e.bodyPartId)));
        categoryList.forEach((e) => selectCategoryDropDownList.add(Filter(name: e.categoryName, value: e.categoryId)));
        notifyListeners();
        if (customerWorkoutExercise != null) {
          exerciseNameController.text = customerWorkoutExercise.customerWorkoutExercise;
          videoLinkController.text = customerWorkoutExercise.imageUrl;
          selectBodyPartDropDown = selectBodyPartDropDownList.firstWhereOrNull((element) => element.name.toLowerCase() == customerWorkoutExercise.customerWorkoutExerciseBodyPart.toLowerCase());
          selectCategoryDropDown = selectCategoryDropDownList.firstWhereOrNull((element) => element.name.toLowerCase() == customerWorkoutExercise.customerWorkoutExerciseType.toLowerCase());
        }

        setDetailsLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      setDetailsLoading(false);
      notifyListeners();
    } catch (e) {
      debugPrint('bodyPartList=====>$e');
      setDetailsLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  bool listLoading = false;

  void setListLoading(bool value) {
    listLoading = value;
    notifyListeners();
  }

  var sessionBodyList = <BodyPart>[];
  String selectedBodyPartIds = '';

  void selectBodyPart(BuildContext context, BodyPartSessionsLog? model) {
    final selected = sessionBodyList.any((element) => element.isSelected);
    if (!selected) {
      Utils().toastMessage(message: AppString.selectBodyPart, backgroundColor: Colors.redAccent);
      return;
    }
    navigateToPreviousScreen(context);
    Activity weightTrainingActivity = Activity(
      activityId: '5',
      activityName: "Weight Training",
      displayName: AppString.weightTraining,
      imagePath: 'assets/svg/weight_training_activity.svg',
      metaValues: [4.0, 5.25, 7.0],
      repsController: TextEditingController(),
      hrsController: TextEditingController(),
      weightController: TextEditingController(),
      calorieController: TextEditingController(),
      minController: TextEditingController(),
    );

    final s = sessionBodyList.where((element) => element.isSelected).map((e) => e.bodyPartId.toString()).toList();
    selectedBodyPartIds = s.join(',');

    ///Coming from record flow
    if (model != null) {
      DateFormat dateFormat = DateFormat("dd MMM yyyy h:mm a", "en_US");
      checkinID = model.checkedInId;
      debugPrint('checkinID =====>${model.toJson()}');
      debugPrint('checkinID =====> -${model.exerciseDate}-');
      navigateToScreen(context, ActivityDetailsScreen(activity: weightTrainingActivity, comingFromLogBody: true));
      try {
        trackerSelectedDate = dateFormat.parse(model.exerciseDate.trim());
      } catch (e) {
        trackerSelectedDate = DateTime.now();
        debugPrint('trackerSelectedDate error=====>$trackerSelectedDate');
      }
      notifyListeners();
    } else {
      ///Coming from record flow checkout
      checkOut(context: navigatorKey.currentContext ?? context);
    }
  }

  Future recordSessionBodypart({required BuildContext context,required String bodyPart}) async {
    setListLoading(true);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().recordSessionBodypart,
        params: {
          "CustomerUserId": customerUserId,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        sessionBodyList = List.from(data['BodyParts'].map((e) => BodyPart.fromJson(e)));
        if(bodyPart.isNotEmpty){
          sessionBodyList.forEach((element) {
            if(bodyPart.toLowerCase().split(',').contains(element.bodyPartName.toLowerCase())){
              element.isSelected = true;
            }
          });
        }
        setListLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      setListLoading(false);
      notifyListeners();
    } catch (e) {
      debugPrint('recordSeesionBodypart=====>$e');
      setListLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  /// ----------------------------- My Report Screenshot Functionality ----------------------------- ///

  ScreenshotController screenshotController = ScreenshotController();

  Future<void> shareScreenShot({
    required BuildContext context,
    required String totalCal,
    required String intensity,
    required String totalTime,
    required List<Exercise> exercise,
  }) async {
    var exerciseName = exercise.isNotEmpty ? exercise.first.exerciseName : "";
    var bestSet = exercise.isNotEmpty ? exercise.first.bestSet : "";
    screenshotController
        .captureFromWidget(
      Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 14),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade100, width: 1.0),
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.secondaryColor, AppColors.secondaryColor, Theme.of(context).scaffoldBackgroundColor],
                  ),
                ),
                child: Image.asset(AppString.decorationPng),
              ),
              Column(
                children: [
                  const SizedBox(height: 64),
                  textWidget(
                    title: AppString.goodWorkChamp,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteColor,
                  ),
                  const SizedBox(height: 10),
                  textWidget(
                    title: AppString.reportMessage,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.whiteColor,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.maxFinite,
                    child: ShadowContainer(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle, color: AppColors.instance.antiScaffoldColor),
                              const SizedBox(width: 2),
                              textWidget(title: AppString.greatJob, fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.instance.textColor)
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  textWidget(title: "$totalCal Cal", fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.secondaryColor),
                                  textWidget(title: AppString.burntApprox, fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.instance.textColor),
                                ],
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  textWidget(title: intensity, fontSize: 14, fontWeight: FontWeight.w700, color: Colors.deepOrangeAccent),
                                  textWidget(title: AppString.intensity, fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.instance.textColor),
                                ],
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  textWidget(title: totalTime, fontSize: 14, fontWeight: FontWeight.w700, color: Colors.black87),
                                  textWidget(title: AppString.spentToday, fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.instance.textColor),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Divider(height: 10),
                          textWidget(title: exerciseName, fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.instance.textColor),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Container(
                              //   padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                              //   decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(2)),
                              //   child: textWidget(title: AppString.chest, fontSize: 14, fontWeight: FontWeight.w500),
                              // ),
                              const SizedBox(width: 6),
                              textWidget(title: bestSet, fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.instance.textColor)
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              )
            ],
          ),
        ),
      ),
    )
        .then((image) async {
      if (PlatformUtils.isMobile) {
        final directory = await getApplicationDocumentsDirectory();
        final imagePath = await File('${directory.path}/image.png').create();
        await imagePath.writeAsBytes(image);
        await Share.shareXFiles([XFile(imagePath.path)], text: "Checkout my latest workout report");
      } else {
        printImage(image);
      }
    }).onError(
      (error, stackTrace) {
        debugPrint('Screenshot error =====$error');
        Utils().showErrorMessage(context, AppString.warning, AppString.screenShotError, color: Colors.amber);
      },
    );
  }

  void printImage(Uint8List image) {
    try {
      var base = base64Encode(image);
      final printableDocument = '''
<html>
  <head>
    <title>My Workout Report</title>
    <style>
      @media print {
        body {
          background-color: white !important;
          margin: 0;
          padding: 0;
        }
        img {
          border: none;
        }
        @page {
          margin: 0;
        }
      }
    </style>
  </head>
  <body>
    <img src="data:image/png;base64,$base" alt="qr" />
    <script>
      // Automatically trigger the print dialog once the image is loaded
      window.onload = function () {
        window.print();
        window.onafterprint = function () {
          window.close(); // Close the window after printing
        };
      };
    </script>
  </body>
</html>''';

      final blob = html.Blob([printableDocument], 'text/html');
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.window.open(url, '_blank');
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      debugPrint('Screenshot print error: $e');
    }
  }
}

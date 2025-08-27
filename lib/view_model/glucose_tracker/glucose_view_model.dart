import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/glucose_tracker/glucose.dart';
import 'package:strong_kiddo/model/glucose_tracker/glucose_graph.dart';
import 'package:strong_kiddo/model/glucose_tracker/glucose_master.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

import '../../model/api_response_model.dart';
import '../../model/dashboard/new_workout/filter.dart';
import '../../network/api_constants.dart';
import '../../network/network_manager.dart';
import '../../utils/utils.dart';

class GlucoseViewModel with ChangeNotifier {
  String customerUserId = '', trainerUserId = '', trainerId = '';
  List<Glucose> glucoseList = [
    Glucose(
      key: 'fbs_fasting_blood_sugar',
      label: AppString.fbs,
      assetPath: AppString.appleSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
    Glucose(
      key: 'pre_breakfast',
      label: AppString.preBreakfast,
      assetPath: AppString.preBreakfastSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
    Glucose(
      key: 'post_breakfast',
      label: AppString.postBreakfast,
      assetPath: AppString.postBreakfastSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      unit: Filter(name: 'mg/dl'),
      selectedDate: DateTime.now(),
    ),
    Glucose(
      key: 'pre_lunch',
      label: AppString.preLunch,
      assetPath: AppString.preLunchSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
    Glucose(
      key: 'post_lunch',
      label: AppString.postLunch,
      assetPath: AppString.postLunchSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
    Glucose(
      key: 'pre_dinner',
      label: AppString.preDinner,
      assetPath: AppString.preDinnerSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
    Glucose(
      key: 'post_dinner',
      label: AppString.postDinner,
      assetPath: AppString.postDinnerSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
    Glucose(
      key: 'rbs_random_blood_sugar',
      label: AppString.rbsRandomBloodSugar,
      assetPath: AppString.rbsSugarSvg,
      controller: TextEditingController(),
      selectedTime: TimeOfDay.now(),
      selectedDate: DateTime.now(),
      unit: Filter(name: 'mg/dl'),
    ),
  ];

  TimeOfDay selectedTime = TimeOfDay.now();
  DateTime selectedDate = DateTime.now();
  bool isLoading = true;
  bool historyLoading = true;
  bool graphLoading = true;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void setHistoryLoading(bool value) {
    historyLoading = value;
    notifyListeners();
  }

  void setGraphLoading(bool value) {
    graphLoading = value;
    notifyListeners();
  }

  String get date {
    return "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}";
  }

  void initData({required BuildContext context, required String customerUserId, required String trainerId}) async {
    this.customerUserId = customerUserId;
    this.trainerId = trainerId;
    trainerUserId = CommonApiHelper.instance.trainerUserId;
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      barrierColor: Colors.black12,
    );
    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
      listCustomerGlucoseData(context: context, startDate: selectedDate, endDate: selectedDate);
      notifyListeners();
    }
  }

  Future<TimeOfDay> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null) {
      return picked;
    }
    return selectedTime;
  }

  Future<void> selectTime({required BuildContext context, required Glucose model}) async {
    final time = await _selectTime(context);
    model.selectedTime = time;
    notifyListeners();
  }

  String timeOfDay(TimeOfDay time) {
    return '${time.hour}:${time.minute}:00';
  }

  Future addCustomerGlucoseData({required BuildContext context}) async {
    Glucose fbs = glucoseList.firstWhere((element) => element.key == 'fbs_fasting_blood_sugar');
    Glucose preBreakfast = glucoseList.firstWhere((element) => element.key == 'pre_breakfast');
    Glucose postBreakfast = glucoseList.firstWhere((element) => element.key == 'post_breakfast');
    Glucose preLunch = glucoseList.firstWhere((element) => element.key == 'pre_lunch');
    Glucose postLunch = glucoseList.firstWhere((element) => element.key == 'post_lunch');
    Glucose preDinner = glucoseList.firstWhere((element) => element.key == 'pre_dinner');
    Glucose rbsRandomBloodSugar = glucoseList.firstWhere((element) => element.key == 'rbs_random_blood_sugar');
    Glucose postDinner = glucoseList.firstWhere((element) => element.key == 'post_dinner');

    // if (fbs.controller.text.isEmpty || (double.tryParse(fbs.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add FBS", backgroundColor: Colors.redAccent);
    //   return;
    // } else if (preBreakfast.controller.text.isNotEmpty && (double.tryParse(preBreakfast.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add valid Pre Breakfast", backgroundColor: Colors.redAccent);
    //   return;
    // } else if (postBreakfast.controller.text.isNotEmpty && (double.tryParse(postBreakfast.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add valid Post Breakfast", backgroundColor: Colors.redAccent);
    //   return;
    // } else if (preLunch.controller.text.isNotEmpty && (double.tryParse(preLunch.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add valid Pre Lunch", backgroundColor: Colors.redAccent);
    //   return;
    // } else if (postLunch.controller.text.isNotEmpty && (double.tryParse(postLunch.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add valid Post Lunch", backgroundColor: Colors.redAccent);
    //   return;
    // } else if (preDinner.controller.text.isNotEmpty && (double.tryParse(preDinner.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add valid Pre Dinner", backgroundColor: Colors.redAccent);
    //   return;
    // } else if (rbsRandomBloodSugar.controller.text.isNotEmpty && (double.tryParse(rbsRandomBloodSugar.controller.text) ?? 0.0) == 0) {
    //   Utils().toastMessage(message: "Please add valid RBS Random Blood Sugar", backgroundColor: Colors.redAccent);
    //   return;
    // }

    try {
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addCustomerGlucoseData,
        params: {
          "cust_user": customerUserId,
          "trainer_user": trainerUserId,
          "record_date": DateFormat('yyyy-MM-dd').format(selectedDate),
          "fbs_fasting_blood_sugar": fbs.controller.text.trim().isEmpty ? "0" : fbs.controller.text.trim(),
          "pre_breakfast": preBreakfast.controller.text.trim().isEmpty ? "0" : preBreakfast.controller.text.trim(),
          "post_breakfast": postBreakfast.controller.text.trim().isEmpty ? "0" : postBreakfast.controller.text.trim(),
          "pre_lunch": preLunch.controller.text.trim().isEmpty ? "0" : preLunch.controller.text.trim(),
          "post_lunch": postLunch.controller.text.trim().isEmpty ? "0" : postLunch.controller.text.trim(),
          "pre_dinner": preDinner.controller.text.trim().isEmpty ? "0" : preDinner.controller.text.trim(),
          "post_dinner": postDinner.controller.text.trim().isEmpty ? "0" : postDinner.controller.text.trim(),
          "rbs_random_blood_sugar": rbsRandomBloodSugar.controller.text.trim().isEmpty ? "0" : rbsRandomBloodSugar.controller.text.trim(),
          "fbs_fasting_blood_sugar_record_time": timeOfDay(fbs.selectedTime),
          "pre_breakfast_record_time": timeOfDay(preBreakfast.selectedTime),
          "post_breakfast_record_time": timeOfDay(postBreakfast.selectedTime),
          "pre_lunch_record_time": timeOfDay(preLunch.selectedTime),
          "post_lunch_record_time": timeOfDay(postLunch.selectedTime),
          "pre_dinner_record_time": timeOfDay(preDinner.selectedTime),
          "rbs_random_blood_sugar_record_time": timeOfDay(rbsRandomBloodSugar.selectedTime),
          "post_dinner_record_time": timeOfDay(postDinner.selectedTime),
          "fbs_fasting_blood_sugar_unit": "mg/dl",
          "pre_breakfast_unit": "mg/dl",
          "post_breakfast_unit": "mg/dl",
          "pre_lunch_unit": "mg/dl",
          "post_lunch_uit": "mg/dl",
          "pre_dinner_unit": "mg/dl",
          "rbs_random_blood_sugar_unit": "mg/dl",
          "post_dinner_unit": "mg/dl",
        },
      );
      if (jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Utils().toastMessage(message: jsonResponse.message!, backgroundColor: AppColors.primaryLightColor);
        Loader.hide(context);
      } else {
        if (context.mounted) Utils().toastMessage(message: jsonResponse.message!, backgroundColor: Colors.redAccent);
      }
      notifyListeners();
      Loader.hide(context);
    } catch (e) {
      Loader.hide(context);
      if (e is IOException) {
        if (context.mounted) Utils().toastMessage(message: "Oops..! Internet, Please Check Your Connection", backgroundColor: Colors.redAccent);
      } else {
        if (context.mounted) Utils().toastMessage(message: e.toString(), backgroundColor: Colors.redAccent);
      }
    }
  }

  Future deleteGlucoseData({required BuildContext context, required DateTime date}) async {
    try {
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addCustomerGlucoseData,
        params: {
          "cust_user": customerUserId,
          "trainer_user": trainerUserId,
          "record_date": DateFormat('yyyy-MM-dd').format(date),
          "Delete": "DELETE",
        },
      );
      if (jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Utils().toastMessage(message: jsonResponse.message!, backgroundColor: AppColors.primaryLightColor);
        glucoseHistory.removeWhere((element) => element.recordDateTime == date);
        notifyListeners();
        Loader.hide(context);
      } else {
        if (context.mounted) Utils().toastMessage(message: jsonResponse.message!, backgroundColor: Colors.redAccent);
      }
      notifyListeners();
      Loader.hide(context);
    } catch (e) {
      Loader.hide(context);
      if (e is IOException) {
        if (context.mounted) Utils().toastMessage(message: "Oops..! Internet, Please Check Your Connection", backgroundColor: Colors.redAccent);
      } else {
        if (context.mounted) Utils().toastMessage(message: e.toString(), backgroundColor: Colors.redAccent);
      }
    }
  }

  Future listCustomerGlucoseData({required BuildContext context, required DateTime startDate, required DateTime endDate}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().getCustomerGlucoseData,
        params: {
          "cust_user": customerUserId,
          "start_date": DateFormat('yyyy-MM-dd').format(startDate),
          "end_date": DateFormat('yyyy-MM-dd').format(endDate),
        },
      );
      if (jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        setLoading(false);
        var list = List.from(response['GlucoseMonitoringData'].map((e) => GlucoseMaster.fromJson(e)));
        if (list.isNotEmpty) {
          GlucoseMaster glucoseMaster = list.last;

          Glucose fbs = glucoseList.firstWhere((element) => element.key == 'fbs_fasting_blood_sugar');
          fbs.controller.text = glucoseMaster.fbsFastingBloodSugar;
          fbs.selectedTime = parse24HourTime(glucoseMaster.fbsFastingBloodSugarRecordTime);
          notifyListeners();

          Glucose preBreakfast = glucoseList.firstWhere((element) => element.key == 'pre_breakfast');
          preBreakfast.controller.text = glucoseMaster.preBreakfast;
          preBreakfast.selectedTime = parse24HourTime(glucoseMaster.preBreakfastRecordTime);
          notifyListeners();

          Glucose postBreakfast = glucoseList.firstWhere((element) => element.key == 'post_breakfast');
          postBreakfast.controller.text = glucoseMaster.postBreakfast;
          postBreakfast.selectedTime = parse24HourTime(glucoseMaster.postBreakfastRecordTime);
          notifyListeners();

          Glucose preLunch = glucoseList.firstWhere((element) => element.key == 'pre_lunch');
          preLunch.controller.text = glucoseMaster.preLunch;
          preLunch.selectedTime = parse24HourTime(glucoseMaster.preLunchRecordTime);
          notifyListeners();

          Glucose postLunch = glucoseList.firstWhere((element) => element.key == 'post_lunch');
          postLunch.controller.text = glucoseMaster.postLunch;
          postLunch.selectedTime = parse24HourTime(glucoseMaster.postLunchRecordTime);
          notifyListeners();

          Glucose preDinner = glucoseList.firstWhere((element) => element.key == 'pre_dinner');
          preDinner.controller.text = glucoseMaster.preDinner;
          preDinner.selectedTime = parse24HourTime(glucoseMaster.preDinnerRecordTime);
          notifyListeners();

          Glucose postDinner = glucoseList.firstWhere((element) => element.key == 'post_dinner');
          postDinner.controller.text = glucoseMaster.postDinner;
          postDinner.selectedTime = parse24HourTime(glucoseMaster.postDinnerRecordTime);
          notifyListeners();

          Glucose rbsRandomBloodSugar = glucoseList.firstWhere((element) => element.key == 'rbs_random_blood_sugar');
          rbsRandomBloodSugar.controller.text = glucoseMaster.rbsRandomBloodSugar;
          rbsRandomBloodSugar.selectedTime = parse24HourTime(glucoseMaster.rbsRandomBloodSugarRecordTime);
          notifyListeners();
        }
      } else {
        glucoseList.firstWhere((element) => element.key == 'fbs_fasting_blood_sugar').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'post_dinner').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'pre_breakfast').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'post_breakfast').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'pre_lunch').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'post_lunch').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'pre_dinner').controller.text = "0";
        glucoseList.firstWhere((element) => element.key == 'rbs_random_blood_sugar').controller.text = "0";
      }
      setLoading(false);
      notifyListeners();
    } catch (e, s) {
      setLoading(false);
      debugPrint("listCustGlData===>$e $s");
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  ///--------------------------------------------Glucose Graph ----------------------------------------------------///

  DateTime graphStart = DateTime.now().subtract(Duration(days: 7));
  DateTime graphEnd = DateTime.now();

  String get graphStartDate {
    return "${graphStart.day.toString().padLeft(2, '0')}-${graphStart.month.toString().padLeft(2, '0')}-${graphStart.year}";
  }

  String get graphEndDate {
    return "${graphEnd.day.toString().padLeft(2, '0')}-${graphEnd.month.toString().padLeft(2, '0')}-${graphEnd.year}";
  }

  Future<void> selectGraphStart(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != graphStart) {
      graphStart = picked;
      glucoseGraph(context: context);
      notifyListeners();
    }
  }

  Future<void> selectGraphEnd(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != graphEnd) {
      graphEnd = picked;
      glucoseGraph(context: context);
      notifyListeners();
    }
  }

  var glucoseGraphList = <GlucoseGraph>[];

  Future glucoseGraph({required BuildContext context}) async {
    try {
      setGraphLoading(true);
      glucoseGraphList.clear();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().glucoseGraph,
        params: {
          "CustomerUserId": customerUserId,
          "StartDate": DateFormat('yyyy-MM-dd').format(graphStart),
          "EndDate": DateFormat('yyyy-MM-dd').format(graphEnd),
        },
      );
      if (jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        var list = List<GlucoseGraph>.from(response['GlucoseGraphs'].map((e) => GlucoseGraph.fromJson(e)));
        glucoseGraphList.addAll(list);
      }
      setGraphLoading(false);
      notifyListeners();
    } catch (e, s) {
      setGraphLoading(false);
      debugPrint("listCustGlData===>$e $s");
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  ///--------------------------------------------Glucose history ----------------------------------------------------///

  DateTime historyStart = DateTime.now().subtract(Duration(days: 7));
  DateTime historyEnd = DateTime.now();
  var glucoseHistory = <GlucoseMaster>[];

  String get historyStartDate {
    return "${historyStart.day.toString().padLeft(2, '0')}-${historyStart.month.toString().padLeft(2, '0')}-${historyStart.year}";
  }

  String get historyEndDate {
    return "${historyEnd.day.toString().padLeft(2, '0')}-${historyEnd.month.toString().padLeft(2, '0')}-${historyEnd.year}";
  }

  Future<void> selectHistoryStart(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != historyStart) {
      historyStart = picked;
      glucoseHistoryList(context: context);
      notifyListeners();
    }
  }

  Future<void> selectHistoryEnd(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != historyEnd) {
      historyEnd = picked;
      glucoseHistoryList(context: context);
      notifyListeners();
    }
  }

  Future glucoseHistoryList({required BuildContext context}) async {
    try {
      glucoseHistory.clear();
      setHistoryLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().getCustomerGlucoseData,
        params: {
          "cust_user": customerUserId,
          "start_date": DateFormat('yyyy-MM-dd').format(historyStart),
          "end_date": DateFormat('yyyy-MM-dd').format(historyEnd),
        },
      );
      if (jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        setHistoryLoading(false);
        var list = List<GlucoseMaster>.from(response['GlucoseMonitoringData'].map((e) => GlucoseMaster.fromJson(e)));
        glucoseHistory.addAll(list);
        glucoseHistory.sort((a, b) => b.recordDateTime.compareTo(a.recordDateTime));
        notifyListeners();
      }
      setHistoryLoading(false);
      notifyListeners();
    } catch (e, s) {
      setHistoryLoading(false);
      debugPrint("listCustGlData===>$e $s");
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }
}

String formatTimeOfDay(TimeOfDay time) {
  try {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? "AM" : "PM";
    final minute = time.minute.toString().padLeft(2, '0');
    return "$hour:$minute $period";
  } on Exception catch (_) {
    final period = TimeOfDay.now().period == DayPeriod.am ? "AM" : "PM";
    return '${TimeOfDay.now().hour}:${TimeOfDay.now().minute}:$period';
  }
}

TimeOfDay parse24HourTime(String time) {
  try {
    final parts = time.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return TimeOfDay(hour: hour, minute: minute);
  } catch (e) {
    return TimeOfDay.now();
  }
}

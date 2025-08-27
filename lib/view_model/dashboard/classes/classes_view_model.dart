import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/utils.dart';
import '../../../model/api_response_model.dart';
import '../../../model/dashboard/classes/classes_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';

class ClassesViewModel extends ChangeNotifier{
  ClassesModel? classesModel;

  late BuildContext context;
  DateTime? selectedDate = DateTime.now();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  int _pendingSlots = 0;
  int get pendingSlots => _pendingSlots;
  updatePendingSlots(int value) {
    _pendingSlots = value;
    notifyListeners();
  }

  //  user can only request for classes 2 in a day
  int _bookCounter = 0;
  int get bookCounter => _bookCounter;

    void incrementBookCounter() {
    _bookCounter++;
    notifyListeners();
  }

  int checkRequestedClasses(classesDetails, List classList) {
    _bookCounter = 0;
    for (int i = 0; i < classList.length; i++) {
      if (classList[i].showCancelAttended != null &&
          classList[i].showCancelAttended.toString().toLowerCase() == "1") {
        _bookCounter++;
      }
    }
    return _bookCounter;
  }

  int getSlotsRemaining({required String totalCapacity, required String totalEnrolled}) {
    if(totalCapacity.isNotEmpty &&  totalEnrolled.isNotEmpty) {
      int parsedTotalCapacity = int.parse(totalCapacity);
      int parsedTotalEnrolled = int.parse(totalEnrolled);
        if(parsedTotalEnrolled < parsedTotalCapacity){
          _pendingSlots  = parsedTotalCapacity - parsedTotalEnrolled;
        }else{
          _pendingSlots = 0;
        }
      }
    return _pendingSlots;
  }

  Color getColorForSlotsRemaining(String totalCapacity, String totalEnrolled) {
    int slotsRemaining = getSlotsRemaining(totalCapacity: totalCapacity, totalEnrolled: totalEnrolled);
    if (slotsRemaining <= 0) {
      return AppColors.secondaryColor;
    } else if (slotsRemaining < 10) {
      return AppColors.redColor;
    } else if (slotsRemaining >= 10 && slotsRemaining <= 30) {
      return AppColors.orangeColor;
    } else {
      return AppColors.greenColor;
    }
  }

  Future fetchClassesListApiCall({required String customerUserId}) async{
    try{
      String recordDate = DateFormat("yyyy-MM-dd").format(selectedDate!);
      setLoading(true);
        ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
            path: ApiConstants().classListing,
            params: {
              "CustomerUserId": customerUserId,
              "RecordDate": recordDate,
            }
        );
        if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0){
          final classesModels = classesModelFromJson(jsonResponse.data!);
          classesModel = classesModels;
          setLoading(false);
          notifyListeners();
        }else{
          if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
    }catch(e,s){
      debugPrint('fetchClassesListApiCall==>$e $s');
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", AppString.checkInternetConnection);
      } else {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..!", e.toString());
      }
    }
  }

  Future cancelClass({required String className, required String customerUserId , required String classId, required String subscriptionId,required BuildContext context}) async{
    try{
      String recordDate = DateFormat("yyyy-MM-dd").format(selectedDate!);
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().cancelAttendedClass,
          params: {
            "CustomerUserId": customerUserId,
            "ClassId": classId,
            "ClassDate": recordDate,
            "TimeStamp":  DateTime.now().millisecondsSinceEpoch.toString(),
          }
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0){
        await fetchClassesListApiCall(customerUserId: customerUserId);
        setLoading(false);
        notifyListeners();
      }else{
        setLoading(false);
        if(jsonResponse.message! == "CANCEL TIME ELAPSED."){
          Utils().showInfoMessage(navigatorKey.currentContext ?? context, AppString.message, AppString.cancelBefore2Hours);
        }else{
          Utils().showInfoMessage(navigatorKey.currentContext ?? context, AppString.message, jsonResponse.message!);
        }
      }
    }catch(e,s){
      debugPrint("cal==>$e$s");
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(navigatorKey.currentContext ?? context, "Oops..! Internet", AppString.checkInternetConnection);
      } else {
        if(context.mounted) Utils().showErrorMessage(navigatorKey.currentContext ?? context, "Oops..!", e.toString());
      }
    }
  }



  Future bookClass({required String classId, required String isAttendanceMarked,required String customerUserId,required BuildContext context})async{
      context = navigatorKey.currentContext ?? context;
    if(AppHelper.isExpired){
      if(isAttendanceMarked == "0"){
          if(!context.mounted) Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, "The class has been booked successfully!");
          await addAttendedClass(classId: classId, customerUserId: customerUserId,context: context);
      }
    }else{
      cupertinoDialogWidget(
          onNoTap: (){Navigator.pop(context);},
          onYesTap: (){Navigator.pop(context);},
          title: AppString.subscriptionExpired,description: AppString.unableToBookClass,icon: Icons.info_outline,screenWidth: screenWidth(context),noTapTitle: AppString.okay,yesTapTitle: AppString.cancel,context: context);
    }
  }

  Future addAttendedClass({required String classId, required String customerUserId,required BuildContext context}) async {
    try{
      context = navigatorKey.currentContext??context;

      String classDate = DateFormat("yyyy-MM-dd").format(selectedDate!);
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().addAttendedClass,
          params: {
            "CustomerUserId": customerUserId,
            "ClassId": classId,
            "ClassDate": classDate,
            "TimeStamp":  DateTime.now().millisecondsSinceEpoch.toString(),
          }
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0){
        await fetchClassesListApiCall(customerUserId: customerUserId);
        setLoading(false);
        notifyListeners();
      }else{
        setLoading(false);
        if(context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);}
      }
    }catch(e,s){
      debugPrint('addAttendedClass==>$e $s');
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", AppString.checkInternetConnection);
      } else {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..!", e.toString());
      }
    }
  }


}
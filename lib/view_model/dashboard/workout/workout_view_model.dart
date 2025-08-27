import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:strong_kiddo/model/dashboard/workout/workout_model.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import '../../../model/api_response_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/utils.dart';

class WorkOutViewModel extends ChangeNotifier {
  DateTime dateTime = DateTime.now();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }


  // --------------------- Diet Details Section Start -------------------------------
  WorkoutModel? workoutModel;
  String _pdfLink = "";
  String get pdfLink => _pdfLink;
  setPDFLink(String value) {
    _pdfLink = value;
    notifyListeners();
  }

  Future fetchWorkoutDetails({required String customerUserId, required BuildContext context}) async{
    try{
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().fetchCustomerWorkoutDays,
          params: {
            "CustomerUserId": customerUserId,
          }
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0){
        final workoutModels = workoutModelFromJson(jsonResponse.data!);
        workoutModel = workoutModels;
        String pdf = workoutModel?.pdfUrl ?? "";
        if(pdf.isNotEmpty) {
          String viewPDFLink  = pdf.replaceAll(" ", "%20");
          setPDFLink(viewPDFLink);
        }

        setLoading(false);
      }else{
        setLoading(false);
        if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
    }catch(e){
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }
// --------------------- Diet Details Section End -------------------------------



}
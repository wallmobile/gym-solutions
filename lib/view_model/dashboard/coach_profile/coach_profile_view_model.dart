import 'dart:io';

import 'package:flutter/material.dart';

import '../../../model/api_response_model.dart';
import '../../../model/community/fitness_center_trainer_profile_model.dart';
import '../../../model/community/my_timeline_model.dart';
import '../../../model/dashboard/my_profile/customer_testimonial_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/utils.dart';

class CoachProfileViewModel with ChangeNotifier {
  CustomerTestimonialModel? customerTestimonialModel;
  FitnessCenterTrainerProfileModel? fitnessCenterTrainerProfileModel;

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  bool _isPaymentCardVisible = false;
  bool get isPaymentCardVisible => _isPaymentCardVisible;
  togglePaymentCard() {
    _isPaymentCardVisible = !_isPaymentCardVisible;
    notifyListeners();
  }

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;
  setSelectedTab(int value) {
    _selectedTab = value;
    notifyListeners();
  }

  bool _isTransformationVisible = false;
  bool get isTransformationVisible => _isTransformationVisible;
  setTransformationLoading(bool loading) {
    _isTransformationVisible = loading;
    notifyListeners();
  }
  //  ========================== Coach Profile Details Section Start  ==================================

  Future fetchCoachProfileDetails({required String trainerId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().coachProfileAllDetailsUrl,
        params: {
          "TrainerId": trainerId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final fitnessCenterTrainerProfileModels = fitnessCenterTrainerProfileModelFromJson(jsonResponse.data!);
        fitnessCenterTrainerProfileModel = fitnessCenterTrainerProfileModels;
        notifyListeners();
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Message", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Message", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Something Went Wrong");
      }
    }
  }

  getTrainerRatingStarts() {
    final trainerRating = fitnessCenterTrainerProfileModel?.trainerRatings ?? "";
    if (trainerRating.isEmpty) {
      return 0.0;
    } else {
      return double.parse(trainerRating);
    }
  }

  MyTimeLineModel? myTimeLineModel;
  List<AllPost> allPost = [];
  bool postLoading = true;

  void setPostLoading(bool value) {
    postLoading = value;
    notifyListeners();
  }

  int pageNo = 1;
  ScrollController controller = ScrollController();

  void paginatePosts({required customerUserId, required String customerUserType, required BuildContext context}) {
    controller.addListener(() async {
      if (controller.position.pixels == controller.position.maxScrollExtent) {
        pageNo++;
        setPostLoading(true);
        if (myTimeLineModel != null && allPost.length < int.parse(myTimeLineModel!.totalCount)) {
          await myTimeLine(customerUserId: customerUserId, customerUserType: customerUserType, context: context);
        }
        if (myTimeLineModel != null && int.parse(myTimeLineModel!.totalCount) == myTimeLineModel!.allPost.length || myTimeLineModel!.allPost.isEmpty) {
          setPostLoading(false);
          notifyListeners();
        }
      }
    });
    setPostLoading(false);
    notifyListeners();
  }

  Future myTimeLineApi({required customerUserId, required String customerUserType, required BuildContext context}) async {
    allPost.clear();
    pageNo = 1;
    notifyListeners();
    myTimeLine(customerUserId: customerUserId, customerUserType: customerUserType, context: context);
    paginatePosts(customerUserId: customerUserId, customerUserType: customerUserType, context: context);
  }

  Future myTimeLine({required customerUserId, required String customerUserType, required BuildContext context}) async {
    try {
      setPostLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().myTimeLine,
        params: {
          "CustomerUserId": customerUserId,
          "ProfileUserId": customerUserId,
          "Filter": "",
          "CustomerUserType": customerUserType,
          "PageNo": pageNo.toString(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        myTimeLineModel = myTimeLineModelFromJson(jsonResponse.data!);
        allPost.addAll(myTimeLineModel!.allPost);
        setPostLoading(false);
        notifyListeners();
      } else {
        setPostLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setPostLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  //  ========================== Coach Profile Details Section End ==================================

  //  ========================== Coach Transformation Section Start ==================================
  Future fetchCoachTransformation({required String trainerId, required BuildContext context}) async {
    try {
      setTransformationLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerTestimonialList,
        params: {
          'TrainerId': trainerId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final customerTestimonialModels = customerTestimonialModelFromJson(jsonResponse.data!);
        customerTestimonialModel = customerTestimonialModels;
        setTransformationLoading(false);
      } else {
        setTransformationLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setTransformationLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Something Went Wrong");
      }
    }
  }
//  ========================== Coach Transformation Section End ==================================
}

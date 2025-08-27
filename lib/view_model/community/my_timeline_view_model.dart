import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:strong_kiddo/model/community/my_timeline_model.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/utils.dart';

import '../../model/api_response_model.dart';
import '../../network/api_constants.dart';

class MyTimeLineViewModel extends ChangeNotifier{

  Future<void> onRefreshPage(String customerUserId, String customerUserType,  BuildContext context ) async {
    await Future.delayed(const Duration(seconds: 2), () {
      fetchMyTimeLine(1, customerUserId, customerUserType,context);
    });
  }

  Future<MyTimeLineModel> fetchMyTimeLine(int page,String customerUserId, String customerUserType , BuildContext context) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().myTimeLine,
        params: {
          "CustomerUserId": customerUserId,
          "ProfileUserId": customerUserId,
          "Filter": "",
          "CustomerUserType": customerUserType.isEmpty ? "Customer" : customerUserType,
          "PageNo": page.toString(),
        },
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return myTimeLineModelFromJson(jsonResponse.data!);
      }
      else {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      return myTimeLineModelFromJson(jsonResponse.data!);
    }
    catch (e) {
      if (e is IOException) {
        return MyTimeLineModel.withError(AppString.checkInternetConnection);
      }
      else {
        return MyTimeLineModel.withError(AppString.somethingWentWrong);
      }
    }
  }

  List<AllPost> myTimeLineListItemsGetter(MyTimeLineModel myTimeLineModel)
  {
    List<AllPost> list = [];
    for (var value in myTimeLineModel.allPost)
    {
      list.add(value);
    }
    return list;
  }

  int myTimeLineTotalPagesGetter(MyTimeLineModel myTimeLineModel)
  {
    return int.parse(myTimeLineModel.totalCount);
  }
  bool myTimeLinePageErrorChecker(MyTimeLineModel myTimeLineModel)
  {
    return 200 != 200;
  }

  String cleanHtmlText(String postText) {
    return postText.replaceAll(
      RegExp(r'<strong>|<\/strong>|<h2>|<\/h2>|&nbsp;|•|amp;|<p>|<\/p>'),
      '',
    );
  }

  Future reportPost(String postID, String customerUserId, GlobalKey<PaginatorState> paginationGlobalKey,BuildContext context) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().reportPost,
      params: {
        "PostId": postID,
        "CustomerUserId": customerUserId
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0)
    {
      if(context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      paginationGlobalKey.currentState!.changeState(
          pageLoadFuture: (int page) => fetchMyTimeLine(page, customerUserId, "" ,context),
          resetState: true);
      notifyListeners();
    }
    else {
      if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future deletePost(String postID,String customerUserId,GlobalKey<PaginatorState> paginationGlobalKey ,BuildContext context) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().deletePost,
      params: {
        "PostId": postID,
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0)
    {
      if(context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      paginationGlobalKey.currentState!.changeState(
        pageLoadFuture: (int page) => fetchMyTimeLine(page, customerUserId,"", context),
        resetState: true,
      );
    }
    else {
      if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }

    /*Future likeUnlikePost(String customerUserId,String postID, String userType, String profileUserID, AllPost value,GlobalKey<PaginatorState> paginationGlobalKey,BuildContext context) async
    {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().likeUnlikePost,
        params:
        {
          "PostId": postID,
          "CustomerUserId": customerUserId,
          "CustomerUserType": userType,
          "ProfileUserId": profileUserID
        },
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0)
      {
        if(context.mounted) Utils().showSuccessMessage(context, "Like",jsonResponse.message!);
        paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => fetchMyTimeLine(page, customerUserId, "",context),resetState: true);
        notifyListeners();
      }
      else
      {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    }*/
  }

  Future likeUnlikePost(String customerUserId,String postID, String userType, String profileUserID, AllPost value,GlobalKey<PaginatorState> paginationGlobalKey,BuildContext context) async
  {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().likeUnlikePost,
      params:
      {
        "PostId": postID,
        "CustomerUserId": customerUserId,
        "CustomerUserType": userType,
        "ProfileUserId": profileUserID
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {}
    else {}
  }

  String getActionText(String counts, String actionType) {
    int count = int.parse(counts);
    if(count == 0 || count == 1){
      return actionType = actionType;
    }else{
      return actionType = "${actionType}s";
    }
  }


}
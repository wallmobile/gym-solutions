import 'dart:io';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/api_response_model.dart';
import 'package:strong_kiddo/model/community/community_post_like_model.dart';
import 'package:strong_kiddo/network/api_constants.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/utils/utils.dart';

class CommunityPostLikesViewModel with ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }
  Future<CommunityPosLikeModel> fetchCommunityPostLikeDetails(int page,String customerUserId, String postId,BuildContext context) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().likeList,
        params:
        {
          "CustomerUserId": customerUserId,
          "PostId": postId,
          "PageNo": page.toString(),
        },
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return communityPosLikeModelFromJson(jsonResponse.data!);
      }
      else {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      return communityPosLikeModelFromJson(jsonResponse.data!);
    }
    catch (e) {
      if (e is IOException) {
          return Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      }
      else {
        return Utils().showErrorMessage(context, "Oops..! Error", "Something Went Wrong");
      }
    }
  }

  List<AllMember> listItemsGetter(CommunityPosLikeModel communityPosLikeModel)
  {
    List<AllMember> list = [];
    for (var value in communityPosLikeModel.allMembers)
    {
      list.add(value);
    }
    return list;
  }

  int totalPagesGetter(CommunityPosLikeModel communityPosLikeModel)
  {
    return int.parse(communityPosLikeModel.totalMembers);
  }
  bool pageErrorChecker(CommunityPosLikeModel communityPosLikeModel)
  {
    return 200 != 200;
  }

}
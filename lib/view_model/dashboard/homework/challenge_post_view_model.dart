import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import '../../../model/api_response_model.dart';
import '../../../model/dashboard/homework/challenge_board_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/data_persistence.dart';
import '../../../utils/utils.dart';

class ChallengePostViewModel with ChangeNotifier {

  // late BuildContext context;
  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }
  int _selectedTab = 0;
  int get selectedTab  =>  _selectedTab;
  setSelectedTab(int value){
    _selectedTab = value;
    notifyListeners();
  }
  String _isSelf = "0"; // 1 ==  my timeline
  String get isSelf  =>  _isSelf;
  setSelfProfile(String value){
    _isSelf = value;
    notifyListeners();
  }

  // --------------------- Challenges List Section Start -------------------------------
  Future<ChallengeBoardModel> fetchChallengesBoardDetails({required int pageNo, required String customerUserId, required String challengeId, required String isSelf,required BuildContext context}) async{
    try{
      // setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().challengeBoard,
          params: {
            "CustomerUserId": customerUserId,
            "ChallengeId": challengeId,
            "PageNo": pageNo,
            "isSelf": isSelf,
          }
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0){
        setSelfProfile(isSelf);
        // setLoading(false);
        return challengeBoardModelFromJson(jsonResponse.data!);
      }else{
        // setLoading(false);
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      return challengeBoardModelFromJson(jsonResponse.data!);
    }catch(e){
      // setLoading(false);
      if (e is IOException) {
        return ChallengeBoardModel.withError('Please check your internet connection');
      } else {
        return ChallengeBoardModel.withError('SOMETHING WENT WRONG.');
      }
    }
  }

  List<ChallengeBoard> listItemsGetter(ChallengeBoardModel challengeBoardModel)
  {
    List<ChallengeBoard> list = [];
    for (var value in challengeBoardModel.challengeBoard!)
    {
      list.add(value);
    }
    return list;
  }
  int totalPagesGetter(ChallengeBoardModel challengeBoardModel)
  {
    return int.parse(challengeBoardModel.totalCount!);
  }
  bool pageErrorChecker(ChallengeBoardModel challengeBoardModel)
  {
    return 200 != 200;
  }

// --------------------- Challenges List Section End -------------------------------

// --------------------- Like Dislike Section Start -------------------------------

  void incrementClapValue(dynamic value) {
    String clap = value.clap;
    int clapValue = int.tryParse(clap) ?? 0;
    clapValue++;
    value.clap = clapValue.toString();
  }

  Future likeDislikePost({required String customerUserId,required String postID ,required BuildContext context}) async {
    try{
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addClap,
        params: {
          "CustomerUserId": customerUserId,
          "PostId": postID,
        },
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        String? currentCustomerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID");
        if(customerUserId == currentCustomerUserId){
          if(jsonResponse.message == "Clap added"){}else if(jsonResponse.message == "Max Clap Count Is 1"){

          }else{
            if(context.mounted) Utils().showInfoMessage(context, "Message", jsonResponse.message!);
          }
        }
      } else {}
    } catch(e){
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }
// --------------------- Like Dislike Section End -------------------------------

// --------------------- Delete Post Section Start -------------------------------
  Future deletePost({required String customerUserId,required String postID, required String challengeId ,required GlobalKey<PaginatorState> paginationGlobalKey, required BuildContext context}) async {
    try{
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().deleteChallenge,
        params: {
          "CustomerUserId": customerUserId,
          "PostId": postID,
        },
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0)
      {
        if(context.mounted)  Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
        paginationGlobalKey.currentState!.changeState(
          pageLoadFuture: (int page) => fetchChallengesBoardDetails(pageNo: page, customerUserId: customerUserId,challengeId: challengeId, isSelf: "1",context: context),
          resetState: true,
        );
      }
      else {
        if(context.mounted)  Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch(e){
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }
// --------------------- Delete Post Section End -------------------------------
//   String clapCount = "";
//   checkLikeCount(dynamic message) {
//     try {
//       if (!message.toLowerCase().contains("max clap count is")) {
//         int count = 0;
//         if (clapCount != null && clapCount.isNotEmpty) {
//           count = int.parse(clapCount);
//           count++;
//         } else {
//           count++;
//         }
//         // setState(() {
//           // Assuming challengeBoards is a List of objects with a 'claps' property
//           challengeBoards[postPos].claps = count.toString();
//         notifyListeners();
//         // });
//         // Resetting variables
//         clapCount = "";
//       }
//     } catch (e) {
//       debugPrint(e.toString());
//     }
//   }

  String getActionText(String counts, String actionType) {
    if(counts.isNotEmpty){
      int count = int.parse(counts);
      if(count == 0 || count == 1){
        return actionType = actionType;
      }else{
        return actionType = "${actionType}s";
      }
    }else{
      return "0 Like";
    }
  }

  Future<String> getVideoThumbnail({required String videoLink}) async {
    final fileName = await VideoThumbnail.thumbnailFile(
      video: videoLink,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.WEBP,
      quality: 80,
    );

    if (fileName != null) {
      return fileName;
    } else {
      throw Exception('Thumbnail generation failed');
    }
  }

}


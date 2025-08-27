import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/model/community/comments_model.dart';
import 'package:strong_kiddo/network/api_constants.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../main_common.dart';
import '../../model/api_response_model.dart';
import '../../model/community/my_timeline_model.dart';
import '../../utils/app_string.dart';

class CommunityViewModel with ChangeNotifier {
  TextEditingController messageController = TextEditingController();
  TextEditingController replyMessageController = TextEditingController();
  final TextEditingController textPostTextController = TextEditingController();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  int page = 1;
  bool postLoading = true;

  setPostLoading(bool loading) {
    postLoading = loading;
    notifyListeners();
  }

  ScrollController controller = ScrollController();
  int pageNo = 1;
  bool isLoadingMore = true;

  setLoadingMore(bool value) {
    isLoadingMore = value;
    notifyListeners();
  }

  ///Api calls
  void apiCall({required BuildContext context, required String customerUserId}) {
    debugPrint('page- apiCall 1===> ');
    pageNo = 1;
    allPost.clear();
    setLoadingMore(true);
    fetchCommunityHomePage(customerUserId: customerUserId, context: context);
    paginatePosts(context: context, customerUserId: customerUserId);
  }

  void paginatePosts({required BuildContext context, required String customerUserId}) {
    try {
      controller.addListener(() async {
        if (controller.position.pixels == controller.position.maxScrollExtent) {
          pageNo++;
          notifyListeners();
          setLoadingMore(true);
          if (myTimeLineModel != null && allPost.length < int.parse(myTimeLineModel!.totalCount)) {
            fetchCommunityHomePage(customerUserId: customerUserId, context: context);
          }
          if (myTimeLineModel != null && int.parse(myTimeLineModel!.totalCount) == myTimeLineModel!.allPost.length || myTimeLineModel!.allPost.isEmpty) {
            setLoadingMore(false);
            notifyListeners();
          }
        }
      });
    } catch (e) {
      debugPrint('e====>$e');
    }
    setLoadingMore(false);
    notifyListeners();
  }

  Future<void> onRefreshPage(String customerUserId, BuildContext context) async {
    pageNo = 1;
    allPost.clear();
    notifyListeners();
    await fetchCommunityHomePage(customerUserId: customerUserId, context: context);
  }

  MyTimeLineModel? myTimeLineModel;
  List<AllPost> allPost = [];

  Future fetchCommunityHomePage({required String customerUserId, required BuildContext context}) async {
    // try{
    setPostLoading(true);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().communityHomepage,
      params: {
        "CustomerUserId": customerUserId,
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
    // }catch (e) {
    //   setPostLoading(false);
    //   if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    // }
  }

  Future reportPost(String postID, String customerUserId, BuildContext context) async {
    Loader.show(context);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().reportPost,
      params: {
        "PostId": postID,
        "CustomerUserId": customerUserId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      Loader.hide(context);
      if (context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      allPost.removeWhere((element) => element.postId == postID);
      myTimeLineModel?.allPost.removeWhere((element) => element.postId == postID);
      notifyListeners();
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
    Loader.hide(context);
  }

  Future deletePost({required String customerUserId, required String postId, required BuildContext context}) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().deletePost,
      params: {
        "PostId": postId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      if (context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      fetchCommunityHomePage(customerUserId: customerUserId, context: context);
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future likeUnlikePost(
      {required String customerUserId, required String postID, required String userType, required GlobalKey<PaginatorState> paginationGlobalKey, required BuildContext context}) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().likeUnlikePost,
      params: {"PostId": postID, "CustomerUserId": customerUserId, "CustomerUserType": userType, "ProfileUserId": customerUserId},
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
    } else {}
  }

  String? selectedImageName;
  String? selectedImageExtension;
  Uint8List? selectedImageInBytes;

  Future<void> selectImageFromGalleryOrCamera({required String selectedFileOption, required BuildContext context}) async {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile = await picker.pickImage(source: selectedFileOption == AppString.gallery ? ImageSource.gallery : ImageSource.camera);
    if (pickedFile != null) {
      selectedImageName = pickedFile.name;
      selectedImageInBytes = await pickedFile.readAsBytes();
      selectedImageExtension = getFileExtension(selectedImageName!);
      notifyListeners();
    }
  }

  String getFileExtension(String filename) {
    return filename.split('.').last;
  }

  Future uploadPost(String customerUserId, BuildContext context) async {
    try {
      if (selectedImageInBytes != null) {
        setLoading(true);
        String encodedFileUrl = base64Encode(selectedImageInBytes!);
        ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().uploadPost,
          params: {
            "CustomerUserId": customerUserId,
            "Post": encodedFileUrl,
            "Extension": selectedImageExtension,
            "PostText": textPostTextController.text,
          },
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
          setLoading(false);
          if (context.mounted) Utils().showSuccessMessage(context, AppString.successMsg, "The Post has been uploaded. Contact admin for approval");
          if (context.mounted) Navigator.of(context).pop();
        } else {
          setLoading(false);
          if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      } else {
        setLoading(false);
        Utils().showInfoMessage(context, AppString.message, "Kindly attach photo / video");
      }
    } catch (e) {
      mujjafarLog("EEEE:${e.toString()}");
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }
  // Select Video File Section Start
//   String selectVideoFile = "";
//   String selectedVideoFileExtension = "";
//   Uint8List? selectedVideoFileInBytes;
//
//   Future selectFile(BuildContext context) async{
//     FilePickerResult? fileResult = await FilePicker.platform.pickFiles();
//     if(fileResult != null){
//       selectVideoFile = fileResult.files.first.name;
//       selectedImageBytes = fileResult.files.first.bytes;
//       selectedVideoFileExtension = fileResult.files.first.extension!;
//       notifyListeners();
//     }
// }
  // Select Video File Section End

  // Select Video
  // String? selectedVideoFilePath;
  // String? selectedVideoFileName;
  // String? selectedVideoFileExtension;
  // PlatformFile?  selectedVideoFile;
  //
  // Future selectVideoFile(BuildContext context) async {
  //   try {
  //     selectedVideoFile = (await FilePicker.platform.pickFiles(
  //       type: FileType.video,
  //       allowMultiple: false,
  //       onFileLoading: (FilePickerStatus status) => mujjafarLog("Select File Status: $status"),
  //     ))?.files.first;
  //
  //     if (selectedVideoFile != null) {
  //       selectedVideoFilePath = selectedVideoFile!.path!;
  //       selectedVideoFileName = selectedVideoFile!.name;
  //       selectedVideoFileExtension = selectedVideoFile!.extension!;
  //       notifyListeners();
  //     }
  //   } on PlatformException catch (e) {
  //     if(context.mounted) Utils().showErrorMessage(context, "Message", e.toString());
  //   } catch (e) {
  //     mujjafarLog("video select error: ${e.toString()}");
  //     if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
  //   }
  // }
  XFile? selectedVideoFile;
  Uint8List? selectedVideoInBytes;
  String? selectedVideoFileName;
  String? selectedVideoExtension;

  Future selectVideoFromGalleryOrCamera({required String selectedFileOption, required BuildContext context}) async {
    try {
      final ImagePicker picker = ImagePicker();
      XFile? selectedVideo = await picker.pickVideo(source: selectedFileOption == AppString.gallery ? ImageSource.gallery : ImageSource.camera);
      if (selectedVideo != null) {
        String extension = '';
        if (selectedVideo.name.contains('.')) {
          extension = selectedVideo.name.split('.').last;
        }
        // Check if the file extension is one of the allowed video formats
        if (['mp4', 'avi', 'mov', 'mpeg'].contains(extension.toLowerCase())) {
          // Here you might want to handle the video file, e.g., getting its bytes
          final videoBytes = await selectedVideo.readAsBytes();

          selectedVideoInBytes = videoBytes;
          selectedVideoFileName = selectedVideo.name;
          selectedVideoExtension = extension;
          selectedVideoFile = selectedVideo;
          mujjafarLog("selectedVideoExtension: $selectedVideoExtension");
          mujjafarLog("selectedVideoFile: ${selectedVideoFile!.path}");
          notifyListeners();
        } else {
          mujjafarLog("Unsupported video format. Please select an MP4, AVI, MOV, or MPEG file.");
        }
      }
    } on PlatformException catch (e) {
      mujjafarLog("PlatformException: $e");
    } catch (e) {
      mujjafarLog("Error: $e");
    }
  }

  Future<String?> generateAndEncodeThumbnail({required String selectedVideoFilePath, required BuildContext context}) async {
    try {
      mujjafarLog("selectedVideoFilePath:: $selectedVideoFilePath");
      final Uint8List? thumbnail = await VideoThumbnail.thumbnailData(
        video: selectedVideoFilePath,
        imageFormat: ImageFormat.JPEG,
        quality: 80,
      );
      if (thumbnail != null) {
        final encodedVideoThumbnail = base64Encode(thumbnail);
        mujjafarLog("encodedVideoThumbnail: $encodedVideoThumbnail");
        return encodedVideoThumbnail;
      } else {
        return null;
      }
    } catch (e) {
      if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Failed to generate thumbnail: $e");
      return null;
    }
  }

  // Future<String?> generateAndEncodeThumbnail() async {
  //   try {
  //     mujjafarLog("selectVideoFile:$selectVideoFile");
  //     if (selectedVideoFile != null) {
  //       final thumbnailPath = (await getTemporaryDirectory()).path;
  //       final thumbnail = await VideoThumbnail.thumbnailFile(
  //         video: selectedVideoFile!.path!,
  //         thumbnailPath: thumbnailPath,
  //         imageFormat: ImageFormat.JPEG,
  //         quality: 80,
  //       );
  //       if (thumbnail != null) {
  //         final encodedVideoThumbnail = base64Encode(await File(thumbnail).readAsBytes());
  //         mujjafarLog("encodedVideoThumbnail:$encodedVideoThumbnail");
  //         return encodedVideoThumbnail;
  //       } else {
  //         return null;
  //       }
  //     } else {
  //       return null;
  //     }
  //   } catch (e) {
  //     return null;
  //   }
  // }

  Future uploadVideoPost(String customerUserId, BuildContext context) async {
    try {
      setLoading(true);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (selectedVideoExtension != null) {
        setLoading(false);
        String? encodedVideoThumbnail = await generateAndEncodeThumbnail(selectedVideoFilePath: selectedVideoFile!.path, context: context);
        mujjafarLog("encodedVideoThumbnail::: $encodedVideoThumbnail");
        final uri = Uri.parse(ApiConstants().apiBaseUrl + ApiConstants().apiVersion + ApiConstants().uploadVideoPost);
        var request = http.MultipartRequest("POST", uri);
        Map<String, String> headers = {
          'Content-Type': ApiConstants().defaultContentType,
          'Authorization': (prefs.getString("FITNESS_CENTER_PAYLOAD") == null || prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty) ? appConfig!.apiKey! : prefs.getString("FITNESS_CENTER_PAYLOAD")!,
        };
        request.headers.addAll(headers);
        request.fields['CustomerUserId'] = customerUserId;
        // request.fields['VideoThumbnail'] = encodedVideoThumbnail!.toString();
        request.fields['VideoThumbnail'] = encodedVideoThumbnail!;
        request.fields['ThumbnailExtension'] = selectedVideoExtension!;
        request.fields['PostText'] = textPostTextController.text;
        request.fields['PostVideoExt'] = "mp4";

        var video = http.MultipartFile.fromBytes('PostVideo', File(selectedVideoFile!.path).readAsBytesSync(), filename: selectedVideoFile!.path);
        request.files.add(video);
        var response = await request.send();
        // String videoMsg = await response.stream.bytesToString();
        if (response.statusCode == 200) {
          if (context.mounted) Navigator.pop(context);
          if (context.mounted) Utils().showSuccessMessage(context, AppString.successMsg, "The Post has been uploaded. Contact admin for approval");
          setLoading(false);
        } else {
          setLoading(false);
          if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Something went wrong");
        }
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Kindly select video");
      }
    } catch (e) {
      setLoading(false);
      mujjafarLog("Error::::$e");
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

  //  ------------------Comments Section ----------------
  Future<CommentsModel> fetchCommunityCommentsDetails(int page, String postId, String customerUserId, BuildContext context) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityCommentsUrl,
        params: {
          "PageNo": page.toString(),
          "PostId": postId,
          'CustomerUserId': customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return commentsModelFromJson(jsonResponse.data!);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      return commentsModelFromJson(jsonResponse.data!);
    } catch (e) {
      if (e is IOException) {
        return CommentsModel.withError('Please check your internet connection');
      } else {
        return CommentsModel.withError('Something went wrong');
      }
    }
  }

  List<AllComments> commentListItemsGetter(CommentsModel commentsModel) {
    List<AllComments> list = [];
    for (var value in commentsModel.allComments!) {
      list.add(value);
    }
    return list;
  }

  int commentsTotalPagesGetter(CommentsModel commentsModel) {
    int count = int.parse(commentsModel.mainCommentCount!);
    return count;
  }

  bool commentsPageErrorChecker(CommentsModel commentsModel) {
    return 200 != 200;
  }

  Future sendComment(String postId, String customerUserId, String comment, GlobalKey<PaginatorState> paginationGlobalKey, BuildContext context) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().communityPostCommentUrl,
      params: {
        "PostId": postId,
        "CustomerUserId": customerUserId,
        "Comment": comment,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => fetchCommunityCommentsDetails(page, postId, customerUserId, context), resetState: true);
      notifyListeners();
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future replyOnComment(String postId, String customerUserId, String commentId, String replyCommentMsg, GlobalKey<PaginatorState> paginationGlobalKey, BuildContext context) async {
    if (replyCommentMsg.isNotEmpty) {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().communityPostCommentUrl,
        params: {
          "PostId": postId,
          "CustomerUserId": customerUserId,
          "Comment": replyCommentMsg,
          "ParentCommentId": commentId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => fetchCommunityCommentsDetails(page, postId, customerUserId, context), resetState: true);
        notifyListeners();
        if (context.mounted) Navigator.pop(context);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..!", "Please Enter Message");
    }
  }

  Future deleteComment(String commentId, String postId, String customerUserId, GlobalKey<PaginatorState> paginationGlobalKey, BuildContext context) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().communityCommentDeleteUrl,
      params: {
        "CommentId": commentId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      // Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => fetchCommunityCommentsDetails(page, postId, customerUserId, context), resetState: true);
      notifyListeners();
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future blockUser(String postId, String profileUserId, String customerUserId, BuildContext context) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().communityBlockUser,
      params: {
        "CustomerUserId": customerUserId,
        "ProfileUserId": profileUserId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      allPost.removeWhere((element) => element.postId == postId);
      myTimeLineModel?.allPost.removeWhere((element) => element.postId == postId);
      notifyListeners();
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  String cleanHtmlText(String postText) {
    return postText.replaceAll(
      RegExp(r'<strong>|<\/strong>|<h2>|<\/h2>|&nbsp;|•|amp;|<p>|<\/p>'),
      '',
    );
  }

  String getActionText(String counts, String actionType) {
    int count = int.parse(counts);
    if (count == 0 || count == 1) {
      return actionType = actionType;
    } else {
      return actionType = "${actionType}s";
    }
  }

  void resetCommunityViewModelValues() {
    textPostTextController.text = "";
    selectedImageExtension = "";
    selectedVideoFile = null;
    selectedVideoInBytes = null;
    selectedVideoFileName = null;
    selectedVideoExtension = null;

    selectedImageName = null;
    selectedImageInBytes = null;
  }
}

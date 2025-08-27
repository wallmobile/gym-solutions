import 'dart:io';
//import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../../../model/api_response_model.dart';
import '../../../model/dashboard/homework/challenge_leader_board_model.dart';
import '../../../model/dashboard/homework/challenge_tasks_model.dart';
import '../../../model/dashboard/homework/homework_details_model.dart';
import '../../../model/dashboard/homework/homework_list_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_string.dart';
import '../../../utils/utils.dart';

class HomeWorkViewModel with ChangeNotifier {
  late YoutubePlayerController controller;
  late BuildContext context;

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }
  String _videoUrl = "";
  String get videoUrl => _videoUrl;

  HomeWorkDetailsModel? homeWorkDetailsModel;
  ChallengeTasksModel? challengeTasksModel;

  final TextEditingController textPostTextController = TextEditingController();

  // --------------------- Challenges Details Section Start -------------------------------
  Future fetchChallengesDetails({required String customerUserId, required String challengeId}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().challengeDetails,
          params: {
            "CustomerUserId": customerUserId,
            "ChallengeId": challengeId,
          }
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final homeWorkDetailsModels = homeWorkDetailsModelFromJson(jsonResponse.data!);
        homeWorkDetailsModel = homeWorkDetailsModels;
        notifyListeners();
        if (homeWorkDetailsModel != null) {
          _videoUrl = (homeWorkDetailsModel!.video);
        }
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }
  // --------------------- Challenges Details Section End -------------------------------

  // --------------------- Challenges List Section Start -------------------------------
  HomeWorkListModel? homeWorkListModel;
  Future fetchChallengesList({required String customerUserId}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().challengeList,
          params: {
            "CustomerUserId": customerUserId,
          }
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final homeWorkListModels = homeWorkListModelFromJson(jsonResponse.data!);
        homeWorkListModel = homeWorkListModels;
        setLoading(false);
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }
  // --------------------- Challenges List Section End -------------------------------

  // --------------------- Challenges Task List Section Start ----------------------------
  Future fetchChallengeTaskDetails({required String customerUserId, required String challengeId}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().challengeTasksList,
          params: {
            "CustomerUserId": customerUserId,
            "ChallengeId": challengeId,
            "RecordDate": Utils().getDate(dateTime: DateTime.now()),
            "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
          }
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final challengeTasksModels = challengeTasksModelFromJson(jsonResponse.data!);
        challengeTasksModel = challengeTasksModels;
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }
  // --------------------- Challenges Task List Section End --------------------------

  // --------------------- Challenges Leader Board Section Start ----------------------------
  ChallengeLeaderBoardModel? challengeLeaderBoardModel;
  Future<ChallengeLeaderBoardModel> fetchChallengeLeaderBoardDetails({required int pageNo, required String customerUserId, required String challengeId}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().challengeLeaderboard,
          params: {
            "CustomerUserId": customerUserId,
            "ChallengeId": challengeId,
            "PageNo": pageNo,
            "RecordDate": Utils().getDate(dateTime: DateTime.now()),
          }
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final challengeLeaderBoardModels = challengeLeaderBoardModelFromJson(jsonResponse.data!);
        challengeLeaderBoardModel = challengeLeaderBoardModels;
        setLoading(false);
        return challengeLeaderBoardModelFromJson(jsonResponse.data!);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      return challengeLeaderBoardModelFromJson(jsonResponse.data!);
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        return ChallengeLeaderBoardModel.withError('Please check your internet connection');
      } else {
        return ChallengeLeaderBoardModel.withError('Something went wrong');
      }
    }
  }
  List<ChallengeLeaders> listItemsGetter(ChallengeLeaderBoardModel challengeLeaderBoardModel) {
    List<ChallengeLeaders> list = [];
    for (var value in challengeLeaderBoardModel.challengeLeaders!) {
      list.add(value);
    }
    return list;
  }
  int totalPagesGetter(ChallengeLeaderBoardModel challengeLeaderBoardModel) {
    return int.parse(challengeLeaderBoardModel.totalCount!);
  }
  bool pageErrorChecker(ChallengeLeaderBoardModel challengeLeaderBoardModel) {
    return 200 != 200;
  }
  // --------------------- Challenges Leader Board Section End --------------------------

  // --------------------- Perform Task Section Start --------------------------
  void markTaskAsCompleted(int taskIndex) {
    if (challengeTasksModel != null && challengeTasksModel!.challengeTasks.isNotEmpty && taskIndex >= 0 &&
        taskIndex < challengeTasksModel!.challengeTasks.length) {
      challengeTasksModel!.challengeTasks[taskIndex].isCompleted = "1";
    }
  }

  Future performTask({
    required int taskIndex,
    required String customerUserId,
    required String trainerId,
    required String maxTaskLimit,
    required String taskCompleted,
    required String link,
    required String taskId,
    required String linkId,
    required String linkSubId,
    required customerUserType,
    required String programId,
    required String taskStartTime,
    required String taskEndTime,
    required String challengeId,
    required BuildContext context
  }) async {
    try {
      int maxLimit = int.parse(maxTaskLimit);
      bool isTimeToPerformTask = checkTaskTime(taskStartTime: taskStartTime, taskEndTime: taskEndTime);
      if (isTimeToPerformTask) {
        if (link.isNotEmpty) {
          AppHelper.taskNavigateScreen(
              taskIndex: taskIndex,
              customerUserId: customerUserId,
              trainerId: trainerId,
              maxLimit: maxLimit,
              taskCompleted: taskCompleted,
              link: link,
              taskId: taskId,
              linkId: linkId,
              linkSubId: linkSubId,
              customerUserType: customerUserType,
              programId: programId,
              challengeId: challengeId,
              context: context
          );
        }
      }
    } catch (error) {
      if (error is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, AppString.checkInternetConnection);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, error.toString());
      }
    }
  }

  //  Manual task api
  Future addManualTask({
    required String taskId,
    required String taskCompleted,
    required String challengeId,
    required String customerUserId,
    required BuildContext context
  }) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().challengeTasksTrack,
        params: {
          "RecordDate": Utils().getDate(dateTime: DateTime.now()),
          "TaskId": taskId,
          "ChallengeId": challengeId,
          "CustomerUserId": customerUserId,
          "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {}
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  bool checkTaskTime({required String taskStartTime, required String taskEndTime}) {
    if (taskStartTime.isNotEmpty && taskEndTime.isNotEmpty) {
      DateTime currentTime = DateTime.now();
      DateTime parsedTaskStartTime = Utils().parseTimeString(taskStartTime);
      DateTime parsedTaskEndTime = Utils().parseTimeString(taskEndTime);

      if (currentTime.isAfter(parsedTaskStartTime) && currentTime.isBefore(parsedTaskEndTime)) {
        return true;
      } else {
        if (context.mounted) Utils().showInfoMessage(context, AppString.message, "Please login between given time");
        return false;
      }
    } else {
      return true;
    }
  }
  // --------------------- Perform Task Section End --------------------------

  bool _isImageDisplay = false;
  bool get isImageDisplay => _isImageDisplay;
  setImageStatus(bool value) {
    _isImageDisplay = value;
    notifyListeners();
  }

  bool _isImageUpload = false;
  bool get isImageUpload => _isImageUpload;
  setImageUpload(bool value) {
    _isImageUpload = value;
    notifyListeners();
  }

  String? selectedFileName;
  String? selectedFileExtension;
  Uint8List? selectedFileInBytes;

  Future selectImageFromGalleryOrCamera({required String challengeLinkType, required BuildContext context}) async {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile = await picker.pickImage(source: challengeLinkType == "ADD_CHALLENGE_POST" ? ImageSource.gallery : ImageSource.camera);
    if (pickedFile != null) {
      selectedFileName = pickedFile.name;
      selectedFileInBytes = await pickedFile.readAsBytes();
      selectedFileExtension = getFileExtension(selectedFileName!);
      notifyListeners();
    }
  }

  String getFileExtension(String filename) {
    return filename.split('.').last;
  }

  XFile? selectedVideoFile;
  Uint8List? selectedVideoInBytes;
  String? selectedVideoFileName;
  String? selectedVideoExtension;
  int? videoSize;
  Future selectVideoFromGalleryOrCamera({required String selectedFileOption, required BuildContext context}) async {
    try {
      final ImagePicker picker = ImagePicker();
      XFile? selectedVideo = await picker.pickVideo(source: selectedFileOption == AppString.gallery ? ImageSource.gallery : ImageSource.camera);
      if (selectedVideo != null) {
        String extension = '';
        if (selectedVideo.name.contains('.')) {
          extension = selectedVideo.name.split('.').last;
        }
        if (['mp4', 'avi', 'mov', 'mpeg'].contains(extension.toLowerCase())) {
          final videoBytes = await selectedVideo.readAsBytes();

          selectedVideoInBytes = videoBytes;
          selectedVideoFileName = selectedVideo.name;
          selectedVideoExtension = extension;
          selectedVideoFile = selectedVideo;
          debugPrint("selectedVideoExtension: $selectedVideoExtension");
          debugPrint("selectedVideoFile: ${selectedVideoFile!.path}");
          getVideoSize(selectedVideoFile!);
          notifyListeners();
        } else {
          debugPrint("Unsupported video format. Please select an MP4, AVI, MOV, or MPEG file.");
        }
      }
    } on PlatformException catch (e) {
      debugPrint("PlatformException: $e");
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  Future getVideoSize(XFile file) async {
    final size = await file.length();
    videoSize = size;
    notifyListeners();
  }

  Future<String> uploadFileOnFirebase({required String customerUserId, required String challengeId}) async {
    try {
      final currentTimeStamp = DateTime.now().millisecondsSinceEpoch.toString();
      // @Deepak:- As discussed with Rohit, they are not using this right now.
    /*  if (kIsWeb) {
        debugPrint("uploadFileOnFirebase:: $selectedFileName");
        final path = 'ydlFiles/ChallengesTask/$challengeId/${selectedFileInBytes != null ? "customerUserId_${customerUserId}_${selectedFileName}_$currentTimeStamp" : "customerUserId_${customerUserId}_${selectedVideoFileName}_$currentTimeStamp"}';
        String contentType = 'application/octet-stream';
        final ref = FirebaseStorage.instance.ref().child(path);
        final bytes = selectedFileInBytes ?? selectedVideoInBytes;
        final uploadTask = ref.putData(bytes!, SettableMetadata(contentType: contentType),);
        return uploadTask.then((snapshot) async {
          final downloadedUrl = await snapshot.ref.getDownloadURL();
          debugPrint("downloadedUrlWeb:::: $downloadedUrl");
          return downloadedUrl;
        });
      } else {
        debugPrint("uploadFile From App");
        debugPrint("uploadFileOnFirebase:: $selectedFileName");

        final path = 'ydlFiles/ChallengesTask/$challengeId/${selectedFileInBytes != null ? "${currentTimeStamp}_customerUserId_${customerUserId}_${selectedFileName}" : "${currentTimeStamp}_customerUserId_${customerUserId}_${selectedVideoFileName}"}';

        final ref = FirebaseStorage.instance.ref().child(path);

        final metadata = SettableMetadata(contentType: 'application/octet-stream');

        UploadTask uploadTask = ref.putData(
          selectedFileInBytes != null ? selectedFileInBytes! : selectedVideoInBytes!,
          metadata,
        );

        TaskSnapshot snapshot = await uploadTask.whenComplete(() {});

        final downloadedUrl = await snapshot.ref.getDownloadURL();

        debugPrint("app image download:::: $downloadedUrl");
        return downloadedUrl;
      }*/
      return "";
    } catch (e) {
      debugPrint("uploadFileOnFirebase $e");
      return Utils().showErrorMessage(context, AppString.message, e.toString());
    }
  }

  //  =============== Compress Image in web start ====================
  Future<Uint8List?> compressImage({required Uint8List imgBytes, required String path}) async {
    try {
      // Use flutter_image_compress for compression
      return await FlutterImageCompress.compressWithList(
        imgBytes,
        quality: 70,
        format: CompressFormat.jpeg,
      );
    } catch (e) {
      debugPrint("compressImage error: $e");
      return null;
    }
  }
  //  =============== Compress Image in web end =====================

  double progressBarValue = 0.15;

  Future uploadChallengePost({required String customerUserId, required String taskId, required String challengeId, required BuildContext context}) async {
    try {
      debugPrint("challengeId: $challengeId");
      debugPrint("taskId: $taskId");
      debugPrint("uploadChallengePost customerUserId: $customerUserId");
      if (selectedFileInBytes != null || selectedVideoInBytes != null) {
        progressBarValue = 0.75;
        notifyListeners();
        setImageUpload(true);
        await uploadFileOnFirebase(customerUserId: customerUserId, challengeId: challengeId).then((downloadedUrl) async {
          debugPrint("uploadChallengePost::: $downloadedUrl");
          ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
            path: ApiConstants().addChallengePost,
            params: {
              "CustomerUserId": customerUserId,
              "ChallengeId": challengeId,
              "ImageLink": selectedFileInBytes != null ? downloadedUrl : "",
              "VideoLink": selectedVideoInBytes != null ? downloadedUrl : "",
              "Description": textPostTextController.text,
              "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
              "RecordDate": Utils().getDate(dateTime: DateTime.now()),
              "TaskId": taskId,
            },
          );
          if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
            setImageUpload(false);
            progressBarValue = 1.0;
            notifyListeners();
            await fetchChallengesDetails(customerUserId: customerUserId, challengeId: challengeId);
            if (context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
            await fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId);
            if (context.mounted) Navigator.of(context).pop();
          } else {
            setImageUpload(false);
            if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
          }
        });
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Please Select File");
      }
    } catch (e) {
      setImageUpload(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..!", e.toString());
    }
  }

  resetValues() {
    textPostTextController.text = "";
    selectedFileInBytes = null;
    selectedFileName = "";
    selectedFileExtension = "";
    selectedVideoInBytes = null;
    selectedVideoFileName = "";
    selectedVideoExtension = "";
  }
// --------------------- Add New Post Section End --------------------------
}
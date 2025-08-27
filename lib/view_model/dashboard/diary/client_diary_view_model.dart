import 'dart:io';

import 'package:file_picker/file_picker.dart';
//import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../../main_common.dart';
import '../../../model/api_response_model.dart';
import '../../../model/dashboard/diary/client_diary_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/utils.dart';

class ClientDiaryViewModel extends ChangeNotifier {
  late BuildContext context;
  DateTime? todayDate = DateTime.now();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  String get diaryTitleName {
    /*if (appConfig!.packageName == AppString.strongKiddoPackageName) {
      return AppString.gallery;
    }*/
    return AppString.myDiary;
  }

  Future<ClientDiaryModel> loadClientDiaryDetails(int page, String customerUserId, BuildContext context) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().loadDiary,
        params: {
          "CustomerUserId": customerUserId,
          "PageNo": page.toString(),
          "CheckInId": "",
          "Type": ""
          // "Type": "CONSULTATION_NOTES"
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return clientDiaryModelFromJson(jsonResponse.data!);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
      return clientDiaryModelFromJson(jsonResponse.data!);
    } catch (e) {
      if (e is IOException) {
        return ClientDiaryModel.withError("Please Check Your Internet Connection");
      } else {
        return ClientDiaryModel.withError('Something Went Wrong');
      }
    }
  }

  List<dynamic> listItemsGetter(ClientDiaryModel clientDiaryModel) {
    List<Diary> list = [];
    if (clientDiaryModel.diary == null) return [];
    for (var value in clientDiaryModel.diary!) {
      list.add(value);
    }
    return list;
  }

  int totalPagesGetter(ClientDiaryModel clientDiaryModel) {
    return int.parse(clientDiaryModel.totalCount!);
  }

  bool pageErrorChecker(ClientDiaryModel clientDiaryModel) {
    return 200 != 200;
  }

  // ======================== Add New Notes Section Start ==================================
  final TextEditingController textTitleController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  PlatformFile? selectedFile;
  String? selectedFilePath;
  String? selectedFileName;
  String? selectedFileExtension;

  static const List<String> imageExtensions = ['jpg', 'jpeg', 'png', 'gif', 'heic', 'bmp'];
  bool isImageFile() {
    return imageExtensions.contains(selectedFileExtension);
  }

  String _downloadedFileUrl = "";
  String get downloadedFileUrl => _downloadedFileUrl;
  setDownloadedFileUrl(String newValue) {
    _downloadedFileUrl = newValue;
    notifyListeners();
  }

  bool _isDetailsSubmit = false;
  bool get isDetailsSubmit => _isDetailsSubmit;
  setDetailsSubmitStatus(bool value) {
    _isDetailsSubmit = value;
    notifyListeners();
  }

  Future selectFile(BuildContext context) async {
    try {
      selectedFile = (await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: false,
        onFileLoading: (FilePickerStatus status) => mujjafarLog("Selected File Status: $status"),
      ))
          ?.files
          .first;
      if (selectedFile != null) {
        if (kIsWeb) {
          selectedFilePath = selectedFile!.bytes.toString();
          selectedFileName = selectedFile!.name;
          selectedFileExtension = selectedFile!.extension!;
          mujjafarLog("Web Selected File Path: $selectedFilePath");
          mujjafarLog("Web Selected File Name: $selectedFileName");
          mujjafarLog("Web Selected File Extension: $selectedFileExtension");
          notifyListeners();
        } else {
          selectedFilePath = selectedFile!.path!;
          selectedFileName = selectedFile!.name;
          selectedFileExtension = selectedFile!.extension!;
          mujjafarLog("App Selected File Path: $selectedFilePath");
          mujjafarLog("App Selected File Name: $selectedFileName");
          debugPrint("App Selected File Extension: $selectedFileExtension");
          notifyListeners();
        }
      }
    } on PlatformException catch (e) {
      if (context.mounted) Utils().showInfoMessage(context, "Message", e.toString());
    }
  }

  Future addNewNotes({required String diaryId, required String customerUserId, required String trainerId, required BuildContext context}) async {
    try {
      if (textTitleController.text.isEmpty) {
        if (context.mounted) Utils().toastMessage(message: AppString.enterTitle, backgroundColor: Colors.redAccent);
        return;
      } else if (noteController.text.isEmpty) {
        if (context.mounted) Utils().toastMessage(message: AppString.enterNote, backgroundColor: Colors.redAccent);
        return;
      }

      if (textTitleController.text.isNotEmpty || noteController.text.isNotEmpty || selectedFile != null) {
        if (selectedFilePath == null) {
          if (diaryId.isEmpty) {
            debugPrint("selectedFilePath is null Passing new diary is empty Details To Api without any file");
            debugPrint("downloadedFileUrl: ");
            addNewDiaryDetailsToApi(diaryId: diaryId, customerUserId: customerUserId, downloadedFileUrl: "", context: context);
          } else {
            debugPrint("selectedFilePath is null Passing edit diary $diaryId Details To Api already there is any file");
            debugPrint("downloadedFileUrl: $_downloadedFileUrl");
            await addNewDiaryDetailsToApi(diaryId: diaryId, customerUserId: customerUserId, downloadedFileUrl: _downloadedFileUrl, context: context);
          }
        } else {
          debugPrint("Passing Details To Api with any file");
          // then upload file on firebase and call api
          setDetailsSubmitStatus(true);
          final path = 'ydlFiles/${selectedFile!.name}';
          String contentType = 'application/octet-stream';
          File localFile;
          // @Deepak:- As discussed with Rohit, they are not using this right now.
         /* final ref = FirebaseStorage.instance.ref().child(path);
          if (kIsWeb) {
            final bytes = selectedFile!.bytes;
            final uploadTask = ref.putData(
              bytes!,
              SettableMetadata(contentType: contentType),
            );
            final snapshot = await uploadTask.whenComplete(() {});
            final downloadedUrl = await snapshot.ref.getDownloadURL();
            setDownloadedFileUrl(downloadedUrl);
            if (diaryId.isEmpty) {
              debugPrint("Web Passing new diary $diaryId Details To Api without any file");
              debugPrint("Web downloadedFileUrl: $downloadedUrl");
              await addNewDiaryDetailsToApi(diaryId: diaryId, customerUserId: customerUserId, downloadedFileUrl: _downloadedFileUrl, context: context);
            } else {
              debugPrint("Web Passing edit diary $diaryId Details To Api already there is any file");
              debugPrint("Web downloadedFileUrl: $_downloadedFileUrl");
              await addNewDiaryDetailsToApi(diaryId: diaryId, customerUserId: customerUserId, downloadedFileUrl: _downloadedFileUrl, context: context);
            }
          } else {
            // uploading file from app
            localFile = File(selectedFile!.path!);
            final uploadTask = ref.putFile(
              localFile,
              SettableMetadata(contentType: contentType),
            );
            uploadTask.whenComplete(() async {
              final downloadedUrl = await uploadTask.snapshot.ref.getDownloadURL();
              setDownloadedFileUrl(downloadedUrl);
              debugPrint("Uploaded From App & Downloaded Diary Media Url From Firebase: $downloadedUrl");
              if (diaryId.isEmpty) {
                debugPrint("App Passing new diary $diaryId Details To Api without any file");
                debugPrint("downloadedFileUrl: ");
                if (context.mounted) {
                  await addNewDiaryDetailsToApi(diaryId: diaryId, customerUserId: customerUserId, downloadedFileUrl: _downloadedFileUrl, context: context);
                }
              } else {
                debugPrint("App Passing edit diary $diaryId Details To Api already there is any file");
                debugPrint("downloadedFileUrl: $_downloadedFileUrl");
                if (context.mounted) {
                  await addNewDiaryDetailsToApi(diaryId: diaryId, customerUserId: customerUserId, downloadedFileUrl: _downloadedFileUrl, context: context);
                }
              }
            });
          }*/
        }
      }
    } catch (e) {
      setDetailsSubmitStatus(false);
      if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
    }
  }

  double progressBarValue = 25;

  Future addNewDiaryDetailsToApi({required String diaryId, required String customerUserId, required String downloadedFileUrl, required BuildContext context, String note = "", String? name}) async {
    try {
      if (downloadedFileUrl.contains(".pdf") || downloadedFileUrl.contains(".mp4") || downloadedFileUrl.contains(".mp3")) {
        debugPrint("pdf mp4 mp3 selected");
        // pass this to pdfLink param
        debugPrint("passUpdatedDiaryDetailsToApi ImageLink $downloadedFileUrl");
        debugPrint("passUpdatedDiaryDetailsToApi PDFLink $downloadedFileUrl");
        progressBarValue = 75;
        notifyListeners();
        setDetailsSubmitStatus(true);
        ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().addNewItemInDiary,
          params: {
            "DiaryId": diaryId,
            "ImageLink": "",
            "VideoLink": "",
            "Name": name ?? textTitleController.text.trim(),
            // "Name": textTitleController.text.trim(),
            "CustomerNote": noteController.text.trim(),
            "Date": Utils().getDate(dateTime: DateTime.now()),
            "IsNoteEdit": "0",
            "CheckInId": "",
            "TrainerId": "",
            "TrainerUserId": "",
            "Duration": "",
            "Type": "",
            "CustomerUserId": customerUserId,
            "PDFLink": downloadedFileUrl,
          },
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
          setDetailsSubmitStatus(false);
          selectedFile = null;
          selectedFilePath = null;
          selectedFileExtension = null;
          selectedFileName = null;
          progressBarValue = 100;
          notifyListeners();
          if (context.mounted) Navigator.of(context).pop();
          Utils().showSuccessMessage(context, AppString.message, "Note added successfully");
        } else {
          if (context.mounted) Navigator.of(context).pop();
          setDetailsSubmitStatus(false);
          if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      } else {
        // pass this to imageLink param
        // Image, Video  or  there is file
        debugPrint("No Image or file selected");
        debugPrint("passDiaryDetailsToApi ImageLink $downloadedFileUrl");
        debugPrint("passDiaryDetailsToApi PDFLink $downloadedFileUrl");
        progressBarValue = 75;
        notifyListeners();
        setDetailsSubmitStatus(true);
        ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().addNewItemInDiary,
          params: {
            "DiaryId": diaryId,
            "ImageLink": downloadedFileUrl,
            "VideoLink": "",
            "Name": name ?? textTitleController.text.trim(),
            // "Name": textTitleController.text.trim(),
            "CustomerNote": noteController.text.trim(),
            "Date": Utils().getDate(dateTime: DateTime.now()),
            "IsNoteEdit": "0",
            "CheckInId": "",
            "TrainerId": "",
            "TrainerUserId": "",
            "Duration": "",
            "Type": "",
            "CustomerUserId": customerUserId,
            "PDFLink": "",
          },
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
          setDetailsSubmitStatus(false);
          selectedFile = null;
          selectedFilePath = null;
          selectedFileExtension = null;
          selectedFileName = null;
          progressBarValue = 100;
          notifyListeners();
          if (context.mounted) navigateToPreviousScreen(context);
          Utils().showSuccessMessage(context, AppString.message, "Note added successfully");
        } else {
          if (context.mounted) Navigator.of(context).pop();
          setDetailsSubmitStatus(false);
          if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
      progressBarValue = 25;
    } catch (error) {
      if (context.mounted) Navigator.of(context).pop();
      setDetailsSubmitStatus(false);
      if (error is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Please Check Your Internet Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", error.toString());
      }
    }
  }

  Future<void> deleteDiary(String diaryId, GlobalKey<PaginatorState> paginationGlobalKey, String customerUserId, BuildContext context) async {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().deleteDiary,
      params: {
        "DiaryId": diaryId,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      if (context.mounted) Utils().showSuccessMessage(context, "Success", "Note deleted successfully");
      progressBarValue = 25;
      paginationGlobalKey.currentState?.changeState(pageLoadFuture: (int page) => loadClientDiaryDetails(page, customerUserId, context), resetState: true);
      notifyListeners();
    }
  }

  Future initCall({
    required String diaryId,
    required String title,
    required String videoLink,
    required String imageLink,
    required String pdfLink,
    required String dietActivityReCall,
    required String signSymtoms,
    required String foodAllowedOrNot,
    required String medicalReport,
    required String miscellaneousNotes,
    required String trainerId,
    required String customerUserId,
  }) async {
    if (diaryId.isNotEmpty) {
      debugPrint("Edit Note Section");
      textTitleController.text = title;
      setDownloadedFileUrl(imageLink.isEmpty ? pdfLink : imageLink);
      noteController.text = "";
      // noteController.text =  note.join(",");
      // selectedFile = null;
      // selectedFilePath = null;
      // selectedFileExtension = null;
      // selectedFileName = null;
      selectedFile = null;
      selectedFilePath = null;
      selectedFileExtension = null;
      selectedFileName = null;
    } else {
      debugPrint("Add New Note Section");
      selectedFile = null;
      selectedFilePath = null;
      selectedFileExtension = null;
      selectedFileName = null;

      _downloadedFileUrl = "";
      textTitleController.text = "";
      noteController.text = "";
      notifyListeners();
    }
  }

// we have to create new method for add client diary
// ======================== Add New Notes Section End ==================================
}

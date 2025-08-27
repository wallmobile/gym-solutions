import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../../../model/api_response_model.dart';
import '../../../model/dashboard/measurement/client_measurement_graph_model.dart';
import '../../../model/dashboard/measurement/client_measurement_model.dart';
import '../../../model/dashboard/measurement/measurement_form_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../network/offer_manager.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/data_persistence.dart';
import '../../../utils/utils.dart';
import '../../../view/dashboard/offers/congratulation_offer_screen.dart';
import '../home_screen_view_model.dart';

class ClientMeasurementViewModel extends ChangeNotifier {
  ClientMeasurementsGraphModel? customerMeasurementsGraph;

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading){
    _loading = loading;
    notifyListeners();
  }

  bool _isDetailsSave = false;
  bool get isDetailsSave => _isDetailsSave;
  setDetailsLoading(bool loading){
    _isDetailsSave = loading;
    notifyListeners();
  }

  int _measurementSelectedTab = 0;
  int get measurementSelectedTab  =>  _measurementSelectedTab;
  setMeasurementSelectedTab(int value){
    _measurementSelectedTab = value;
    notifyListeners();
  }
  Future<void> fetchCustomerMeasurementGraph(String customerUserID, BuildContext context) async {
    setLoading(true);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().customerMeasurementsGraph,
      params: {
        "CustomerUserId": customerUserID,
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      final customerMeasurementsGraphModel = clientMeasurementsGraphModelFromJson(jsonResponse.data!);
      setLoading(false);
      customerMeasurementsGraph = customerMeasurementsGraphModel;
    } else {
      setLoading(false);
      if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future<ClientMeasurementsModel> fetchCustomerMeasurementList({required int page, required String customerUserID, required BuildContext context}) async {
    try{
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().clientMeasurementsList,
        params: {
          "CustomerUserId": customerUserID,
          "PageNo": page,
        },
      );
      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return clientMeasurementsModelFromJson(jsonResponse.data!);
      }
      else {
        setLoading(false);
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        return ClientMeasurementsModel.withError('Error: ClientMeasurementsModel');
      }
    }catch(e){
      if (e is IOException) {
        return ClientMeasurementsModel.withError('Please check your internet connection');
      }
      else {
        mujjafarLog(e.toString());
        return ClientMeasurementsModel.withError('Something went wrong');
      }
    }
  }

  List<ClientMeasurements> listItemsGetter(ClientMeasurementsModel measurementsModel)
  {
    List<ClientMeasurements> list = [];
    for (var value in measurementsModel.clientMeasurements!)
    {
      list.add(value);
    }
    return list;
  }
  int totalPagesGetter(ClientMeasurementsModel clientMeasurementsModel)
  {
    int count = int.parse(clientMeasurementsModel.totalCount!);
    return count;
  }

  bool pageErrorChecker(ClientMeasurementsModel commentsModel)
  {
    return 200 != 200;
  }

  void deleteMeasurements(String measurementsID,String customerUserID, GlobalKey<PaginatorState> paginationGlobalKey, BuildContext context) async
  {
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().deleteMeasurements,
      params:
      {
        "MeasurementId" : measurementsID,
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0)
    {
      if(context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => fetchCustomerMeasurementList(page: page, customerUserID: customerUserID, context: context), resetState: true);
      notifyListeners();
    }
  }

  //   Add Measurement
  MeasurementFormModel? measurementFormModel;
  DateTime selectedDate = DateTime.now();
  List<TextEditingController> textEditingControllerNormalList = [];
  List<TextEditingController> textEditingControllerAdditionalList = [];
  TextEditingController textControllerDate = TextEditingController();
  int textEditingControllerListCounter = 0, checkedBoxListCounter = 0;
  List<MeasurementForm> normalList = [], additionalList = [];
  XFile? mySelectedImageFileOne, mySelectedImageFileTwo, mySelectedImageFileThree;
  Uint8List? mySelectedImageBytesOne, mySelectedImageBytesTwo, mySelectedImageBytesThree;
  String? mySelectedImageExtensionOne, mySelectedImageExtensionTwo, mySelectedImageExtensionThree;
  String? base64ImageOne, base64ImageTwo, base64ImageThree;
  TextEditingController textDeviationNoteController = TextEditingController();
  String defaultHeightUnit = "FEET & INCHES", defaultWeightUnit = "KG", defaultAdditionalUnit = "CM";
  int groupValueAdditionalFields = 0, groupValueHeight = 1, groupValueWeight = 0;
  TextEditingController textHeightInFeetController = TextEditingController();
  TextEditingController textHeightInInchesController = TextEditingController();
  TextEditingController textHeightInCMController = TextEditingController();
  TextEditingController textWeightInKGController = TextEditingController();
  TextEditingController textWeightInLBSController = TextEditingController();
  Map<String, TextEditingController> dataMap = {};
  int counterNormal = 0, counterAdditional = 0;
  String? trainerFirstName, trainerLastName;

  Future<void> fetchMeasurementForm({required String customerUserId,required BuildContext context}) async {
    setLoading(true);
    textControllerDate.text = DateFormat("dd/MM/yyyy").format(selectedDate);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().measurementForm,
      params: {
        "CustomerUserId": customerUserId,
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      final measurementFormModels = measurementFormModelFromJson(jsonResponse.data!);
      measurementFormModel = measurementFormModels;
      trainerFirstName = await retrieveStringFromSharedPreferences("CUSTOMER_FIRST_NAME") ?? "";
      trainerLastName = await retrieveStringFromSharedPreferences("CUSTOMER_LAST_NAME") ?? "";
      await initializeList();
    }
    else {
      setLoading(false);
      if(context.mounted) Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
    }
  }

  Future initializeList() async{
    TextEditingController dummyController = TextEditingController();
    for(int i = 0; i <measurementFormModel!.measurementForm!.length; i++)
    {
      if(measurementFormModel!.measurementForm![i].isAdditionalInfo!.compareTo("0") == 0) {
        textEditingControllerNormalList.add(TextEditingController());
        normalList.add(measurementFormModel!.measurementForm![i]);
        dummyController = textEditingControllerNormalList[counterNormal];
        counterNormal++;
      }
      else if(measurementFormModel!.measurementForm![i].isAdditionalInfo!.compareTo("1") == 0)
      {
        textEditingControllerAdditionalList.add(TextEditingController());
        additionalList.add(measurementFormModel!.measurementForm![i]);
        dummyController = textEditingControllerAdditionalList[counterAdditional];
        counterAdditional++;
      }
      dataMap[measurementFormModel!.measurementForm![i].aPIParamName!] = dummyController;
    }
    setLoading(false);
    notifyListeners();
  }

  Future addMeasurements({required String customerUserID, required String trainerID, required String challengeId, required String taskId,required BuildContext context }) async {
    setDetailsLoading(true);
    groupValueHeight = 0;
    groupValueWeight = 0;
    notifyListeners();

    String weight= "";
    double lbs = 0.0;
    if(textWeightInKGController.text.isNotEmpty) {
      weight = textWeightInKGController.text;
    }
    else if(textWeightInLBSController.text.isNotEmpty && isNumeric(textWeightInLBSController.text)) {
      try {
        lbs = double.parse(textWeightInLBSController.text);
        weight = (lbs / 2.205).toStringAsFixed(2);
      } catch (e) {
        weight = "";
      }
    } else {
      weight= "";
    }
    // Height Section start
    String heightFt= "";
    String heightInch= "";
    double heightCM = 0.0; //2
    if(textHeightInFeetController.text.isNotEmpty ) {
      heightFt = textHeightInFeetController.text;
      heightInch = textHeightInInchesController.text;
    }
    else if(textHeightInCMController.text.isNotEmpty && isNumeric(textHeightInCMController.text)) {
      try {
        heightCM = double.parse(textHeightInCMController.text);
        double  stepOne = 0.0, stepTwo = 0.0, stepThree = 0.0;
        stepOne = heightCM / 2.54;
        stepTwo = (stepOne / 12).floorToDouble();
        stepThree = stepOne - (12 * stepTwo);
        heightFt = stepTwo.toStringAsFixed(2);
        heightInch = stepThree.toStringAsFixed(2);
      } catch (e) {
        heightFt = "";
        heightInch= "";
      }
    } else {
      heightFt= "";
      heightInch= "";
    }
    // Height Section End

    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().addMeasurements,
      params: {
        "ChallengeId": challengeId.trim(),
        "TaskId": taskId,
        "CustomerUserId": customerUserID.trim(),
        "TrainerId": trainerID.trim(),
        "RecordDate": textControllerDate.text,
        "TimeStamp": DateTime.now().millisecondsSinceEpoch,
        "MeasurementId": "",
        "HeightFeet": heightFt,
        "HeightInch": heightInch,
        "WeightKG": weight,
        "HeartRate": dataMap.containsKey("HeartRate") ? dataMap["HeartRate"]!.text.isNotEmpty ? dataMap["HeartRate"]!.text : "" : "",
        "BodyFat": dataMap.containsKey("BodyFat") ? dataMap["BodyFat"]!.text.isNotEmpty ? dataMap["BodyFat"]!.text : "" : "",
        "BloodPressure": dataMap.containsKey("BloodPressure") ? dataMap["BloodPressure"]!.text.isNotEmpty ? dataMap["BloodPressure"]!.text : "" : "",
        "Bust": dataMap.containsKey("Bust") ? dataMap["Bust"]!.text.isNotEmpty ? dataMap["Bust"]!.text : "" : "",
        "Chest": dataMap.containsKey("Chest") ? dataMap["Chest"]!.text.isNotEmpty ? dataMap["Chest"]!.text : "" : "",
        "Waist": dataMap.containsKey("Waist") ? dataMap["Waist"]!.text.isNotEmpty ? dataMap["Waist"]!.text : "" : "",
        "Hips": dataMap.containsKey("Hips") ? dataMap["Hips"]!.text.isNotEmpty ? dataMap["Hips"]!.text : "" : "",
        "Midway": dataMap.containsKey("Midway") ? dataMap["Midway"]!.text.isNotEmpty ? dataMap["Midway"]!.text : "" : "",
        "Thighs": dataMap.containsKey("Thighs") ? dataMap["Thighs"]!.text.isNotEmpty ? dataMap["Thighs"]!.text : "" : "",
        "Knees": dataMap.containsKey("Knees") ? dataMap["Knees"]!.text.isNotEmpty ? dataMap["Knees"]!.text : "" : "",
        "Calves": dataMap.containsKey("Calves") ? dataMap["Calves"]!.text.isNotEmpty ? dataMap["Calves"]!.text : "" : "",
        "UpperArm": dataMap.containsKey("UpperArm") ? dataMap["UpperArm"]!.text.isNotEmpty ? dataMap["UpperArm"]!.text : "" : "",
        "Forearm": dataMap.containsKey("Forearm") ? dataMap["Forearm"]!.text.isNotEmpty ? dataMap["Forearm"]!.text : "" : "",
        "Neck": dataMap.containsKey("Neck") ? dataMap["Neck"]!.text.isNotEmpty ? dataMap["Neck"]!.text : "" : "",
        "Shoulder": dataMap.containsKey("Shoulder") ? dataMap["Shoulder"]!.text.isNotEmpty ? dataMap["Shoulder"]!.text : "" : "",
        "Wrist": dataMap.containsKey("Wrist") ? dataMap["Wrist"]!.text.isNotEmpty ? dataMap["Wrist"]!.text : "" : "",
        "UpperAbdomen": dataMap.containsKey("UpperAbdomen") ? dataMap["UpperAbdomen"]!.text.isNotEmpty ? dataMap["UpperAbdomen"]!.text : "" : "",
        "LowerAbdomen": dataMap.containsKey("LowerAbdomen") ? dataMap["LowerAbdomen"]!.text.isNotEmpty ? dataMap["LowerAbdomen"]!.text : "" : "",
        "BMI": dataMap.containsKey("BMI") ? dataMap["BMI"]!.text.isNotEmpty ? dataMap["BMI"]!.text : "" : "",
        "BMR": dataMap.containsKey("BMR") ? dataMap["BMR"]!.text.isNotEmpty ? dataMap["BMR"]!.text : "" : "",
        "VisceralFat": dataMap.containsKey("VisceralFat") ? dataMap["VisceralFat"]!.text.isNotEmpty ? dataMap["VisceralFat"]!.text : "" : "",
        "SubCutaneousFat": dataMap.containsKey("SubCutaneousFat") ? dataMap["SubCutaneousFat"]!.text.isNotEmpty ? dataMap["SubCutaneousFat"]!.text : "" : "",
        "BodyMetabolic": dataMap.containsKey("BodyMetabolicAge") ? dataMap["BodyMetabolicAge"]!.text.isNotEmpty ? dataMap["BodyMetabolicAge"]!.text : "" : "",
        "MuscleMass": dataMap.containsKey("MuscleMass") ? dataMap["MuscleMass"]!.text.isNotEmpty ? dataMap["MuscleMass"]!.text : "" : "",
        "CreatedBy": "${trainerFirstName!} ${trainerLastName!}",
        "MeasureUnit": defaultAdditionalUnit,
        "WeeklyImage": base64ImageOne!=null ? base64ImageOne!.isNotEmpty ? base64ImageOne : "" : "",
        "Extension": mySelectedImageExtensionOne!=null ? mySelectedImageExtensionOne!.isNotEmpty ? mySelectedImageExtensionOne : "" : "",
        "DeviationNote": textDeviationNoteController.text,
        "1KPR": dataMap.containsKey("1KPR") ? dataMap["1KPR"]!.text.isNotEmpty ? dataMap["1KPR"]!.text : "" : "",
        "3KPR": dataMap.containsKey("3KPR") ? dataMap["3KPR"]!.text.isNotEmpty ? dataMap["3KPR"]!.text : "" : "",
        "5KPR": dataMap.containsKey("5KPR") ? dataMap["5KPR"]!.text.isNotEmpty ? dataMap["5KPR"]!.text : "" : "",
        "10KPR": dataMap.containsKey("10KPR") ? dataMap["10KPR"]!.text.isNotEmpty ? dataMap["10KPR"]!.text : "" : "",
        "ImageTwo": base64ImageTwo!=null ? base64ImageTwo!.isNotEmpty ? base64ImageTwo : "" : "",
        "ImageTwoExtension": mySelectedImageExtensionTwo!=null ? mySelectedImageExtensionTwo!.isNotEmpty ? mySelectedImageExtensionTwo : "" : "",
        "ImageThree": base64ImageThree!=null ? base64ImageThree!.isNotEmpty ? base64ImageThree : "" : "",
        "ImageThreeExtension": mySelectedImageExtensionThree!=null ? mySelectedImageExtensionThree!.isNotEmpty ? mySelectedImageExtensionThree : "" : "",
        "ExcessWeight": dataMap.containsKey("ExcessWeight") ? dataMap["ExcessWeight"]!.text.isNotEmpty ? dataMap["ExcessWeight"]!.text : "" : "",
        "UpperMeasurement": dataMap.containsKey("UpperMeasurement") ? dataMap["UpperMeasurement"]!.text.isNotEmpty ? dataMap["UpperMeasurement"]!.text : "" : "",
        "MiddleMeasurement": dataMap.containsKey("MiddleMeasurement") ? dataMap["MiddleMeasurement"]!.text.isNotEmpty ? dataMap["MiddleMeasurement"]!.text : "" : "",
        "LowerMeasurement": dataMap.containsKey("LowerMeasurement") ? dataMap["LowerMeasurement"]!.text.isNotEmpty ? dataMap["LowerMeasurement"]!.text : "" : "",
        "WeightLoss": dataMap.containsKey("WeightLoss") ? dataMap["WeightLoss"]!.text.isNotEmpty ? dataMap["WeightLoss"]!.text : "" : "",
        "CmsLoss": dataMap.containsKey("CmsLoss") ? dataMap["CmsLoss"]!.text.isNotEmpty ? dataMap["CmsLoss"]!.text : "" : "",
        "AnkleLeft": dataMap.containsKey("AnkleLeft") ? dataMap["AnkleLeft"]!.text.isNotEmpty ? dataMap["AnkleLeft"]!.text : "" : "",
        "AnkleRight": dataMap.containsKey("AnkleRight") ? dataMap["AnkleRight"]!.text.isNotEmpty ? dataMap["AnkleRight"]!.text : "" : "",
        "ThighLeft": dataMap.containsKey("ThighLeft") ? dataMap["ThighLeft"]!.text.isNotEmpty ? dataMap["ThighLeft"]!.text : "" : "",
        "ThighRight": dataMap.containsKey("ThighRight") ? dataMap["ThighRight"]!.text.isNotEmpty ? dataMap["ThighRight"]!.text : "" : "",
        "KneeLeft": dataMap.containsKey("KneeLeft") ? dataMap["KneeLeft"]!.text.isNotEmpty ? dataMap["KneeLeft"]!.text : "" : "",
        "KneeRight": dataMap.containsKey("KneeRight") ? dataMap["KneeRight"]!.text.isNotEmpty ? dataMap["KneeRight"]!.text : "" : "",
        "CalfLeft": dataMap.containsKey("CalfLeft") ? dataMap["CalfLeft"]!.text.isNotEmpty ? dataMap["CalfLeft"]!.text : "" : "",
        "CalfRight": dataMap.containsKey("CalfRight") ? dataMap["CalfRight"]!.text.isNotEmpty ? dataMap["CalfRight"]!.text : "" : "",
        "WristLeft": dataMap.containsKey("WristLeft") ? dataMap["WristLeft"]!.text.isNotEmpty ? dataMap["WristLeft"]!.text : "" : "",
        "WristRight":dataMap.containsKey("WristRight") ? dataMap["WristRight"]!.text.isNotEmpty ? dataMap["WristRight"]!.text : "" : "",
        "FBS":dataMap.containsKey("FBS") ? dataMap["FBS"]!.text.isNotEmpty ? dataMap["FBS"]!.text : "" : "",
        "PPBS1":dataMap.containsKey("PPBS1") ? dataMap["PPBS1"]!.text.isNotEmpty ? dataMap["PPBS1"]!.text : "" : "",
        "FOOD_PPBS1":dataMap.containsKey("FOOD_PPBS1") ? dataMap["FOOD_PPBS1"]!.text.isNotEmpty ? dataMap["FOOD_PPBS1"]!.text : "" : "",
        "FOOD_PPBS2":dataMap.containsKey("FOOD_PPBS2") ? dataMap["FOOD_PPBS2"]!.text.isNotEmpty ? dataMap["FOOD_PPBS2"]!.text : "" : "",
        "FOOD_PPBS3":dataMap.containsKey("FOOD_PPBS3") ? dataMap["FOOD_PPBS3"]!.text.isNotEmpty ? dataMap["FOOD_PPBS3"]!.text : "" : "",
        "PPBS2":dataMap.containsKey("PPBS2") ? dataMap["PPBS2"]!.text.isNotEmpty ? dataMap["PPBS2"]!.text : "" : "",
        "PPBS3":dataMap.containsKey("PPBS3") ? dataMap["PPBS3"]!.text.isNotEmpty ? dataMap["PPBS3"]!.text : "" : "",
        "RBS1":dataMap.containsKey("RBS1") ? dataMap["RBS1"]!.text.isNotEmpty ? dataMap["RBS1"]!.text : "" : "",
        "RBS2":dataMap.containsKey("RBS2") ? dataMap["RBS2"]!.text.isNotEmpty ? dataMap["RBS2"]!.text : "" : "",
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      if(context.mounted) Utils().showSuccessMessage(context, "Success", AppString.measurementAdded);
      if(context.mounted) Navigator.of(context).pop();

      String callCDSAPI  = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
      OfferManager.instance.assignCoupon(programType: 'profiling', callCDSAPI: callCDSAPI, achievementType: 'add_measurments', useCase: "usecase2").then(
            (value) {
          if (value !=null && value.assignedCoupons.isNotEmpty) {
            Future.delayed(Duration(milliseconds: 800), () {
              navigateToScreen(
                navigatorKey.currentContext ?? context,
                CongratulationOfferScreen(
                  assignedCoupons: value.assignedCoupons,
                  customerUserId: customerUserID,
                  trainerId: trainerID,
                  callCDSApi: callCDSAPI,
                  onCancel: () {
                    navigateToPreviousScreen(context);
                  },
                ),
              );
            });
          }
        },
      );
      await fetchCustomerMeasurementGraph(customerUserID, context);
      final homeScreenViewModel = Provider.of<HomeScreenViewModel>(navigatorKey.currentContext ?? context, listen: false);
      homeScreenViewModel.updateCurrentWeightInKg(weight);
      setDetailsLoading(false);
    }
    else {
      setDetailsLoading(false);
      if(context.mounted) Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
    }
  }

  Future<void>selectDate(BuildContext context) async
  {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2050),
    );
    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
      textControllerDate.text = DateFormat("dd/MM/yyyy").format(selectedDate);
      notifyListeners();
    }
  }

  void chooseImage(int code, BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    XFile? selectedImage = await picker.pickImage(source: ImageSource.gallery);
    if (selectedImage != null) {
      List<String> validateFile = [];
      String extension;
      if (selectedImage.name.isNotEmpty && selectedImage.name.contains(".")) {
        validateFile = selectedImage.name.split(".");
        extension = validateFile[validateFile.length - 1];
        if (extension.isNotEmpty) {
          if (extension.toLowerCase() == "png" ||
              extension.toLowerCase() == "jpeg" ||
              extension.toLowerCase() == "jpg" ||
              extension.toLowerCase() == "bmp") {
            Uint8List originalBytes = await selectedImage.readAsBytes();
            Uint8List? compressedBytes = await FlutterImageCompress.compressWithList(
              originalBytes,
              quality: 40,
              format: CompressFormat.png,
            );
            XFile newFile = XFile.fromData(compressedBytes);

            if (code == 1) {
              mySelectedImageBytesOne = compressedBytes;
              mySelectedImageExtensionOne = "png";
              mySelectedImageFileOne = newFile;
              try {
                base64ImageOne = base64Encode(mySelectedImageBytesOne!);
              } catch (e) {
                if (context.mounted) Utils().showErrorMessage(context, "Oops!..Error", e.toString());
              }
            } else if (code == 2) {
              mySelectedImageBytesTwo = compressedBytes;
              mySelectedImageExtensionTwo = "png";
              mySelectedImageFileTwo = newFile;
              try {
                base64ImageTwo = base64Encode(mySelectedImageBytesTwo!);
              } catch (e) {
                if (context.mounted) Utils().showErrorMessage(context, "Oops!..Error", e.toString());
              }
            } else if (code == 3) {
              mySelectedImageBytesThree = compressedBytes;
              mySelectedImageExtensionThree = "png";
              mySelectedImageFileThree = newFile;
              try {
                base64ImageThree = base64Encode(mySelectedImageBytesThree!);
              } catch (e) {
                if (context.mounted) Utils().showErrorMessage(context, "Oops!..Error", e.toString());
              }
            }
            notifyListeners();
          } else {
            if (context.mounted) Utils().showErrorMessage(context, "Oops!..Error", "You must select only Png, Jpeg images only");
          }
        }
      }
    }
  }

  Future handleHeightChange(int? newValue) async{
    mujjafarLog("RADIO IS CHANGED TO FEET & INCHES");
    groupValueHeight = newValue!;
    defaultHeightUnit = "FEET & INCHES";
    double cm = 0.0, stepOne = 0.0, stepTwo = 0.0, stepThree = 0.0;
    if(textHeightInCMController.text.isNotEmpty && isNumeric(textHeightInCMController.text))
    {
      cm = double.parse(textHeightInCMController.text);
    }
    if(cm > 1)
    {
      stepOne = cm / 2.54;
      stepTwo = (stepOne / 12).floorToDouble();
      stepThree = stepOne - (12 * stepTwo);
      textHeightInFeetController.text = stepTwo.toStringAsFixed(2);
      textHeightInInchesController.text = stepThree.toStringAsFixed(2);
      textHeightInCMController.text = "0.00";
    }
    notifyListeners();
  }

  Future handleHeightChangeInCM(int? newValue) async{
    mujjafarLog("RADIO IS CHANGED TO CM FUNCTION");
    groupValueHeight = newValue!;
    defaultHeightUnit = "CM";
    double feet = 0.0, inches = 0.0;
    if(textHeightInFeetController.text.isNotEmpty && isNumeric(textHeightInFeetController.text))
    {
      feet = double.parse(textHeightInFeetController.text);
    }
    if(textHeightInInchesController.text.isNotEmpty && isNumeric(textHeightInInchesController.text))
    {
      inches = double.parse(textHeightInInchesController.text);
    }
    textHeightInCMController.text = ((feet * 30.48) + (inches * 2.54)).toStringAsFixed(2);
    textHeightInFeetController.text = "";
    textHeightInInchesController.text = "";

    notifyListeners();
  }

  void handleWeightChangeInKG(int? newValue) {
    mujjafarLog("RADIO IS CHANGED TO KG FUNCTION");
    groupValueWeight = newValue!;
    defaultWeightUnit = "KG";

    double lbs = 0.0;
    if(textWeightInLBSController.text.isNotEmpty && isNumeric(textWeightInLBSController.text))
    {
      lbs = double.parse(textWeightInLBSController.text);
    }
    if(lbs > 1)
    {
      textWeightInKGController.text = (lbs / 2.205).toStringAsFixed(2);
      textWeightInLBSController.text = "";
    }
    notifyListeners();
  }

  Future handleWeightChangeInLBS(int? newValue) async{
    mujjafarLog("RADIO IS CHANGED TO LBS FUNCTION");
    groupValueWeight = newValue!;
    defaultWeightUnit = "LBS";

    double kg = 0.0;
    if(textWeightInKGController.text.isNotEmpty && isNumeric(textWeightInKGController.text))
    {
      kg = double.parse(textWeightInKGController.text);
      mujjafarLog("kg: textWeightInKGController: ${textWeightInKGController.text}");
    }
    if(kg > 1)
    {
      textWeightInLBSController.text = (kg * 2.205).toStringAsFixed(2);
      mujjafarLog("textWeightInLBSController: ${textWeightInKGController.text}");
      textWeightInKGController.text = "";
    }
    notifyListeners();
  }

  bool isNumeric(String value)
  {
    if (value.isEmpty)
    {
      return false;
    }
    return double.tryParse(value) != null;
  }

  Future handleAdditionalFieldsChangeInCM(int? newValue, {bool notify = true}) async {
    groupValueAdditionalFields = newValue!;
    defaultAdditionalUnit = "CM";

    for (int i = 0; i < textEditingControllerAdditionalList.length; i++) {
      if (textEditingControllerAdditionalList[i].text.isNotEmpty) {
        textEditingControllerAdditionalList[i].text =
            (double.parse(textEditingControllerAdditionalList[i].text) * 2.54).toStringAsFixed(2);
      }
    }
    if(notify) {
      notifyListeners();
    }
  }

  Future handleAdditionalFieldsChangeInInches(int? newValue)  async{
    groupValueAdditionalFields = newValue!;
    defaultAdditionalUnit = "INCHES";

    for (int i = 0; i < textEditingControllerAdditionalList.length; i++) {
      if (textEditingControllerAdditionalList[i].text.isNotEmpty) {
        textEditingControllerAdditionalList[i].text =
            (double.parse(textEditingControllerAdditionalList[i].text) / 2.54).toStringAsFixed(2);
      }
    }
    notifyListeners();
  }

  //   ------------------------------ Updating Measurement Details Section Start----------------------------------

  String clientMeasurementsToJson(ClientMeasurements data) => json.encode(data.toJson());
  Future updateMeasurementForm({required BuildContext context, required String measurementId, required clientMeasurements}) async {
    setLoading(true);
    textControllerDate.text = DateFormat("dd/MM/yyyy").format(selectedDate);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().measurementForm,
      params: {
        "MeasurementId": measurementId,
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      final measurementFormModels = measurementFormModelFromJson(jsonResponse.data!);
      measurementFormModel = measurementFormModels;
      trainerFirstName = await retrieveStringFromSharedPreferences("CUSTOMER_FIRST_NAME");
      trainerLastName = await retrieveStringFromSharedPreferences("CUSTOMER_LAST_NAME");
      await updateMeasurementDetails(clientMeasurements);
    }
    else {
      setLoading(false);
      if(context.mounted) Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
    }
  }

  Future updateMeasurementDetails(clientMeasurements) async{
    setLoading(true);
    await resetValues();
    TextEditingController dummyController = TextEditingController();
    for(int i = 0; i <measurementFormModel!.measurementForm!.length; i++)
    {
      if(measurementFormModel!.measurementForm![i].isAdditionalInfo!.compareTo("0") == 0) {
        textEditingControllerNormalList.add(TextEditingController());
        normalList.add(measurementFormModel!.measurementForm![i]);
        dummyController = textEditingControllerNormalList[counterNormal];
        counterNormal++;
      }
      else if(measurementFormModel!.measurementForm![i].isAdditionalInfo!.compareTo("1") == 0) {
        textEditingControllerAdditionalList.add(TextEditingController());
        additionalList.add(measurementFormModel!.measurementForm![i]);
        dummyController = textEditingControllerAdditionalList[counterAdditional];
        counterAdditional++;
      }
      dataMap[measurementFormModel!.measurementForm![i].aPIParamName!] = dummyController;
    }
    textControllerDate.text = clientMeasurements.recordDate!;
    textDeviationNoteController.text = clientMeasurements.deviationNote!;
    textHeightInFeetController.text = clientMeasurements.heightFeet!;
    textHeightInInchesController.text = clientMeasurements.heightInch!;
    textWeightInKGController.text = clientMeasurements.weightKG!;
    String json = clientMeasurementsToJson(clientMeasurements);
    Map myEditMap = jsonDecode(json);
    if(clientMeasurements.measureUnit!.compareTo("CM") == 0) {
      groupValueAdditionalFields = 0;
      defaultAdditionalUnit = "CM";
      notifyListeners();
    }
    if(clientMeasurements.measureUnit!.compareTo("INCHES") == 0)
    {
      groupValueAdditionalFields = 1;
      defaultAdditionalUnit = "INCHES";
      notifyListeners();
    }
    myEditMap.forEach((key, value)
    {
      mujjafarLog("KEY : $key");
      mujjafarLog("VALUE : $value");
      if(dataMap.containsKey(key.toString()))
      {
        dataMap[key.toString()]!.text = value.toString();
      }
    });
    setLoading(false);
  }

  Future addUpdatedMeasurements({required String customerUserId,required String trainerId, required String measurementId,required BuildContext context}) async {
    setDetailsLoading(true);
    groupValueHeight = 0;
    groupValueWeight = 0;
    notifyListeners();
    String weight= "";
    double lbs = 0.0;
    if(textWeightInKGController.text.isNotEmpty) {
      weight = textWeightInKGController.text;
    }
    else if(textWeightInLBSController.text.isNotEmpty && isNumeric(textWeightInLBSController.text)) {
      try {
        lbs = double.parse(textWeightInLBSController.text);
        weight = (lbs / 2.205).toStringAsFixed(2);
      }
      catch (e) {
        weight = "";
      }
    } else {
      weight= "";
    }
    String heightFt= "";
    String heightInch= "";
    double heightCM = 0.0; //2
    if(textHeightInFeetController.text.isNotEmpty ) {
      heightFt = textHeightInFeetController.text;
      heightInch = textHeightInInchesController.text;
    }
    else if(textHeightInCMController.text.isNotEmpty && isNumeric(textHeightInCMController.text)) {
      try {
        heightCM = double.parse(textHeightInCMController.text);
        double  stepOne = 0.0, stepTwo = 0.0, stepThree = 0.0;
        stepOne = heightCM / 2.54;
        stepTwo = (stepOne / 12).floorToDouble();
        stepThree = stepOne - (12 * stepTwo);
        heightFt = stepTwo.toStringAsFixed(2);
        heightInch = stepThree.toStringAsFixed(2);
      } catch (e) {
        heightFt = "";
        heightInch= "";
      }
    } else {
      heightFt= "";
      heightInch= "";
    }
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().addMeasurements,
      params:
      {
        "CustomerUserId": customerUserId,
        "TrainerId": trainerId,
        "MeasurementId": measurementId,
        "TaskId": "",
        "WeightKG": weight.contains("--") ? "" : weight,
        "RecordDate": textControllerDate.text,
        "TimeStamp": DateTime.now().millisecondsSinceEpoch,
        "HeightFeet": heightFt,
        "HeightInch": heightInch,
        "HeartRate": dataMap.containsKey("HeartRate") ? dataMap["HeartRate"]!.text.isNotEmpty ? dataMap["HeartRate"]!.text : "" : "",
        "BodyFat": dataMap.containsKey("BodyFat") ? dataMap["BodyFat"]!.text.isNotEmpty ? dataMap["BodyFat"]!.text : "" : "",
        "BloodPressure": dataMap.containsKey("BloodPressure") ? dataMap["BloodPressure"]!.text.isNotEmpty ? dataMap["BloodPressure"]!.text : "" : "",
        "Bust": dataMap.containsKey("Bust") ? dataMap["Bust"]!.text.isNotEmpty ? dataMap["Bust"]!.text : "" : "",
        "Chest": dataMap.containsKey("Chest") ? dataMap["Chest"]!.text.isNotEmpty ? dataMap["Chest"]!.text : "" : "",
        "Waist": dataMap.containsKey("Waist") ? dataMap["Waist"]!.text.isNotEmpty ? dataMap["Waist"]!.text : "" : "",
        "Hips": dataMap.containsKey("Hips") ? dataMap["Hips"]!.text.isNotEmpty ? dataMap["Hips"]!.text : "" : "",
        "Midway": dataMap.containsKey("Midway") ? dataMap["Midway"]!.text.isNotEmpty ? dataMap["Midway"]!.text : "" : "",
        "Thighs": dataMap.containsKey("Thighs") ? dataMap["Thighs"]!.text.isNotEmpty ? dataMap["Thighs"]!.text : "" : "",
        "Knees": dataMap.containsKey("Knees") ? dataMap["Knees"]!.text.isNotEmpty ? dataMap["Knees"]!.text : "" : "",
        "Calves": dataMap.containsKey("Calves") ? dataMap["Calves"]!.text.isNotEmpty ? dataMap["Calves"]!.text : "" : "",
        "UpperArm": dataMap.containsKey("UpperArm") ? dataMap["UpperArm"]!.text.isNotEmpty ? dataMap["UpperArm"]!.text : "" : "",
        "Forearm": dataMap.containsKey("Forearm") ? dataMap["Forearm"]!.text.isNotEmpty ? dataMap["Forearm"]!.text : "" : "",
        "Neck": dataMap.containsKey("Neck") ? dataMap["Neck"]!.text.isNotEmpty ? dataMap["Neck"]!.text : "" : "",
        "Shoulder": dataMap.containsKey("Shoulder") ? dataMap["Shoulder"]!.text.isNotEmpty ? dataMap["Shoulder"]!.text : "" : "",
        "Wrist": dataMap.containsKey("Wrist") ? dataMap["Wrist"]!.text.isNotEmpty ? dataMap["Wrist"]!.text : "" : "",
        "UpperAbdomen": dataMap.containsKey("UpperAbdomen") ? dataMap["UpperAbdomen"]!.text.isNotEmpty ? dataMap["UpperAbdomen"]!.text : "" : "",
        "LowerAbdomen": dataMap.containsKey("LowerAbdomen") ? dataMap["LowerAbdomen"]!.text.isNotEmpty ? dataMap["LowerAbdomen"]!.text : "" : "",
        "BMI": dataMap.containsKey("BMI") ? dataMap["BMI"]!.text.isNotEmpty ? dataMap["BMI"]!.text : "" : "",
        "BMR": dataMap.containsKey("BMR") ? dataMap["BMR"]!.text.isNotEmpty ? dataMap["BMR"]!.text : "" : "",
        "VisceralFat": dataMap.containsKey("VisceralFat") ? dataMap["VisceralFat"]!.text.isNotEmpty ? dataMap["VisceralFat"]!.text : "" : "",
        "SubCutaneousFat": dataMap.containsKey("SubCutaneousFat") ? dataMap["SubCutaneousFat"]!.text.isNotEmpty ? dataMap["SubCutaneousFat"]!.text : "" : "",
        "BodyMetabolic": dataMap.containsKey("BodyMetabolicAge") ? dataMap["BodyMetabolicAge"]!.text.isNotEmpty ? dataMap["BodyMetabolicAge"]!.text : "" : "",
        "MuscleMass": dataMap.containsKey("MuscleMass") ? dataMap["MuscleMass"]!.text.isNotEmpty ? dataMap["MuscleMass"]!.text : "" : "",
        "CreatedBy": "${trainerFirstName!} ${trainerLastName!}",
        "MeasureUnit": defaultAdditionalUnit,
        "WeeklyImage": base64ImageOne!=null ? base64ImageOne!.isNotEmpty ? base64ImageOne : "" : "",
        "Extension": mySelectedImageExtensionOne!=null ? mySelectedImageExtensionOne!.isNotEmpty ? mySelectedImageExtensionOne : "" : "",
        "DeviationNote": textDeviationNoteController.text,
        "1KPR": dataMap.containsKey("1KPR") ? dataMap["1KPR"]!.text.isNotEmpty ? dataMap["1KPR"]!.text : "" : "",
        "3KPR": dataMap.containsKey("3KPR") ? dataMap["3KPR"]!.text.isNotEmpty ? dataMap["3KPR"]!.text : "" : "",
        "5KPR": dataMap.containsKey("5KPR") ? dataMap["5KPR"]!.text.isNotEmpty ? dataMap["5KPR"]!.text : "" : "",
        "10KPR": dataMap.containsKey("10KPR") ? dataMap["10KPR"]!.text.isNotEmpty ? dataMap["10KPR"]!.text : "" : "",
        "ImageTwo": base64ImageTwo!=null ? base64ImageTwo!.isNotEmpty ? base64ImageTwo : "" : "",
        "ImageTwoExtension": mySelectedImageExtensionTwo!=null ? mySelectedImageExtensionTwo!.isNotEmpty ? mySelectedImageExtensionTwo : "" : "",
        "ImageThree": base64ImageThree!=null ? base64ImageThree!.isNotEmpty ? base64ImageThree : "" : "",
        "ImageThreeExtension": mySelectedImageExtensionThree!=null ? mySelectedImageExtensionThree!.isNotEmpty ? mySelectedImageExtensionThree : "" : "",
        "ExcessWeight": dataMap.containsKey("ExcessWeight") ? dataMap["ExcessWeight"]!.text.isNotEmpty ? dataMap["ExcessWeight"]!.text : "" : "",
        "UpperMeasurement": dataMap.containsKey("UpperMeasurement") ? dataMap["UpperMeasurement"]!.text.isNotEmpty ? dataMap["UpperMeasurement"]!.text : "" : "",
        "MiddleMeasurement": dataMap.containsKey("MiddleMeasurement") ? dataMap["MiddleMeasurement"]!.text.isNotEmpty ? dataMap["MiddleMeasurement"]!.text : "" : "",
        "LowerMeasurement": dataMap.containsKey("LowerMeasurement") ? dataMap["LowerMeasurement"]!.text.isNotEmpty ? dataMap["LowerMeasurement"]!.text : "" : "",
        "WeightLoss": dataMap.containsKey("WeightLoss") ? dataMap["WeightLoss"]!.text.isNotEmpty ? dataMap["WeightLoss"]!.text : "" : "",
        "CmsLoss": dataMap.containsKey("CmsLoss") ? dataMap["CmsLoss"]!.text.isNotEmpty ? dataMap["CmsLoss"]!.text : "" : "",
        "AnkleLeft": dataMap.containsKey("AnkleLeft") ? dataMap["AnkleLeft"]!.text.isNotEmpty ? dataMap["AnkleLeft"]!.text : "" : "",
        "AnkleRight": dataMap.containsKey("AnkleRight") ? dataMap["AnkleRight"]!.text.isNotEmpty ? dataMap["AnkleRight"]!.text : "" : "",
        "ThighLeft": dataMap.containsKey("ThighLeft") ? dataMap["ThighLeft"]!.text.isNotEmpty ? dataMap["ThighLeft"]!.text : "" : "",
        "ThighRight": dataMap.containsKey("ThighRight") ? dataMap["ThighRight"]!.text.isNotEmpty ? dataMap["ThighRight"]!.text : "" : "",
        "KneeLeft": dataMap.containsKey("KneeLeft") ? dataMap["KneeLeft"]!.text.isNotEmpty ? dataMap["KneeLeft"]!.text : "" : "",
        "KneeRight": dataMap.containsKey("KneeRight") ? dataMap["KneeRight"]!.text.isNotEmpty ? dataMap["KneeRight"]!.text : "" : "",
        "CalfLeft": dataMap.containsKey("CalfLeft") ? dataMap["CalfLeft"]!.text.isNotEmpty ? dataMap["CalfLeft"]!.text : "" : "",
        "CalfRight": dataMap.containsKey("CalfRight") ? dataMap["CalfRight"]!.text.isNotEmpty ? dataMap["CalfRight"]!.text : "" : "",
        "WristLeft": dataMap.containsKey("WristLeft") ? dataMap["WristLeft"]!.text.isNotEmpty ? dataMap["WristLeft"]!.text : "" : "",
        "WristRight":dataMap.containsKey("WristRight") ? dataMap["WristRight"]!.text.isNotEmpty ? dataMap["WristRight"]!.text : "" : "",
        "FBS":dataMap.containsKey("FBS") ? dataMap["FBS"]!.text.isNotEmpty ? dataMap["FBS"]!.text : "" : "",
        "PPBS1":dataMap.containsKey("PPBS1") ? dataMap["PPBS1"]!.text.isNotEmpty ? dataMap["PPBS1"]!.text : "" : "",
        "FOOD_PPBS1":dataMap.containsKey("FOOD_PPBS1") ? dataMap["FOOD_PPBS1"]!.text.isNotEmpty ? dataMap["FOOD_PPBS1"]!.text : "" : "",
        "FOOD_PPBS2":dataMap.containsKey("FOOD_PPBS2") ? dataMap["FOOD_PPBS2"]!.text.isNotEmpty ? dataMap["FOOD_PPBS2"]!.text : "" : "",
        "FOOD_PPBS3":dataMap.containsKey("FOOD_PPBS3") ? dataMap["FOOD_PPBS3"]!.text.isNotEmpty ? dataMap["FOOD_PPBS3"]!.text : "" : "",
        "PPBS2":dataMap.containsKey("PPBS2") ? dataMap["PPBS2"]!.text.isNotEmpty ? dataMap["PPBS2"]!.text : "" : "",
        "PPBS3":dataMap.containsKey("PPBS3") ? dataMap["PPBS3"]!.text.isNotEmpty ? dataMap["PPBS3"]!.text : "" : "",
        "RBS1":dataMap.containsKey("RBS1") ? dataMap["RBS1"]!.text.isNotEmpty ? dataMap["RBS1"]!.text : "" : "",
        "RBS2":dataMap.containsKey("RBS2") ? dataMap["RBS2"]!.text.isNotEmpty ? dataMap["RBS2"]!.text : "" : "",
      },
    );
    if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0)
    {
      if(context.mounted) Utils().showSuccessMessage(context, AppString.message, AppString.measurementUpdated);
      if(context.mounted) Navigator.of(context).pop();
      setDetailsLoading(false);
    }
    else
    {
      setDetailsLoading(false);
      if(context.mounted) Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
    }
  }

  //   ------------------------------ Updating Measurement Details Section End----------------------------------

  resetValues() {
    textEditingControllerNormalList =[];
    normalList = [];
    additionalList = [];
    textEditingControllerNormalList = [];
    textEditingControllerAdditionalList = [];
    textEditingControllerListCounter = 0;
    checkedBoxListCounter = 0;
    mySelectedImageFileOne = null;
    mySelectedImageFileTwo = null;
    mySelectedImageFileThree = null;
    mySelectedImageExtensionOne = null;
    mySelectedImageExtensionTwo = null;
    mySelectedImageExtensionThree = null;
    base64ImageOne = null;
    base64ImageTwo = null;
    base64ImageThree = null;
    textDeviationNoteController.clear();
    textHeightInFeetController.clear();
    textHeightInInchesController.clear();
    textHeightInCMController.clear();
    textWeightInKGController.clear();
    textWeightInLBSController.clear();
    groupValueAdditionalFields = 0;
    groupValueHeight = 0;
    groupValueWeight = 0;
    dataMap = {};
    counterNormal = 0;
    counterAdditional = 0;
  }
}
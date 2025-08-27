import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/dashboard/my_profile/question.dart';
import 'package:strong_kiddo/network/cache_manager.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

import '../../../model/api_response_model.dart';
import '../../../model/dashboard/my_profile/bleed_fit_customer_profile.dart';
import '../../../model/dashboard/my_profile/fitness_goal_level.dart';
import '../../../model/dashboard/new_workout/filter.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/data_persistence.dart';
import '../../../utils/utils.dart';
import '../../../view/dashboard/new_workout/widgets/confirmation_pop_up.dart';

class FitnessFormViewModel extends ChangeNotifier {
  FitnessGoalLevel? fitnessGoalLevel;
  BleedFitCustomerProfile? bleedFitCustomerProfile;
  WorkoutGoals? selectedWorkoutGoals;
  WorkoutLevels? selectedWorkoutLevels;
  List<String> customerName = [];
  DateTime selectedDate = DateTime.now();

  bool _loading = true;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  String _selectedFitnessGoal = "Select Fitness Goal";
  String get selectedFitnessGoal => _selectedFitnessGoal;
  setFitnessGoal(String newValue) {
    _selectedFitnessGoal = newValue;
    notifyListeners();
  }

  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController waistController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  TextEditingController fitnessGoalController = TextEditingController();
  TextEditingController fitnessLevelController = TextEditingController();
  TextEditingController dietDetailsController = TextEditingController();
  TextEditingController exerciseRoutineController = TextEditingController();
  TextEditingController takingAnyDrugPrescriptionsController = TextEditingController();
  TextEditingController pARQHeartConditionController = TextEditingController();
  TextEditingController pARQAnyMedicineController = TextEditingController();
  TextEditingController pARQAnySurgeryController = TextEditingController();
  TextEditingController pARQAnyPreExistingInjuryController = TextEditingController();
  TextEditingController pARQOtherReasonPhysicalActivityController = TextEditingController();

  bool checkedValuePhysicalActivityPain = false;
  bool checkedValueNonPhysicalActivityPain = false;
  bool checkedValueAnyDizziness = false;
  bool checkedValueAnyJointProblem = false;
  bool checkedValueDoctorPrescriptionForBP = false;
  bool checkedValueSmoking = false;
  bool checkedValueAlcohol = false;

  var fitnessGoalDropDownList = <Filter>[];
  var fitnessLevelDropDownList = <Filter>[];

  Filter? fitnessGoalDropDown;
  Filter? fitnessLevelDropDown;

  void selectFitnessGoalDropDown(Filter? newValue) {
    if (newValue == null || fitnessGoalDropDown == newValue) return;
    fitnessGoalDropDown = newValue;
    notifyListeners();
  }

  void selectFitnessLevelDropDown(Filter? newValue) {
    if (newValue == null || fitnessLevelDropDown == newValue) return;
    fitnessLevelDropDown = newValue;
    notifyListeners();
  }

  bool isCustomFormAvailable = false;

  setIsCustomFormAvailable(bool value) {
    isCustomFormAvailable = value;
    notifyListeners();
  }

  void update() {
    notifyListeners();
  }

  Future getFitnessForm({required String customerUserId, required BuildContext context}) async {
    final data = await retrieveStringFromSharedPreferences('IsCustomFormAvailable');
    setIsCustomFormAvailable(data == "1");
    mujjafarLog("IsCustomFormAvailable:::$data");
    mujjafarLog("IsCustomFormAvailable:::$isCustomFormAvailable");
    if (isCustomFormAvailable) {
      getCustomForm(customerUserId: customerUserId, context: context);
    } else {
      fetchBleedFitCustomerProfileForm(customerUserId: customerUserId, context: context);
    }
  }

  Future fetchBleedFitCustomerProfileForm({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().bleedFitCustomerProfile,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final bleedFitCustomerProfileModel = bleedFitCustomerProfileFromJson(jsonResponse.data!);
        bleedFitCustomerProfile = bleedFitCustomerProfileModel;
        setLoading(false);
        notifyListeners();
        await fetchFitnessGoalLevel(customerUserId, context);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
    }
  }

  List<Question> questionList = [];

  Future getCustomForm({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().getCustomForm,
        params: {
          "CustomerUserId": customerUserId,
          "RecordDate": DateFormat("yyyy-MM-dd").format(DateTime.now()),
          "FormType": "FITNESS",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        setLoading(false);
        final data = jsonDecode(jsonResponse.data!);
        final response = List<Question>.from(data["QuestionList"].map((e) => Question.fromJson(e)));
        questionList.clear();
        questionList.addAll(response);
        questionList.forEach((e) {
          e.setValues();
        });
        debugPrint("getCustomForm===>${questionList.length}");
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e,s) {
      debugPrint("getCustomForm===>$e $s");
      setLoading(false);
    }
  }

  Future fetchFitnessGoalLevel(String customerUserId, BuildContext context) async {
    ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(path: ApiConstants().fitnessGoalLevels, params: {"CustomerUserId": customerUserId}, cacheForTime: 12);
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      final fitnessGoalLevelModel = fitnessGoalLevelFromJson(jsonResponse.data!);
      fitnessGoalLevel = fitnessGoalLevelModel;
      fitnessGoalDropDownList.clear();
      fitnessLevelDropDownList.clear();
      fitnessGoalLevel?.workoutGoals?.forEach((element) {
        fitnessGoalDropDownList.add(Filter(name: element.workoutGoalName ?? '', value: element.workoutGoalId ?? ''));
        notifyListeners();
      });
      fitnessGoalLevel?.workoutLevels?.forEach((element) {
        fitnessLevelDropDownList.add(Filter(name: element.workoutLevelName ?? '', value: element.workoutLevelId ?? ''));
        notifyListeners();
      });
      setLoading(false);
      initializeData();
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  DateTime? selectedDOB;

  void selectDOB(BuildContext context) async {
    final dob = await showDatePicker(context: context, firstDate: DateTime(1950), lastDate: DateTime.now(), locale: navigatorKey.currentContext?.locale);
    if (dob != null) {
      selectedDOB = dob;
      dateOfBirthController.text = DateFormat("dd/MM/yyyy").format(dob);
    }
    notifyListeners();
  }

  Future initializeData() async {
    if (bleedFitCustomerProfile == null) {
      return;
    }
    fullNameController.text = "${bleedFitCustomerProfile!.customerFirstName!} ${bleedFitCustomerProfile!.customerLastName!}";
    fullNameController.text = fullNameController.text.split(' ').toSet().toList().join(' ');
    dateOfBirthController.text = bleedFitCustomerProfile!.customerDOB!;
    if (bleedFitCustomerProfile!.customerDOB != null && bleedFitCustomerProfile!.customerDOB!.isNotEmpty) {
      selectedDOB = DateFormat("dd/MM/yyyy").parse(bleedFitCustomerProfile!.customerDOB!);
    }
    emailController.text = bleedFitCustomerProfile!.customerEmail!;
    waistController.text = bleedFitCustomerProfile!.customerWaist!;
    fitnessGoalController.text = bleedFitCustomerProfile!.customerGoal!;
    fitnessLevelController.text = bleedFitCustomerProfile!.customerLevel!;

    final h = double.tryParse(bleedFitCustomerProfile!.customerHeight?.replaceAll(',', '') ?? '') ?? 0.0;
    final height = (h * 30.48).roundToDouble().toStringAsFixed(2);
    heightController.text = height;
    final weight = double.tryParse(bleedFitCustomerProfile!.customerWeightKg?.replaceAll(',', '') ?? '')?.toStringAsFixed(2) ?? '0.0';
    weightController.text = weight;
    dietDetailsController.text = bleedFitCustomerProfile!.dietDetails!;
    exerciseRoutineController.text = bleedFitCustomerProfile!.exerciseRoutine!;
    takingAnyDrugPrescriptionsController.text = bleedFitCustomerProfile!.takingAnyDrugPrescriptions!;
    pARQHeartConditionController.text = bleedFitCustomerProfile!.heartCondition!;
    pARQOtherReasonPhysicalActivityController.text = bleedFitCustomerProfile!.otherReasonPhysicalActivity!;
    pARQAnyMedicineController.text = bleedFitCustomerProfile!.anyMedicine!;
    pARQAnySurgeryController.text = bleedFitCustomerProfile!.anySurgery!;
    pARQAnyPreExistingInjuryController.text = bleedFitCustomerProfile!.anyPreExisitingInjury!;

    checkedValuePhysicalActivityPain = bleedFitCustomerProfile!.physicalActivityPain!.compareTo("1") == 0 ? true : false;
    checkedValueNonPhysicalActivityPain = bleedFitCustomerProfile!.nonPhysicalActivityPain!.compareTo("1") == 0 ? true : false;
    checkedValueAnyDizziness = bleedFitCustomerProfile!.anyDizziness!.compareTo("1") == 0 ? true : false;
    checkedValueAnyJointProblem = bleedFitCustomerProfile!.anyJointProblem!.compareTo("1") == 0 ? true : false;
    checkedValueDoctorPrescriptionForBP = bleedFitCustomerProfile!.doctorPrescritionForBP!.compareTo("1") == 0 ? true : false;
    checkedValueSmoking = bleedFitCustomerProfile!.smoking!.compareTo("1") == 0 ? true : false;
    checkedValueAlcohol = bleedFitCustomerProfile!.alcohol!.compareTo("1") == 0 ? true : false;

    try {
      fitnessGoalDropDown = fitnessGoalDropDownList.firstWhereOrNull(
        (e) => e.name.toLowerCase() == bleedFitCustomerProfile?.customerGoal?.toLowerCase(),
      );
      fitnessLevelDropDown = fitnessLevelDropDownList.firstWhereOrNull(
        (e) => e.name.toLowerCase() == bleedFitCustomerProfile?.customerLevel?.toLowerCase(),
      );
    } catch (e) {
      fitnessGoalDropDown = null;
      fitnessLevelDropDown = null;
    }
  }

  Future submitFitnessFormDetails({required String taskId, required String challengeId, required BuildContext context, required String customerUserId}) async {
    if (fullNameController.text.isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterFullName, color: Colors.amber);
      return;
    } else if (emailController.text.isNotEmpty && !Utils.isValidEmail(emailController.text)) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterEmail, color: Colors.amber);
      return;
    } else if (weightController.text.isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterWeightMsg, color: Colors.amber);
      return;
    } else if (heightController.text.isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, "${AppString.enter} ${AppString.heightInCm} ", color: Colors.amber);
      return;
    } else if (selectedDOB == null) {
      Utils().showErrorMessage(context, AppString.warning, "${AppString.select} ${AppString.birthDate} ", color: Colors.amber);
      return;
    } else if (waistController.text.isEmpty || waistController.text == '0') {
      Utils().showErrorMessage(context, AppString.warning, "${AppString.enter} ${AppString.waistInCm} ", color: Colors.amber);
      return;
    } else if (fitnessLevelDropDown == null || fitnessGoalDropDown == null) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectFitnessGoalAndLevel, color: Colors.amber);
      return;
    } else if (fullNameController.text.trim().contains(" ")) {
      customerName = fullNameController.text.trim().split(" ");
      if (customerName.length > 2) {
        Utils().showErrorMessage(context, AppString.warning, AppString.invalidCustomerNameSpaces, color: Colors.amber);
        return;
      }
      if (RegExp(r'[0-9]').hasMatch(fullNameController.text)) {
        Utils().showErrorMessage(context, AppString.warning, AppString.invalidCustomerNameNumbers, color: Colors.amber);
        return;
      }
    }
    updateBleedFitCustomerProfile(taskId: taskId, challengeId: challengeId, context: context, customerUserId: customerUserId);
  }

  Future updateBleedFitCustomerProfile({required String taskId, required String challengeId, required BuildContext context, required String customerUserId}) async {
    String height = '';
    try {
      var text = double.tryParse(heightController.text) ?? 0.0;
      height = (text / 30.48).toStringAsFixed(2);
    } catch (_) {}

    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().addCustomerBleedFitInformationForm,
      params: {
        "TaskId": taskId,
        "ChallengeId": challengeId,
        "CustomerUserId": customerUserId,
        "CustomerFirstName": (customerName.isNotEmpty && customerName.length == 2) ? customerName[0] : fullNameController.text,
        "CustomerLastName": (customerName.isNotEmpty && customerName.length == 2) ? customerName[1] : "",
        "CustomerDOB": dateOfBirthController.text,
        "CustomerEmail": emailController.text,
        "CustomerWeight": weightController.text,
        "CustomerHeight": height,
        "CustomerWaist": waistController.text,
        "CustomerGoal": fitnessGoalDropDown != null ? fitnessGoalDropDown!.value : "", //TODO
        "CustomerLevel": fitnessLevelDropDown != null ? fitnessLevelDropDown!.name : "", //TODO
        "DietDetails": dietDetailsController.text,
        "ExerciseRoutine": exerciseRoutineController.text,
        "TakingAnyDrugPrescriptions": takingAnyDrugPrescriptionsController.text,
        "HeartCondition": pARQHeartConditionController.text,
        "PhysicalActivityPain": checkedValuePhysicalActivityPain ? "1" : "0",
        "NonPhysicalActivityPain": checkedValueNonPhysicalActivityPain ? "1" : "0",
        "AnyDizziness": checkedValueAnyDizziness ? "1" : "0",
        "AnyJointProblem": checkedValueAnyJointProblem ? "1" : "0",
        "DoctorPrescritionForBP": checkedValueDoctorPrescriptionForBP ? "1" : "0",
        "OtherReasonPhysicalActivity": pARQOtherReasonPhysicalActivityController.text,
        "Smoking": checkedValueSmoking ? "1" : "0",
        "Alcohol": checkedValueAlcohol ? "1" : "0",
        "AnyMedicine": pARQAnyMedicineController.text,
        "AnySurgery": pARQAnySurgeryController.text,
        "Pregnancy": "",
        "AnyPreExisitingInjury": pARQAnyPreExistingInjuryController.text,
      },
    );
    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      if (context.mounted) Utils().showSuccessMessage(context, "Success", jsonResponse.message!);
      if (context.mounted) Navigator.pop(context, 'stored');
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
    }
  }

  Future submitCustomFitnessForm({required BuildContext context, required String customerUserId, required String trainedId}) async {
    try {
      questionList.forEach((element) {
        if (element.required) {
          switch (element.type) {
            case 'TEXT':
              element.isValidate = element.controller.text.isNotEmpty;
              mujjafarLog("TEXT====>${element.controller.text}");
              break;
            case 'SINGLE_SELECT':
              final b = element.selectedOption != null;
              mujjafarLog("SINGLE_SELECT====>${element.selectedOption?.optionValue}");
              element.isValidate = b;
              break;
            case 'MULTI_SELECT':
              element.isValidate = element.options.firstWhereOrNull((e) => e.isSelected) != null;
              mujjafarLog("MULTI_SELECT====>${element.options.firstWhereOrNull((e) => e.isSelected)?.optionLabel}");
              break;
          }
        } else {
          element.isValidate = true;
        }
      });

      bool isValidate = questionList.every((element) => element.isValidate);
      if (!isValidate) {
        Utils().toastMessage(message: "Please fill all mandatory fields", backgroundColor: Colors.redAccent);
        return;
      }

      var list = questionList.map((e) => (e.upload)).toList();
      questionList.forEach((e) {
        if (e.type == 'MULTI_SELECT') {
          e.options.forEach((op) {
            if (op.isSelected) {
              list.add({
                "InputId": op.optionId,
                "InputValue": op.optionValue,
              });
            }
          });
        }
      });
      list.removeWhere((element) => element["empty"] == "empty");

      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().submitCustomForm,
        params: {
          "FormData": jsonEncode({
            "Answers": list,
          }),
          "CustomerUserId": customerUserId,
          "trainer_id": trainedId,
          "FormType": "FITNESS",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        showConfirmationPopup(
          context: navigatorKey.currentContext ?? context,
          onConfirm: () {
            navigateToPreviousScreen(navigatorKey.currentContext ?? context);
            navigateToPreviousScreen(navigatorKey.currentContext ?? context);
          },
          isConfirmOnly: false,
          confirmText: AppString.okay,
          title: "${AppString.congratulations}!",
          subTitle: "Form has been submitted successfully",
          showGif: true,
        );
        notifyListeners();
      } else {
        Loader.hide(context);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e, s) {
      Loader.hide(context);
      debugPrint("submitCustomForm===>$e $s");
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }
}

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
//import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/dashboard/advertisement_content.dart';
import 'package:strong_kiddo/model/dashboard/diet/customer_diet_model.dart';
import 'package:strong_kiddo/model/dashboard/diet/diet_model.dart';
import 'package:strong_kiddo/model/dashboard/diet/diet_plan.dart';
import 'package:strong_kiddo/network/cache_manager.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/view/dashboard/diet/standard_diet_plan_screen.dart';

import '../../../model/api_response_model.dart';
import '../../../model/dashboard/diet/add_meal_item_model.dart';
import '../../../model/dashboard/diet/customer_diet_analysis_model.dart';
import '../../../model/dashboard/diet/diet_category_model.dart';
import '../../../model/dashboard/diet/diet_food_type_and_sub_type.dart';
import '../../../model/dashboard/diet/diet_plan_screen_action_model.dart';
import '../../../model/dashboard/diet/meal_unit_model.dart';
import '../../../model/dashboard/diet/save_food_data_locally.dart';
import '../../../model/dashboard/recipes/diet_item_listing_model.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../network/offer_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/common_api_helper.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view/dashboard/diet/add_food_screen.dart';
import '../../../view/dashboard/diet/diet_plans_history_screens.dart';
import '../../../view/dashboard/diet/diet_plans_screen.dart';
import '../../../view/dashboard/diet/diet_upcoming_plans_screens.dart';
import '../../../view/dashboard/new_workout/widgets/date_range_calender.dart';
import '../../../view/dashboard/new_workout/widgets/loader.dart';
import '../../../view/dashboard/offers/congratulation_offer_screen.dart';
import '../home_screen_view_model.dart';

class DietViewModel extends ChangeNotifier {
  DateTime selectedDateTime = DateTime.now();
  int validDate = 0;
  // DateTime dateTime = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  int? hour;
  int? min;
  String selectedDayId = "";
  String? period;
  TextEditingController searchController = TextEditingController();
  int selectedIndex = -1;
  List<DietFoodTypeAndSubType> dietFoodTypeList = [];
  List<DietFoodTypeAndSubType> dietFoodSubTypeList = [];
  TextEditingController quantityController = TextEditingController();
  String trainerId = '';
  String customerUserId = '';
  String trainerUserId = '';

  void selectedCard(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  String formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? 'am' : 'pm';
    final minute = time.minute.toString().padLeft(2, '0');
    final hourTime = hour.toString().padLeft(2, '0');
    return '$hourTime:$minute $period';
  }

  void dd() {
    notifyListeners();
  }

  bool _loading = false;
  bool isExerciseLoading = true;

  bool get loading => _loading;

  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  setDateTime(DateTime value) {
    selectedDateTime = value;
    notifyListeners();
  }

  setExerciseLoading(bool loading) {
    isExerciseLoading = loading;
    notifyListeners();
  }

  String _pdfLink = "";

  String get pdfLink => _pdfLink;

  setPDFLink(String value) {
    _pdfLink = value;
    notifyListeners();
  }

  int get daysCount {
    DateTime startDate = DateTime.now().subtract(Duration(days: 90));
    DateTime endDate = DateTime.now().add(Duration(days: DateTime.sunday - DateTime.now().weekday));
    return endDate.difference(startDate).inDays + 1;
  }

  // --------------------- Diet Details Section Start -------------------------------
  TextEditingController mealNameController = TextEditingController();
  TextEditingController mealTimeController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  String? mealImageUrl;
  XFile? mealSelectedImage;
  bool editMealDesc = false;
  TextEditingController mealImageDescController = TextEditingController();

  DietModel dietModel = DietModel();
  List<DietPlanDay> dietList = [];
  DietPlanDay? dietPlanDay;

  editMealDescription(bool value) {
    editMealDesc = value;
    notifyListeners();
  }

  Future fetchDietDetails({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().trainerDietDays,
        params: {
          "CustomerUserId": customerUserId,
          "LogDate": Utils().getDate(dateTime: selectedDateTime),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final dietModels = dietModelFromJson(jsonResponse.data!);
        dietModel = dietModels;
        dietList = List.from(dietModel.dietPlanDays!);

        String pdf = dietModel.pdfUrl ?? "";
        if (pdf.isNotEmpty) {
          String viewPDFLink = pdf.replaceAll(" ", "%20");
          setPDFLink(viewPDFLink);
        }

        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  bool editCompleted = false;

// =====================camera or gallery access ==================//
  String? selectedImageName;
  String? selectedImageExtension;
  Uint8List? selectedImageInBytes;
  String? imageLink = "";

  Future<XFile?> selectImageFromGalleryOrCamera({required String selectedFileOption, required String customerUserId, required String trainerId, required BuildContext context}) async {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile = await picker.pickImage(source: selectedFileOption == AppString.gallery ? ImageSource.gallery : ImageSource.camera);

    try {
      if (pickedFile != null) {
        navigateToPreviousScreen(context);
        // Navigator.pop(navigatorKey.currentContext!);
        // Loader.show(navigatorKey.currentContext!);

        // final storageRef = FirebaseStorage.instance.ref();
        // final mountainsRef = storageRef.child(selectedImageName!);
        // final mountainImagesRef = storageRef.child("images/${selectedImageName!}");
        // await mountainsRef.putData(selectedImageInBytes!);
        // await mountainsRef.getDownloadURL();
        // imageLink = await mountainsRef.getDownloadURL();
        // notifyListeners();

        return pickedFile;
      }
    } catch (e) {
      // Loader.hide(navigatorKey.currentContext!);
      return null;
    }

    return null;
  }

  uploadImage(XFile? selectedImage) async {
    imageLink = "";
    try {
      if (selectedImage != null) {
        Loader.show(navigatorKey.currentContext!);

        selectedImageName = selectedImage.name;
        selectedImageInBytes = await selectedImage.readAsBytes();
        selectedImageExtension = getFileExtension(selectedImageName!);

        // @Deepak:- As discussed with Rohit, they are not using this right now.
        /*final storageRef = FirebaseStorage.instance.ref();
        mujjafarLog('storageRef===>$storageRef');
        final mountainsRef = storageRef.child(selectedImageName!);
        mujjafarLog('mountainsRef===>$mountainsRef');
        await mountainsRef.putData(selectedImageInBytes!);
        await mountainsRef.getDownloadURL();
        imageLink = await mountainsRef.getDownloadURL();*/

        Loader.hide(navigatorKey.currentContext!);
        return imageLink;
      }else{

      }
    } catch (e) {
      mujjafarLog('error===>$e');
      Utils().toastMessage(backgroundColor: Colors.redAccent,message: "FAILED TO UPLOAD IMAGE");
      Loader.hide(navigatorKey.currentContext!);
      return imageLink;
    }

    notifyListeners();
    return imageLink;
  }

  String getFileExtension(String filename) {
    return filename.split('.').last;
  }

  Future uploadCustomerProfilePic(String customerUserId, String trainerId, BuildContext context) async {
    try {
      String baseImage = base64Encode(selectedImageInBytes!);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerProfilePicUpload,
        params: {
          "CustomerUserId": customerUserId,
          "ProfilePic": baseImage,
          "Extension": selectedImageExtension!,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        selectedImageName = null;
        selectedImageExtension = null;
        selectedImageInBytes = null;
        // final dietViewModel = DietViewModel();
        // communityProfileViewModel.customerProfileApiCall(customerUserId: customerUserId,trainerId:trainerId, context: context);
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
    } catch (e) {
      if (context.mounted) {
        Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  Future changeMealInformation({
    required String customerUserId,
    required BuildContext context,
    required String mealTime,
    required String mealName,
    required String dietPlanId,
    mealId = '',
    recordDate = '',
    dayId = '',
    String? imageUrl,
    String? imageDescription,
    String? clientNotes = '',
    bool showLoader = true,
    bool deleteNote = false,
    bool deleteImage = false,
    bool dismissBottomSheet = false,
  }) async {
    editCompleted = false;
    if (showLoader) {
      Loader.show(context);
    }

    try {
      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd').format(now);

      formattedDate = DateFormat('yyyy-MM-dd').format(selectedDateTime);

      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().changeMealInformation,
        params: {
          "CustomerUserId": customerUserId,
          "MealName": mealName,
          "MealId": mealId,
          "MealTime": mealTime,
          "DietPlanId": dietPlanId,
          "RecordDate": formattedDate,
          "ImageLink": imageUrl ?? "",
          "ImageLinkDescription": imageDescription ?? "",
          "ClientNotes": clientNotes,
          "DayId": selectedDayId,
          "ShowMealToCustomer": "1",
        },
      );

      Loader.hide(navigatorKey.currentContext!);

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        if (deleteNote) {
          Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.message, "Meal notes deleted successfully");
        } else if (deleteImage) {
          Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.message, "Meal image & description deleted successfully");
        } else if (clientNotes != null && clientNotes.isNotEmpty) {
          Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.message, "Meal notes added successfully");
        } else if (imageDescription != null && imageDescription.isNotEmpty) {
          Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.message, "Meal image & description added successfully");
        } else if (imageUrl != null && imageUrl.isNotEmpty) {
          Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.message, "Meal image & description added successfully");
        } else {
          Utils().showSuccessMessage(navigatorKey.currentContext!, AppString.message, "Meal data updated");
        }
        editCompleted = true;
        mealImageDescController.clear();
        noteController.clear();
        fetchCustomerDietPlan(customerUserId: customerUserId, context: navigatorKey.currentContext!);

        if (dismissBottomSheet) {
          Navigator.pop(context);
        }

        notifyListeners();
        // setLoading(false);
      } else {
        // setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      Loader.hide(navigatorKey.currentContext!);
      // setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  // ---- Add Calories Section Start -----
  bool isSucess = false;

  Future getAddCalorieBudget({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().addCalorieBudget, params: {
        "CustomerUserId": customerUserId,
        "DirectTracking": "1",
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        isSucess = true;

        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  // ----Customer Diet Details Section Start -----
  double consumeCalorie = 0.0;
  double targetCalorie = 0.0;

  double caloriePercentage = 0.0;
  double proteinPercentage = 0.0;
  double carbsPercentage = 0.0;
  double fatsPercentage = 0.0;
  double fibrePercentage = 0.0;

  double consumeProtein = 0.0;
  double consumeFats = 0.0;
  double consumeFibre = 0.0;
  double consumeCarbs = 0.0;

  double targetProtein = 0.0;
  double targetFats = 0.0;
  double targetFibre = 0.0;
  double targetCarbs = 0.0;

  bool showMicroNutrients = false;
  var mealString = ["Dont't skip the Breakfast", "Grab a meal", "Time to refuel", "Grab your power bite"];
  var quantityItems = ['Gram', 'Cup', 'plate', 'ml'];
  late List<String> result;

  String proteinintake = "";
  String carbsintake = "";
  String fibreintake = "";
  String fatsintake = "";

  // String dropDownValue =recipeList.quantityUnits;
  createList(recipeList) async {
    totalKcalorie = null;

    proteinintake = recipeList.protiensInGms;
    carbsintake = recipeList.carbsInGms;
    fibreintake = recipeList.fibersInGms;
    fatsintake = recipeList.fatsInGms;
    // result=[];
    result = [];

    result.add(recipeList.quantityUnits);
    if (recipeList.quantityInGms.isNotEmpty && recipeList.quantityUnits != "gm") {
      result.add("gm");
    }
    if (recipeList.quantityInMl.isNotEmpty && recipeList.quantityUnits != "ml") {
      result.add("ml");
    }
  }

  String dietPlanIdOriginal = "";
  CustomerDietModel customerDietModel = CustomerDietModel();
  String targetCalories = "0.0";
  bool showTargetValues = false;

  List<DietPlanScreenActionModel> dietPlansActionList = [];

  Future fetchCustomerDietPlan({required String customerUserId, required BuildContext context}) async {
    mujjafarLog("INSIDE PARAMS : $selectedDateTime");
    String dayName = DateFormat('EEEE').format(selectedDateTime);
    String dayId = getDayId(dayName);
    selectedDayId = dayId;
    String dateForm = DateFormat('yyyy-MM-dd').format(selectedDateTime);
    setLoading(true);

    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerDietPlan,
        params: {
          "CustomerUserId": customerUserId,
          "TimeStamp": DateTime.now().microsecondsSinceEpoch,
          "LogDate": dateForm,
          "RecordDate": DateFormat('yyyy-MM-dd').format(DateTime.now()),
          "DayId": dayId,
          "ShowDietPlan": '1',
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final customerDietModels = customerDietModelFromJson(jsonResponse.data!);
        customerDietModel = CustomerDietModel();
        customerDietModel = customerDietModels;
        dietPlanIdOriginal = customerDietModels.dietPlanId;
        targetCalories = customerDietModel.calorieConsumptionTarget!.replaceAll(",", "");

        final bool g = CommonApiHelper.instance.goalEnded;
        if (g) {
          targetCalories = "0.00";
        }

        resetCalorie();

        dietPlansActionList.clear();
        if (customerDietModels.dietPlanId.isNotEmpty && customerDietModels.dietPlanId == '144' && AppHelper.isStandardPlanVisible) {
          dietPlansActionList.add(
            DietPlanScreenActionModel(
              icon: AppString.nutritionSvg,
              label: AppString.tryOurStandardPlans,
              onPressed: () => navigateToScreen(context, const StandardDietPlanScreen()),
            ),
          );
        }
        dietPlansActionList.add(
          DietPlanScreenActionModel(
            icon: AppString.upcomingPlanSvg,
            label: AppString.upcomingPlans,
            onPressed: () => navigateToScreen(context, const DietUpcomingPlansScreen()),
          ),
        );
        dietPlansActionList.add(
          DietPlanScreenActionModel(
            icon: AppString.planHistorySvg,
            label: AppString.planHistory,
            onPressed: () => navigateToScreen(context, const DietPlansHistoryScreen()),
          ),
        );

        showMicroNutrients = false;
        if (customerDietModel.dietPlanList.isNotEmpty) {
          for (DietPlanList dietPlanList in customerDietModel.dietPlanList) {
            if (dietPlanList.mealItems.isNotEmpty) {
              for (MealItem mealItem in dietPlanList.mealItems) {
                if (mealItem.isAddedByTrainer!.compareTo("1") == 0) {
                  showMicroNutrients = true;
                  targetCalorie = targetCalorie + double.parse(mealItem.ogTargetCalories.toString());

                  targetProtein = targetProtein + double.parse(mealItem.protiensInGms.toString());
                  targetCarbs = targetCarbs + double.parse(mealItem.carbsInGms.toString());
                  targetFats = targetFats + double.parse(mealItem.fatsInGms.toString());
                  targetFibre = targetFibre + double.parse(mealItem.fibersInGms.toString());
                }

                if (mealItem.recordId!.isNotEmpty) {
                  consumeCalorie = consumeCalorie + double.parse(mealItem.calories.toString());
                  consumeCalorie = consumeCalorie.roundToDouble();

                  consumeProtein = consumeProtein + double.parse(mealItem.protiensInGms.toString());
                  consumeCarbs = consumeCarbs + double.parse(mealItem.carbsInGms.toString());
                  consumeFats = consumeFats + double.parse(mealItem.fatsInGms.toString());
                  consumeFibre = consumeFibre + double.parse(mealItem.fibersInGms.toString());
                }
              }
            }
          }
        }
        debugPrint("UPDATED CALORIES :  ${consumeCalorie.toStringAsFixed(1)}");

        String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
        if (currentDate == dateForm) {
          var homeScreenViewModel = navigatorKey.currentContext!.read<HomeScreenViewModel>();
          homeScreenViewModel.updateTotalConsumedCalInCal(consumeCalorie.toStringAsFixed(1));
        }

        if (customerDietModel.isAssignedByTrainer == "1" || (targetCalories.isNotEmpty && (double.tryParse(targetCalories) ?? 0.0) > 0.0)) {
          showTargetValues = true;
        }
        if (customerDietModel.isAssignedByTrainer == "1" && (double.tryParse(targetCalories) ?? 0.0) == 0.0) {
          targetCalories = targetCalorie.toStringAsFixed(2);
        }

        if (showTargetValues) {
          if (targetCalories.isNotEmpty) {
            caloriePercentage = (consumeCalorie / (double.tryParse(targetCalories) ?? 0));
          } else {
            caloriePercentage = (consumeCalorie / targetCalorie);
          }

          caloriePercentage = getCaloriePercentage(caloriePercentage);
        } else {
          caloriePercentage = 0.0;
        }

        proteinPercentage = (consumeProtein / targetProtein);
        proteinPercentage = getCaloriePercentage(proteinPercentage);

        fatsPercentage = (consumeFats / targetFats);
        fatsPercentage = getCaloriePercentage(fatsPercentage);

        fibrePercentage = (consumeFibre / targetFibre);
        fibrePercentage = getCaloriePercentage(fibrePercentage);

        carbsPercentage = (consumeCarbs / targetCarbs);
        carbsPercentage = getCaloriePercentage(carbsPercentage);

        setLoading(false);

        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      debugPrint('$e');
    }
  }

  String dayNote = '';

  void setDayNote(String note) {
    dayNote = note;
    notifyListeners();
  }

  String getDayId(String dayName) {
    debugPrint("MY DAY NAME : $dayName");
    for (var i in dietList) {
      debugPrint("MY DAY NAME : $dayName -> ${i.dayName!}");
      if (i.dayName == dayName) {
        setDayNote(i.dayNotes ?? '');
        return i.dayId.toString();
      }
    }
    return '';
  }

  double getCaloriePercentage(double caloriePercentage) {
    if (caloriePercentage.isNaN) {
      return 0.0;
    } else if (caloriePercentage >= 0.1 && caloriePercentage <= 1.0) {
      return caloriePercentage;
    } else if (caloriePercentage >= 1) {
      return 1.0;
    } else {
      return 0.0;
    }
  }

  resetCalorie() {
    showTargetValues = false;
    showMicroNutrients = false;

    consumeCalorie = 0.0;
    targetCalorie = 0.0;

    caloriePercentage = 0.0;
    proteinPercentage = 0.0;
    carbsPercentage = 0.0;
    fatsPercentage = 0.0;
    fibrePercentage = 0.0;

    consumeProtein = 0.0;
    consumeFats = 0.0;
    consumeFibre = 0.0;
    consumeCarbs = 0.0;

    targetProtein = 0.0;
    targetFats = 0.0;
    targetFibre = 0.0;
    targetCarbs = 0.0;
  }

// ----Add Food Details Section Start -----
  bool isAdded = false;
  String searchString = '';
  String favorites = "";
  String foodTypes = "";
  late String initialText;

  void addToFav(int index) {
    isAdded = true;
    notifyListeners();
  }

  RecipeDiet dietItemListingModel = RecipeDiet();

  Future<RecipeDiet> fetchFoodDetails(int page, String customerUserId, BuildContext context, String mealId, DateTime recordDate,
      {String searchString = '', String dietCategoryId = '', String foodType = '', String isFavorite = ''}) async {
    try {
      String recordDates = DateFormat("yyyy-MM-dd").format(recordDate);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().dietItemListing,
        params: {
          "CustomerUserId": customerUserId,
          "PageNo": page.toString(),
          "MealId": mealId,
          'FoodType': foodTypes,
          'Favorite': favorites,
          'RecordDate': recordDates,
          "SearchTerm": searchString.toLowerCase().trim(),
          "DietCategoryId": dietCategoryId,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        return recipeDietFromJson(jsonResponse.data!);
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
      return recipeDietFromJson(jsonResponse.data!);
    } catch (e) {
      if (e is IOException) {
        return RecipeDiet.withError(AppString.checkInternetConnection);
      } else {
        return RecipeDiet.withError(AppString.somethingWentWrong);
      }
    }
  }

  bool isCategorySelected = false;

  List<dynamic> mealListItemsGetter(RecipeDiet dietItemListingModel) {
    List<Diet> list = [];
    for (var value in dietItemListingModel.dietList) {
      list.add(value);
    }

    return isCategorySelected ? upDateList() : list;
  }

  List<dynamic> upDateList() {
    // for (var value in dietItemListingModel.dietList!) {}
    return [];
  }

  List<String> measurement = [];
  int? calculatedValue;
  String? updateText;

  double? pro;
  bool calculationInGms = false;
  bool calculationInMl = false;

  String mealQuantityUnit = '';
  String? mealQuantityInGram;
  String? mealQuantityInMl;

  double? totalKcalorie;

  String userEditedCalories = '';
  String mlEditedCalories = '';
  String gmEditedCalories = '';

  calculateCalories(String value, String userText, String protein, String carb, String fibre, String fat, quantityInGms, quantityInMl) {
    if (userText == '') {
      userText = '0';
    }

    if (calculationInGms) {
      double quantity = double.parse(quantityInGms);
      double userValue = double.tryParse(userText) ?? 1.0;
      mealQuantityInGram = (quantity * userValue).toStringAsFixed(2);

      /// TODO:: Calculate In Grams quant Garmas * usertext
      mealQuantityInMl = '';
      double doubleProtein = double.parse(protein);
      double doubleCarb = double.parse(carb);
      double doubleFibre = double.parse(fibre);
      double doubleFat = double.parse(fat);
      double calory = double.parse(userText);

      double oneGramProtein = doubleProtein / quantity;

      double oneGramCarb = doubleCarb / quantity;
      double oneGramFibre = doubleFibre / quantity;
      double oneGramFat = doubleFat / quantity;

      double oneProtein = oneGramProtein * calory;
      double oneCarb = oneGramCarb * calory;
      double oneFibre = oneGramFibre * calory;
      double oneFat = oneGramFat * calory;

      proteinintake = oneProtein.toStringAsFixed(1);
      carbsintake = oneCarb.toStringAsFixed(1);
      fibreintake = oneFibre.toStringAsFixed(1);
      fatsintake = oneFat.toStringAsFixed(1);

      totalKcalorie = oneProtein * 4.0 + oneCarb * 4.0 + oneFat * 9.0;
    } else if (calculationInMl) {
      double quantity = double.parse(quantityInMl);
      double userValue = double.tryParse(userText) ?? 1.0;
      mealQuantityInMl = (quantity * userValue).toStringAsFixed(2);

      /// TODO:: Calculate In ml quant Garmas * usertext
      mealQuantityInGram = '';
      double doubleProtein = double.parse(protein);
      double doubleCarb = double.parse(carb);
      double doubleFibre = double.parse(fibre);
      double doubleFat = double.parse(fat);
      double calory = double.parse(userText);

      double oneGramProtein = doubleProtein / quantity;
      double oneGramCarb = doubleCarb / quantity;
      double oneGramFibre = doubleFibre / quantity;
      double oneGramFat = doubleFat / quantity;

      double oneProtein = oneGramProtein * calory;
      double oneCarb = oneGramCarb * calory;
      double oneFibre = oneGramFibre * calory;
      double oneFat = oneGramFat * calory;

      proteinintake = oneProtein.toStringAsFixed(1);
      carbsintake = oneCarb.toStringAsFixed(1);
      fibreintake = oneFibre.toStringAsFixed(1);
      fatsintake = oneFat.toStringAsFixed(1);

      totalKcalorie = oneProtein * 4.0 + oneCarb * 4.0 + oneFat * 9.0;
    } else {
      double doubleProtein = double.parse(protein);
      double doubleCarb = double.parse(carb);
      double doubleFibre = double.parse(fibre);
      double doubleFat = double.parse(fat);
      double calory = double.parse(userText);
      double quantity = double.parse(value);

      double oneGramProtein = doubleProtein / quantity;
      double oneGramCarb = doubleCarb / quantity;
      double oneGramFibre = doubleFibre / quantity;
      double oneGramFat = doubleFat / quantity;

      double oneProtein = oneGramProtein * calory;
      double oneCarb = oneGramCarb * calory;
      double oneFibre = oneGramFibre * calory;
      double oneFat = oneGramFat * calory;

      totalKcalorie = oneProtein * 4.0 + oneCarb * 4.0 + oneFat * 9.0;

      proteinintake = oneProtein.toStringAsFixed(1);
      carbsintake = oneCarb.toStringAsFixed(1);
      fibreintake = oneFibre.toStringAsFixed(1);
      fatsintake = oneFat.toStringAsFixed(1);
    }
    notifyListeners();
  }

  addItem(
    String unit,
    String gm,
    String ml,
  ) {
    if (unit.isNotEmpty) {
      measurement.add(unit);
    }
    if (gm.isNotEmpty) {
      measurement.add(gm);
    }
    if (ml.isNotEmpty) {
      measurement.add(ml);
    }
  }

  //================Add Food start=================//

  Future<AddFoodItem> addFoodDetails(
    int page,
    String customerUserId,
    BuildContext context,
    String mealId, {
    String searchString = '',
  }) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addFoodItems,
        params: {
          "CustomerUserId": customerUserId,
          "PageNo": page.toString(),
          "MealId": mealId,
          "SearchTerm": searchString,
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return foodItemFromJson(jsonResponse.data!);
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
      return foodItemFromJson(jsonResponse.data!);
    } catch (e) {
      if (e is IOException) {
        return AddFoodItem.withError(AppString.checkInternetConnection);
      } else {
        return AddFoodItem.withError(AppString.somethingWentWrong);
      }
    }
  }

  bool foodSubmitted = false;

  Future submitMealItem(
      {required String customerUserId,
      required BuildContext context,
      required String mealId,
      required String itemId,
      required String recordId,
      required String quantityUnits,
      required String quantity,
      required String protiensInGms,
      required String fatsInGms,
      required String carbsInGms,
      required String fibersInGms,
      required String calories,
      required String masterItemId,
      required String primarySource,
      required String isVeg,
      required String quantityInMl,
      required String quantityInGms,
      required String dietCategoryId,
      required String isAddedByTrainer,
      required String challenged,
      required String taskId,
      required foodSubType,
      required DateTime recordDate}) async {
    try {
      if (calories.isEmpty || double.tryParse(calories) == 0.0 || int.tryParse(calories) == 0) {
        return;
      }
      debugPrint("OK : $recordDate");
      Navigator.pop(context);
      final recordDates = DateFormat("dd/MM/yyyy").format(recordDate);
      foodSubmitted = false;
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().submitDietItem, params: {
        "CustomerUserId": customerUserId,
        "MealId": mealId,
        "ItemId": itemId,
        "RecordId": recordId,
        "Quantity": quantity,
        "QuantityUnits": quantityUnits,
        "RecordDate": recordDates,
        "TimeStamp": selectedDateTime.millisecondsSinceEpoch.toString(),
        "Protiens": protiensInGms,
        "Fats": fatsInGms,
        "Carbs": carbsInGms,
        "Fibers": fibersInGms,
        "Calories": calories,
        "MasterItemId": masterItemId,
        "PrimarySource": primarySource,
        "IsVeg": isVeg,
        "QuantityInMl": quantityInMl,
        "QuantityInGms": quantityInGms,
        "DietCategoryId": dietCategoryId,
        "FoodSubType": "COOKED",
        "IsAddedByTrainer": isAddedByTrainer,
        "ChallengeId": "",
        "TaskId": "",
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        foodSubmitted = true;
        if ((dietItemListingModel.dietList).isNotEmpty) {
          for (Diet data in dietItemListingModel.dietList) {
            if (data.masterItemId == masterItemId) {
              data.isLogged = "1";
              break;
            }
          }
        }
        String callCDSAPI  = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
        OfferManager.instance.assignCoupon(programType: 'profiling', callCDSAPI: callCDSAPI, achievementType: 'diet_track', useCase: "usecase1").then(
              (value) {
            if (value !=null && value.assignedCoupons.isNotEmpty) {
              Future.delayed(Duration(milliseconds: 800), () {
                navigateToScreen(
                  navigatorKey.currentContext ?? context,
                  CongratulationOfferScreen(
                    assignedCoupons: value.assignedCoupons,
                    customerUserId: customerUserId,
                    trainerId: trainerId,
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
        isSucess = true;
        notifyListeners();
        Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, AppString.foodTrackedMsg);
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  //==============Deleted Food start===================//

  Future deleteMealItem(BuildContext context, String? recordId) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().deleteDietItem, params: {
        "RecordId": recordId,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        notifyListeners();
        Utils().showSuccessMessage(context, AppString.message, jsonResponse.message!);
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  Future addItemToFavorite(BuildContext context, String? customerUserId, String? masterItemId) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().addItemToFavorite, params: {
        "MasterMealItemId": masterItemId,
        "CustomerUserId": customerUserId,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        if (localMealData.isNotEmpty) {
          for (LocalMealData data in localMealData) {
            if (data.masterItemId == masterItemId) {
              data.isFavorite = true;
            }
          }

          savedMealData();
        }

        notifyListeners();

        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  Future removeItemFromFavorite(BuildContext context, String? customerUserId, String? masterItemId) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().removeItemToFavorite, params: {
        "MasterMealItemId": masterItemId,
        "CustomerUserId": customerUserId,
      });

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        if (localMealData.isNotEmpty) {
          for (LocalMealData data in localMealData) {
            if (data.masterItemId == masterItemId) {
              data.isFavorite = false;
            }
          }

          savedMealData();
        }

        notifyListeners();

        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  //==============Deleted Food end ===================//

  //==============Delete Master Meal Item start =============//
  Future deleteMasterMealItem(BuildContext context, {required String customerUserId, required String masterItemId}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().deleteMasterMealItem, params: {
        "CustomerUserId": customerUserId,
        "MasterItemId": masterItemId,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        notifyListeners();

        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  //==============Delete Master Meal Item end =============//

  //===============save food data locally start ==================//

  List<LocalMealData> _localMealData = [];

  List<LocalMealData> get localMealData => _localMealData;

  bool frequentData = false;

  void addMealData(LocalMealData data) {
    try {
      localMealData.singleWhere(
        (element) {
          return data.itemName == element.itemName;
        },
        orElse: () {
          localMealData.add(data);
          savedMealData();
          return data;
        },
      );
    } catch (_) {}

    notifyListeners();
  }

  Future<void> savedMealData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(_localMealData.map((item) => item.toJson()).toList());
    await prefs.setString("localmeal", jsonString);
    loadMealData();
  }

  Future<void> loadMealData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString("localmeal");

    if (jsonString != null) {
      List<dynamic> jsonList = jsonDecode(jsonString);

      _localMealData = jsonList.map((json) => LocalMealData.fromJson(json)).toList();
    } else {
      _localMealData = [];
    }
    notifyListeners();
  }

  //===============save food data locally end ==================//

  //================Add Food End=================//

  //======================Diet Insight Screen start======================
  CustomerDietAnalysis customerDietAnalysis = CustomerDietAnalysis(dailyCaloriesIntake: [], caloriesBreakdown: []);
  List<String> analysisData = [];
  List<String> macronutrientsData = [];
  double maxValue = 0.0;
  double intervalValue = 100.0;
  List<double> itemPercentages = [];

  double dietPercentage = 0.0;
  double dietTotal = 0.0;
  double dietConsumed = 0.0;
  double weeklyDietTarget = 0.0;

  Future fetchCustomerDietData(String customerUserId, BuildContext context, DateTime date) async {
    try {
      setLoading(true);
      setExerciseLoading(true);
      // DateTime currentDate = date;
      //
      // int dayOfWeek = date.weekday;
      // DateTime startDates = currentDate.subtract(Duration(days: dayOfWeek - 1));
      //
      // dayOfWeek = date.weekday;
      // DateTime endDates = currentDate.add(Duration(days: 7 - dayOfWeek));
      //
      // // DateTime startDates = currentDate.subtract(const Duration(days: 6));
      //
      // final endDate = DateFormat("yyyy-MM-dd").format(endDates);
      // final startDate = DateFormat("yyyy-MM-dd").format(startDates);
      // reSetData();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerDietAnalysis,
        params: {
          "TrainerUserId": trainerUserId,
          "CustomerUserId": customerUserId,
          "EndDate": DateFormat("yyyy-MM-dd").format(graphEndDate),
          "StartDate": DateFormat("yyyy-MM-dd").format(graphStartDate),
          "TimeStamp": DateTime.now(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final dietAnalysis = customerDietAnalysisFromJson(jsonResponse.data!);
        customerDietAnalysis = dietAnalysis;

        analysisData = [];
        for (var analysisList in customerDietAnalysis.dailyCaloriesIntake) {
          analysisData.add(analysisList.dailyEarnedCalories.isNotEmpty ? analysisList.dailyEarnedCalories : '0');
        }

        dietPercentage = 0.0;
        dietTotal = 0.0;
        dietConsumed = 0.0;
        weeklyDietTarget = 0.0;

        if (Provider.of<HomeScreenViewModel>(navigatorKey.currentContext!, listen: false).dietTotal != 0.0) {
          weeklyDietTarget = double.parse(Provider.of<HomeScreenViewModel>(navigatorKey.currentContext!, listen: false).dietTotal.toString().replaceAll(",", "")) * 7;
          dietTotal = double.parse(Provider.of<HomeScreenViewModel>(navigatorKey.currentContext!, listen: false).dietTotal.toString().replaceAll(",", "")) * 7;
        } else {
          weeklyDietTarget = double.parse(customerDietAnalysis.customerWeeklyWeightTarget.toString().replaceAll(",", ""));
          dietTotal = double.parse(customerDietAnalysis.customerWeeklyWeightTarget.toString().replaceAll(",", ""));
        }
        dietConsumed = double.parse(customerDietAnalysis.caloriesConsumed.toString().replaceAll(",", ""));

        if (dietTotal > 0 && dietConsumed > 0) {
          double caloriePercentage = (dietConsumed / weeklyDietTarget);
          dietPercentage = getCaloriePercentage(caloriePercentage);
          // dietPercentage = roundDouble(dietConsumed / dietTotal, 2);
          // dietPercentage /= 100;
        }

        macronutrientsData = [];
        for (var list in customerDietAnalysis.caloriesBreakdown) {
          macronutrientsData.add(list.value.isNotEmpty ? list.value : '0');
        }

        List<double> intValues = analysisData.map(double.parse).toList();

        List<double> intNutrientValues = macronutrientsData.map(double.parse).toList();

        double maximumValue = intValues.reduce((a, b) => a > b ? a : b);
        double totalValue = intNutrientValues.reduce((a, b) => a + b);

        itemPercentages = [];
        itemPercentages = intNutrientValues.map((value) => totalValue > 0 ? ((value / totalValue) * 100) : 0.0).toList();

        maxValue = calculateRoundFigure(maximumValue);
        intervalValue = maxValue / 5;

        setLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
      setExerciseLoading(false);
      notifyListeners();
    } catch (e) {
      setLoading(false);
      setExerciseLoading(false);
      notifyListeners();
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", AppString.checkInternetConnection);
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..!", e.toString());
        }
      }
    }
  }

  double roundDouble(double value, int places) {
    num mod = pow(10.0, places);
    return ((value * mod).round().toDouble() / mod);
  }

  reSetData() {
    analysisData = [];
    macronutrientsData = [];
    maxValue = 0.0;
    intervalValue = 100.0;
    itemPercentages = [];
    dietPercentage = 0.0;
  }

  double calculateRoundFigure(double value) {
    return ((value + 100 - 1) ~/ 100) * 100;
  }

//======================Diet Insight Screen End =============================//

//======================= Filter Diet Screen =======================//
  String categoryId = "";

  getId(String id) {
    categoryId = "";
    notifyListeners();
  }

  DietCategory dietCategoryList = DietCategory();
  DietCategoryItem? previousSelected;
  List<String> dropDownList = [];

  bool isCategoryLoading = true;

  void setCategoryLoading(bool value) {
    isCategoryLoading = value;
    notifyListeners();
  }

  void setPreviousSelected(value) {
    previousSelected = value;
    notifyListeners();
  }

  void navigateToAddFoodScreen({required BuildContext context, required String customerUserId, required String mealId, required String dietCategoryId}) {
    if (validDate <= 0) {
      previousSelected = null;
      navigateToScreen(
          context,
          AddFoodScreen(
            customerUserId: customerUserId,
            mealId: mealId.toString(),
            dietCategoryId: '',
            recordDate: selectedDateTime,
          ));
    } else {
      Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
    }
  }

  Future fetchDietCategory(BuildContext context) async {
    try {
      setCategoryLoading(true);
      ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
        path: ApiConstants().fetchDietCategory,
        params: {},
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        dropDownList = [];
        final categoryList = dietCategoryFromJson(jsonResponse.data!);
        dietCategoryList = categoryList;
        for (var list in dietCategoryList.dietCategory!) {
          dropDownList.add(list.dietCategoryName.toString());
        }
        setCategoryLoading(false);
        dietCategoryList.dietCategory?.forEach((element) => element.isSelected = false);
        if (previousSelected != null) {
          dietCategoryList.dietCategory!.forEach((element) {
            if (element.dietCategoryId == previousSelected!.dietCategoryId) {
              element.isSelected = true;
              notifyListeners();
            }
          });
        }
        notifyListeners();
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
      setCategoryLoading(false);
      notifyListeners();
    } catch (e) {
      debugPrint('fetchDietCategory===>$e');
      setCategoryLoading(false);
      notifyListeners();
      if (e is IOException) {
        AddFoodItem.withError(AppString.checkInternetConnection);
      } else {
        AddFoodItem.withError(AppString.somethingWentWrong);
      }
    }
  }

//======================= Filter Diet Screen End =======================//

//========================Add Own Food Screen start =====================//
  TextEditingController foodNameController = TextEditingController();
  TextEditingController enterQuantityController = TextEditingController();
  TextEditingController enterOneQuantityController = TextEditingController();
  TextEditingController proteinQuantityController = TextEditingController();
  TextEditingController carbsQuantityController = TextEditingController();
  TextEditingController fatsQuantityController = TextEditingController();
  TextEditingController fibreQuantityController = TextEditingController();
  TextEditingController caloriesController = TextEditingController();

  resetFields() {
    foodNameController.clear();
    enterQuantityController.clear();
    proteinQuantityController.clear();
    carbsQuantityController.clear();
    fatsQuantityController.clear();
    foodNameController.clear();
    fibreQuantityController.clear();
    caloriesController.clear();
  }

  @override
  dispose() {
    super.dispose();
    foodNameController.dispose();
    enterQuantityController.dispose();
    proteinQuantityController.dispose();
    carbsQuantityController.dispose();
    fatsQuantityController.dispose();
    foodNameController.dispose();
    fibreQuantityController.dispose();
    caloriesController.dispose();
  }

  String foodSource = "";
  String foodUnit = "";
  String foodCategory = "";

  void calculateCal({required String protein, required String carbs, required String fats, required String fibre}) {
    double doubleProtein = double.parse(protein);
    double doubleCarbs = double.parse(carbs);
    double doublefats = double.parse(fats);
    double doublefibre = double.parse(fibre);
    double cal = 0.0;
    cal = doubleProtein * 4.0 + doubleCarbs * 4.0 + doublefats * 9.0 + doublefibre * 0;
    String totalCal = cal.toStringAsFixed(2);

    caloriesController.text = totalCal;
  }

  int selectedCategoryIndex = 0;
  int selectedMealUnitValue = 0;
  int selectedPrimarySource = 0;
  String? selectedFoodType;

  String? selectedFoodSubType;

  void setSelectedFoodType(String? value) {
    for (int i = 0; i < dietFoodTypeList.length; i++) {
      if (dietFoodTypeList[i].value.toUpperCase() == (value ?? "").toUpperCase()) {
        dietFoodTypeList[i].isSelected = true;
        selectedFoodType = value;
      } else {
        dietFoodTypeList[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  // void setSelectedFoodType(String? value) {
  //   selectedFoodType = value;
  //   notifyListeners();
  // }

  void setSelectedSubFoodType(String? value) {
    for (int i = 0; i < dietFoodSubTypeList.length; i++) {
      if (dietFoodSubTypeList[i].value.toUpperCase() == (value ?? "").toUpperCase()) {
        dietFoodSubTypeList[i].isSelected = true;
        selectedFoodSubType = value;
      } else {
        dietFoodSubTypeList[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  List<String> primarySourceList = [];
  List<String> primarySourceValue = [];
  String? primarySource;
  String? mealUnits;
  List<String> mealUnitList = [];
  List<String> mealUnitValue = [];
  List<String> subUnitList = [];
  bool addUnitValue = false;
  String newMealUnit = '';
  double gramsInUnit = 0.0;
  double litreinUnit = 0.0;
  List<String> newMealUnitList = ['Select Units', 'Gram', 'Millilitre'];
  String? quantitiforGram = '';
  String? quantitiforMl = '';
  String enterquantityInGram = '';
  String enterquantityInMl = '';

  Future fetchMealUnits(BuildContext context) async {
    try {
      ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
        path: ApiConstants().fetchMealUnits,
        params: {},
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        mealUnitList = [];
        mealUnitValue = [];
        primarySourceList = [];
        primarySourceValue = [];

        final mealUnit = mealUnitsFromJson(jsonResponse.data!);

        for (var list in mealUnit.primarySource) {
          primarySourceList.add(list.displayName.toString());
          primarySourceValue.add(list.value.toString());
        }
        for (var list in mealUnit.mealUnits) {
          mealUnitList.add(list.displayName);
          mealUnitValue.add(list.value);
        }
        notifyListeners();
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      }
      // return foodItemFromJson(jsonResponse.data!);
    } catch (e) {
      if (e is IOException) {
        AddFoodItem.withError(AppString.checkInternetConnection);
      } else {
        AddFoodItem.withError(AppString.somethingWentWrong);
      }
    }
  }

  bool foodAdded = false;

  reSet() async {
    addUnitValue = false;
    enterOneQuantityController.clear();
    foodNameController.clear();
    enterQuantityController.clear();
    proteinQuantityController.clear();
    carbsQuantityController.clear();
    fatsQuantityController.clear();
    caloriesController.clear();
    fibreQuantityController.clear();
    selectedFoodType = null;
    selectedFoodSubType = null;
    enterOneQuantityController.clear();
    addUnitValue = false;
    selectedFoodSubType = null;
    selectedFoodType = null;
    dietFoodTypeList.forEach((element) => element.isSelected = false);
    dietFoodSubTypeList.forEach((element) => element.isSelected = false);
    notifyListeners();
  }

  Future addMasterMealItem({
    required String customerUserId,
    required BuildContext context,
    required String itemName,
    required String foodType,
    required String quantity,
    required String quantityUnits,
    required String calories,
    required String protiensInGms,
    required String fatsInGms,
    required String itemId,
    required String carbsInGms,
    required String fibersInGms,
    required String primarySource,
    required String foodSubType,
    required String dietCategoryId,
    required String quantityInGms,
    required String quantityInMl,
  }) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addMasterMealItems,
        params: {
          "CustomerUserId": customerUserId,
          "ItemName": itemName,
          "ItemId": itemId,
          "FoodType": foodType,
          "Quantity": quantity,
          "QuantityUnits": quantityUnits,
          "Calories": calories,
          "ProtiensInGms": protiensInGms,
          "FatsInGms": fatsInGms,
          "CarbsInGms": carbsInGms,
          "FibersInGms": fibersInGms,
          "PrimarySource": primarySource,
          "DietCategoryId": dietCategoryId,
          "FoodSubType": foodSubType,
          "QuantityInGms": quantityInGms,
          "QuantityInMl": quantityInMl
        },
      );
      foodAdded = false;
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        reSet();
        foodAdded = true;
        notifyListeners();
        isSucess = true;
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
        }
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
        }
      } else {
        if (context.mounted) {
          Utils().showErrorMessage(context, AppString.message, e.toString());
        }
      }
    }
  }

  createFoodAndSubFoodTypeData(BuildContext context) {
    dietFoodTypeList = [];
    dietFoodTypeList.add(DietFoodTypeAndSubType(title: AppString.veg, value: '1'));
    dietFoodTypeList.add(DietFoodTypeAndSubType(title: AppString.nonVeg, value: '0'));

    dietFoodSubTypeList = [];
    dietFoodSubTypeList.add(DietFoodTypeAndSubType(title: AppString.cooked, value: 'COOKED'));
    dietFoodSubTypeList.add(DietFoodTypeAndSubType(title: AppString.raw, value: 'RAW'));

    notifyListeners();
  }

  getCaloriesConsumed(double dietTotal, double dietConsumed) {
    double c = 0.0;
    double t = 0.0;

    if (dietTotal == null || dietConsumed == null) {
      return '';
    }

    t = dietTotal;
    c = dietConsumed;

    String message = '';
    if (t > c) {
      String diff = (t - c).toStringAsFixed(2);
      if (diff == "0.00") {
        message = "--";
      } else {
        message = "$diff kcal less than";
      }
    } else {
      String diff = (c - t).toStringAsFixed(2);
      if (diff == "0.00") {
        message = "--";
      } else {
        message = "$diff kcal more than";
      }
    }

    return message;
  }

  //====== Diet Analysis Filter section ==========
  var graphFilterDropDownList = [
    (AppString.currentWeek, 'currentweek'),
    (AppString.lastWeek, 'lastweek'),
    (AppString.currentMonth, 'currentmonth'),
    (AppString.lastMonth, 'lastmonth'),
    (AppString.custom.capitalizeFirst, 'custom'),
  ];

  DateTime graphStartDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));
  DateTime graphEndDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).add(const Duration(days: 6));

  var dietGraphSelectedFilter = (AppString.currentWeek, 'currentweek');
  bool get isCurrentWeek => dietGraphSelectedFilter.$2 == 'currentweek';

  void onDropDownChanged(BuildContext context, (String, String)? newValue, String customerUserId, bool isFirstTime) {
    if (newValue == null || (dietGraphSelectedFilter == newValue && !isFirstTime)) return;
    dietGraphSelectedFilter = newValue;
    notifyListeners();

    DateTime now = DateTime.now();

    switch (newValue.$2) {
      case 'currentweek':
        graphStartDate = now.subtract(Duration(days: now.weekday - 1));
        graphEndDate = graphStartDate.add(const Duration(days: 6));
        fetchCustomerDietData(customerUserId, navigatorKey.currentContext!, DateTime.now());
        break;
      case 'lastweek':
        graphStartDate = now.subtract(Duration(days: now.weekday - 1)).subtract(const Duration(days: 7));
        graphEndDate = graphStartDate.add(const Duration(days: 6));
        fetchCustomerDietData(customerUserId, navigatorKey.currentContext!, DateTime.now());
        break;
      case 'currentmonth':
        graphStartDate = DateTime(now.year, now.month, 1);
        graphEndDate = DateTime(now.year, now.month + 1, 0);
        fetchCustomerDietData(customerUserId, navigatorKey.currentContext!, DateTime.now());
        break;
      case 'lastmonth':
        graphStartDate = DateTime(now.year, now.month - 1, 1);
        graphEndDate = DateTime(now.year, now.month, 0);
        fetchCustomerDietData(customerUserId, navigatorKey.currentContext!, DateTime.now());
        break;
      case 'custom':
        showCalender(navigatorKey.currentContext!, customerUserId);
        break;
      default:
        graphStartDate = now.subtract(Duration(days: now.weekday - 1));
        graphEndDate = graphStartDate.add(const Duration(days: 6));
        fetchCustomerDietData(customerUserId, navigatorKey.currentContext!, DateTime.now());
        break;
    }
  }

  void showCalender(BuildContext context, String customerUserId) async {
    showDialog(
      context: context,
      barrierColor: AppColors.instance.shadowColor,
      builder: (context) {
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
          child: const DateRangeCalender(allowedDays: 60),
        );
      },
    ).then(
      (value) {
        if (value != null && value is Set<DateTime>) {
          graphStartDate = value.first;
          graphEndDate = value.last;
          Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg,
              "Filter applied from ${DateFormat("dd-MM-yyyy").format(graphStartDate)} to ${DateFormat("dd-MM-yyyy").format(graphEndDate)}");
          fetchCustomerDietData(customerUserId, navigatorKey.currentContext!, DateTime.now());
        }
      },
    );
  }

//========================My Diet Plans  =====================//

  bool isPlanLoading = true;

  setIsPlanLoading(bool loading) {
    isPlanLoading = loading;
    notifyListeners();
  }

  final searchDietPlanController = TextEditingController();
  List<DietPlan> trainerDietPlanList = [];
  List<DietPlan> tempTrainerDietPlanList = [];

  void localSearchPlans() {
    var text = searchDietPlanController.text.trim().toLowerCase();
    if (tempTrainerDietPlanList.isEmpty) {
      return;
    }
    try {
      trainerDietPlanList.clear();
      if (text.isEmpty) {
        trainerDietPlanList.addAll(tempTrainerDietPlanList);
        notifyListeners();
        return;
      }
      setLoading(true);
      Future.delayed(
        const Duration(milliseconds: 50),
        () {
          final data = tempTrainerDietPlanList.where((element) => element.dietPlanName.toLowerCase().contains(text));
          trainerDietPlanList.clear();
          trainerDietPlanList.addAll(data);
          setLoading(false);
          notifyListeners();
        },
      );
    } catch (e) {
      debugPrint('localSearchPlans===> $e');
      setLoading(false);
      trainerDietPlanList.clear();
      trainerDietPlanList.addAll(tempTrainerDietPlanList);
      notifyListeners();
    }
  }

  Future trainerDietPlans({required BuildContext context}) async {
    try {
      setIsPlanLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().trainerDietPlans,
        params: {
          "CustomerUserId": customerUserId,
          "TrainerUserId": trainerUserId,
        },
      );
      trainerDietPlanList.clear();
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        tempTrainerDietPlanList = List.from(data['DietPlanList'].map((e) => DietPlan.fromJson(e)));
        trainerDietPlanList.addAll(tempTrainerDietPlanList);
        notifyListeners();
        setIsPlanLoading(false);
      } else {
        setIsPlanLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setIsPlanLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future assignDietPlans({required BuildContext context, required String dietPlanId}) async {
    try {
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().assignDietPlans,
        params: {"CustomerUserId": customerUserId, "DietPlanId": dietPlanId},
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Navigator.pop(context);
        Loader.hide(context);
        navigateToScreen(
            context,
            DietPlansScreen(
              customerUserId: customerUserId,
              trainerId: trainerId,
            ));
        notifyListeners();
      } else {
        Loader.hide(context);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('assignDietPlans===>$e');
      Loader.hide(context);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

//========================Upcoming plans and Plan History =====================//

  List<DietPlan> scheduleDietHistoryList = [];

  void init(BuildContext context, String customerUserId) async {
    trainerUserId = await CommonApiHelper.instance.customerTrainerUser(context: context, customerUserId: customerUserId);
  }

  Future scheduleDietHistory({required BuildContext context}) async {
    try {
      setIsPlanLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().scheduleDietHistory,
        params: {
          "SearchPlan": "",
          "PageNo": 1,
          "CustomerUserId": customerUserId,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      scheduleDietHistoryList.clear();
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        scheduleDietHistoryList = List.from(data['DietPlanList'].map((e) => DietPlan.fromJson(e)));
        notifyListeners();
        setIsPlanLoading(false);
      } else {
        setIsPlanLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('scheduleDietHistory ==>$e');
      setIsPlanLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future customerDietHistory({required BuildContext context}) async {
    try {
      setIsPlanLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerDietHistory,
        params: {
          "SearchPlan": "",
          "PageNo": 1,
          "CustomerUserId": customerUserId,
          "TimeStamp ": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      scheduleDietHistoryList.clear();
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        scheduleDietHistoryList = List.from(data['DietPlanList'].map((e) => DietPlan.fromJson(e)));
        notifyListeners();
        setIsPlanLoading(false);
      } else {
        setIsPlanLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      setIsPlanLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  ///------------------------------------Ad Banners-----------------------------------------------------///

  AdvertisementContent advertisementContent = AdvertisementContent();

  Future<void> getBanners() async {
    try {
      advertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'DIET_TRACKER');
    } catch (_) {}
  }
}

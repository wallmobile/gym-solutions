import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/dashboard/recipes/diet_item_listing_model.dart';
import 'package:strong_kiddo/network/cache_manager.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/diet/category_type_filter_bottomsheet.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/filter_bottom_sheet.dart';

import '../../../model/api_response_model.dart';
import '../../../model/dashboard/advertisement_content.dart';
import '../../../model/dashboard/diet/diet_category_model.dart';
import '../../../model/dashboard/diet/meal_unit_model.dart';
import '../../../model/dashboard/new_workout/filter.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/common_api_helper.dart';
import '../../../utils/utils.dart';
import '../diet/diet_view_model.dart';

class RecipesViewModel extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  Future<RecipeDiet> loadRecipesDetails(int page, String customerUserId, BuildContext context) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().dietItemListing,
        params: {
          "CustomerUserId": customerUserId,
          "PageNo": page.toString(),
          "RecordDate": Utils().getDate(dateTime: DateTime.now()),
          "MealId": "0",
          "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
          "IsRecipe": "1",
          "IsSelf": "0",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        return recipeDietFromJson(jsonResponse.data!);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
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

  int totalPagesGetter(RecipeDiet dietItemListingModel) {
    return int.parse(dietItemListingModel.totalCount);
  }

  bool pageErrorChecker(RecipeDiet dietItemListingModel) {
    return 200 != 200;
  }

  /// ------------------------------ Add own Recipe ---------------------------------------------------------///

  ///Dates
  DateTime now = DateTime.now();
  DateFormat dateFormat = DateFormat('yyyy-MM-dd');

  String get monday {
    final m = now.subtract(Duration(days: now.weekday - 1));
    return dateFormat.format(m);
  }

  String get sunday {
    final m = now.subtract(Duration(days: now.weekday - 1));
    final s = m.add(const Duration(days: 6));
    return dateFormat.format(s);
  }

  String get endDateGet {
    return dateFormat.format(now);
  }

  String get startDateGet {
    return dateFormat.format(now.subtract(const Duration(days: 365)));
  }

  ///Files
  PlatformFile? selectedFile;
  String? selectedFilePath;
  String? selectedFileName;
  String? selectedFileExtension;
  String? selectedFileSize;
  String? imageBase64;
  RecipeDiet newAddedRecipeDiet = RecipeDiet(totalCount: '0', dietList: []);
  RecipeDiet recipeDiet = RecipeDiet(totalCount: '0', dietList: []);
  Diet? dietDetails;

  ///TextEditingController's
  final searchController = TextEditingController();
  final videoController = TextEditingController();
  final recipeNameController = TextEditingController();
  final totalCaloriesController = TextEditingController();
  final hrController = TextEditingController();
  final minController = TextEditingController();
  final quantityController = TextEditingController();
  final quantityInVersion = TextEditingController();
  final descController = TextEditingController();
  final proteinController = TextEditingController();
  final carbsController = TextEditingController();
  final fatsController = TextEditingController();

  ///Strings
  String foodType = '';
  String foodSubType = '';
  String prepTime = '';
  String dietCategoryId = '';
  String vegNonVeg = '';
  String favorite = '';
  String preparedTime = '';
  String caloriesRange = '';
  String startDate = '';
  String endDate = '';
  String customerUserId = '';
  String trainerId = '';
  String trainerUserId = '';
  int pageNo = 1;

  ///Boleans
  bool newAddedLoading = true;
  bool detailsLoading = true;
  bool recipeLoading = false;

  void setNewAddedLoading(bool value) {
    newAddedLoading = value;
    notifyListeners();
  }

  void setDetailsLoading(bool value) {
    detailsLoading = value;
    notifyListeners();
  }

  void setRecipeLoading(bool value) {
    recipeLoading = value;
    notifyListeners();
  }

  ///Lists
  List<Filter> dietFoodTypeList = [Filter(value: '0', name: AppString.veg), Filter(value: '1', name: AppString.nonVeg)];
  List<Filter> dietFoodSubTypeList = [Filter(value: 'RAW', name: AppString.raw), Filter(value: 'COOKED', name: AppString.cooked)];

  List<Filter> recipeFilters = [
    Filter(name: AppString.all, value: 'all', isSelected: true),
    Filter(name: AppString.foodType, value: 'foodType', isSelected: false, isSpecial: true),
    Filter(name: AppString.category, value: 'category', isSelected: false, isSpecial: true),
    Filter(name: AppString.favourites, value: "favourites", isSelected: false),
    Filter(name: AppString.prepTime, value: 'prepTime', isSelected: false, isSpecial: true),
    Filter(name: AppString.calories, value: 'calories', isSelected: false, isSpecial: true),
    Filter(name: AppString.foodSubType, value: 'foodSubType', isSelected: false, isSpecial: true),
  ];

  ///Dropdown
  Filter? selectUnitDropDown;
  Filter? versionUnitDropDown;
  bool isVersionEnable = false;
  var selectUnitDownList = <Filter>[];
  var versionUnitDownList = <Filter>[
    Filter(name: "Gram",value: 'gm'),
    Filter(name: "Millilitre",value: 'ml'),
  ];
  Filter? selectCategoryDropDown;
  var selectCategoryDropDownList = <Filter>[];

  ///Dropdown selection
  void setSelectedFoodType(Filter value) {
    dietFoodTypeList.forEach(
      (element) {
        if (element == value) {
          element.isSelected = true;
          foodType = element.value;
        } else {
          element.isSelected = false;
        }
        notifyListeners();
      },
    );
  }

  void selectVersionDropDownChanged(Filter? newValue) {
    if (newValue == null || versionUnitDropDown == newValue) return;
    versionUnitDropDown = newValue;
    debugPrint('value ===>${versionUnitDropDown?.value}');
    notifyListeners();
  }

  void setSelectedSubFoodType(Filter value) {
    dietFoodSubTypeList.forEach(
      (element) {
        if (element == value) {
          element.isSelected = true;
          foodSubType = element.value;
        } else {
          element.isSelected = false;
        }
        notifyListeners();
      },
    );
  }

  void selectCategoryDropDownChanged(Filter? newValue) {
    if (newValue == null || selectCategoryDropDown == newValue) return;
    selectCategoryDropDown = newValue;
    notifyListeners();
  }

  void selectUnitDropDownChanged(Filter? newValue) {
    if (newValue == null || selectUnitDropDown == newValue) return;
    selectUnitDropDown = newValue;
    debugPrint('value==>${selectUnitDropDown?.value}');
    var list = ['gm', 'kg', 'mg', 'lt', 'ml'];
    if (selectUnitDropDown != null && !list.contains(selectUnitDropDown!.value)) {
      isVersionEnable = true;
    } else {
      isVersionEnable = false;
    }
    notifyListeners();
  }

  ///Callbacks and methods
  void clearFile() {
    selectedFile = null;
    selectedFileName = null;
    selectedFilePath = null;
    selectedFileExtension = null;
    selectedFileSize = null;
    imageBase64 = '';
    notifyListeners();
  }

  void checkExtension(BuildContext context) {
    if (selectedFileExtension == null) return;
    final formats = ['jpg', 'png', 'mov', 'mp4'];
    if (!formats.contains(selectedFileExtension)) {
      Utils().showErrorMessage(context, AppString.warning, AppString.supportedFormatsNote);
      clearFile();
    }
  }

  void selectFile(BuildContext context) async {
    try {
      clearFile();
      Loader.show(context);
      selectedFile = (await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'png', 'mov', 'mp4'],
        allowMultiple: false,
        onFileLoading: (FilePickerStatus status) => mujjafarLog("Selected File Status: $status"),
      ))
          ?.files
          .first;
      if (selectedFile != null) {
        if (!PlatformUtils.isMobile) {
          selectedFilePath = selectedFile!.bytes.toString();
          selectedFileName = selectedFile!.name;
          selectedFileExtension = selectedFile!.extension!;
          selectedFileSize = selectedFile != null && selectedFile!.size != 0 ? "${selectedFile!.size.toString()} KB" : '';
          checkExtension(context);
          debugPrint("Web Selected File Name==> $selectedFileName");
          debugPrint("Web Selected File Extension==> $selectedFileExtension");
          if (selectedFile != null) {
            final Uint8List? bytes = selectedFile!.bytes;
            imageBase64 = base64Encode(bytes!);
          }
          notifyListeners();
        } else {
          selectedFilePath = selectedFile!.path!;
          selectedFileName = selectedFile!.name;
          selectedFileExtension = selectedFile!.extension!;
          selectedFileSize = selectedFile != null && selectedFile!.size != 0 ? "${selectedFile!.size.toString()} KB" : '';
          checkExtension(context);
          debugPrint("App Selected File Path==> $selectedFilePath");
          debugPrint("App Selected File Name==> $selectedFileName");
          debugPrint("App Selected File Extension==> $selectedFileExtension");
          notifyListeners();
          if (selectedFilePath != null) {
            final bytes = File(selectedFilePath!).readAsBytesSync();
            imageBase64 = base64Encode(bytes);
          }
        }
      }
      Loader.hide(context);
    } on PlatformException catch (e) {
      if (context.mounted) {
        Utils().showInfoMessage(context, AppString.warning, e.toString());
        Loader.hide(context);
      }
    }
  }

  void clearAddRecipeField() {
    selectCategoryDropDown = null;
    selectUnitDropDown = null;
    recipeNameController.clear();
    foodType = '';
    foodSubType = '';
    prepTime = '';
    hrController.clear();
    minController.clear();
    quantityController.clear();
    proteinController.clear();
    carbsController.clear();
    fatsController.clear();
    totalCaloriesController.clear();
    descController.clear();
    videoController.clear();
    clearFile();
    notifyListeners();
  }

  void addFavorites(context, Diet diet) {
    addFavoriteRecipe(context: context, diet: diet);
    newAddedRecipeDiet.dietList.forEach((element) {
      if (element.masterItemId == diet.masterItemId) {
        element.isFavorite = true;
      }
      notifyListeners();
    });
    recipeDiet.dietList.forEach((element) {
      if (element.masterItemId == diet.masterItemId) {
        element.isFavorite = true;
      }
      notifyListeners();
    });
    notifyListeners();
  }

  void removeFavorites(context, Diet diet) async {
    removeFavoriteRecipe(context: context, diet: diet);
    newAddedRecipeDiet.dietList.forEach((element) {
      if (element.masterItemId == diet.masterItemId) {
        element.isFavorite = false;
      }
      notifyListeners();
    });
    recipeDiet.dietList.forEach((element) {
      if (element.masterItemId == diet.masterItemId) {
        element.isFavorite = false;
      }
      notifyListeners();
    });
  }

  bool isLoadingMore = true;

  setLoadingMore(bool value) {
    isLoadingMore = value;
    notifyListeners();
  }

  final recipeScrollController = ScrollController();

  void paginateRecipe({required BuildContext context}) {
    recipeScrollController.addListener(() async {
      if (recipeScrollController.position.pixels == recipeScrollController.position.maxScrollExtent) {
        pageNo++;
        setLoadingMore(true);
        if (pageNo <= int.parse(recipeDiet.totalCount)) {
          await newDietItemListing(context: context);
        }
        if (int.parse(recipeDiet.totalCount) == recipeDiet.dietList.length || recipeDiet.dietList.isEmpty) {
          setLoadingMore(false);
          notifyListeners();
        }
      }
    });
    setLoadingMore(false);
    notifyListeners();
  }

  void searchRecipe({required BuildContext context}) {
    pageNo = 1;
    recipeDiet.dietList.clear();
    setLoadingMore(true);
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 150), () {
      if (searchController.text.trim().isNotEmpty) {
        newDietItemListing(context: context);
      }
    });
  }

  var prepTimeFilter = <Filter>[
    Filter(name: '<15 min', value: '<15', isSelected: false),
    Filter(name: '15-30 min', value: '15-30', isSelected: false),
    Filter(name: '30-45 min', value: '30-45', isSelected: false),
    Filter(name: '45+ min', value: '>45', isSelected: false),
  ];

  var calorieFilter = <Filter>[
    Filter(name: '0-200 ${AppString.kcal}', value: '0-200', isSelected: false),
    Filter(name: '200-500 ${AppString.kcal}', value: '200-500', isSelected: false),
    Filter(name: '500-800 ${AppString.kcal}', value: '500-800', isSelected: false),
    Filter(name: '800+ ${AppString.kcal}', value: '800+', isSelected: false),
  ];

  var foodTypeFilter = <Filter>[
    Filter(name: AppString.veg, value: '0', isSelected: false),
    Filter(name: AppString.nonVeg, value: '1', isSelected: false),
  ];

  var foodSubTypeFilter = <Filter>[
    Filter(name: AppString.raw, value: 'RAW', isSelected: false),
    Filter(name: AppString.cooked, value: 'COOKED', isSelected: false),
  ];

  void refreshList(Filter model) {
    recipeFilters.forEach(
      (element) {
        if (element == model) {
          element.isSelected = true;
        } else {
          element.isSelected = false;
        }
        notifyListeners();
      },
    );
  }

  void onRecipeFilter(BuildContext context, Filter model) {
    switch (model.value) {
      case "all":
        resetAllFilters();
        recipeDiet.dietList.clear();
        prepTimeFilter.forEach(
          (element) => element.isSelected = false,
        );
        foodTypeFilter.forEach(
          (element) => element.isSelected = false,
        );
        foodSubTypeFilter.forEach(
          (element) => element.isSelected = false,
        );
        calorieFilter.forEach(
          (element) => element.isSelected = false,
        );

        newDietItemListing(context: context);
        notifyListeners();
        break;
      case "foodType":
        showFilterSheet(
          context: context,
          onTap: (p0) {
            resetData();
            vegNonVeg = p0;
            refreshList(model);
            prepTimeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodSubTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            calorieFilter.forEach(
              (element) => element.isSelected = false,
            );
            newDietItemListing(context: context);
            notifyListeners();
          },
          onPopInvoked: (p0) {
            bool b = foodTypeFilter.any((element) => element.isSelected);
            recipeFilters.forEach((element) {
              if (element.value == 'foodType') {
                element.isSelected = b;
              }
            });
            notifyListeners();
          },
          list: foodTypeFilter,
          previousSelected: foodTypeFilter.firstWhereOrNull((element) => element.isSelected),
          title: AppString.foodType,
        );
        break;
      case "category":
        showCategoryTypeFilterSheet(
          context: context,
          onTap: (p0) {
            resetData();
            Navigator.pop(context);
            refreshList(model);
            prepTimeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodSubTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            calorieFilter.forEach(
              (element) => element.isSelected = false,
            );
            dietCategoryId = p0;
            newDietItemListing(context: context);
            notifyListeners();
          },
          onPopInvoked: (p0) {
            recipeFilters.forEach(
              (element) {
                if (element.value == 'category') {
                  element.isSelected = p0;
                }
              },
            );
            notifyListeners();
          },
        );
        break;
      case "favourites":
        resetData();
        prepTimeFilter.forEach(
          (element) => element.isSelected = false,
        );
        foodTypeFilter.forEach(
          (element) => element.isSelected = false,
        );
        foodSubTypeFilter.forEach(
          (element) => element.isSelected = false,
        );
        calorieFilter.forEach(
          (element) => element.isSelected = false,
        );
        refreshList(model);
        favorite = '1';
        newDietItemListing(context: context);
        notifyListeners();
        break;
      case "prepTime":
        showFilterSheet(
          context: context,
          onTap: (p0) {
            resetData();
            refreshList(model);
            foodTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodSubTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            calorieFilter.forEach(
              (element) => element.isSelected = false,
            );
            preparedTime = p0;
            notifyListeners();
            debugPrint('prepTime===>$prepTime');
            newDietItemListing(context: context);
            notifyListeners();
          },
          onPopInvoked: (p0) {
            bool b = prepTimeFilter.any((element) => element.isSelected);
            recipeFilters.forEach((element) {
              if (element.value == 'prepTime') {
                element.isSelected = b;
              }
            });
            notifyListeners();
          },
          list: prepTimeFilter,
          previousSelected: prepTimeFilter.firstWhereOrNull((element) => element.isSelected),
          title: AppString.prepTime,
        );
        break;
      case "calories":
        showFilterSheet(
          context: context,
          onTap: (p0) {
            resetData();
            refreshList(model);
            prepTimeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodSubTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            caloriesRange = p0;
            newDietItemListing(context: context);
            notifyListeners();
          },
          onPopInvoked: (p0) {
            bool b = calorieFilter.any((element) => element.isSelected);
            recipeFilters.forEach((element) {
              if (element.value == 'calories') {
                element.isSelected = b;
              }
            });
            notifyListeners();
          },
          previousSelected: calorieFilter.firstWhereOrNull((element) => element.isSelected),
          list: calorieFilter,
          title: AppString.calories,
        );
        break;
      case "foodSubType":
        showFilterSheet(
          context: context,
          onTap: (p0) {
            resetData();
            refreshList(model);
            prepTimeFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodTypeFilter.forEach(
              (element) => element.isSelected = false,
            );
            calorieFilter.forEach(
              (element) => element.isSelected = false,
            );
            foodSubType = p0;
            newDietItemListing(context: context);
            notifyListeners();
          },
          onPopInvoked: (p0) {
            bool b = foodSubTypeFilter.any((element) => element.isSelected);
            recipeFilters.forEach((element) {
              if (element.value == 'foodSubType') {
                element.isSelected = b;
              }
              {
                refreshList(model);
              }
            });
            notifyListeners();
          },
          list: foodSubTypeFilter,
          previousSelected: foodSubTypeFilter.firstWhereOrNull((element) => element.isSelected),
          title: AppString.foodSubType,
        );
        break;
    }
  }

  void clearVariable() {
    pageNo = 1;
    favorite = '';
    searchController.clear();
    startDate = startDateGet;
    endDate = endDateGet;
    dietCategoryId = '';
    vegNonVeg = '';
    foodSubType = '';
    favorite = '';
    preparedTime = '';
    caloriesRange = '';
    notifyListeners();
  }

  void resetData() {
    pageNo = 1;
    favorite = '';
    searchController.clear();
    startDate = startDateGet;
    endDate = endDateGet;
    dietCategoryId = '';
    vegNonVeg = '';
    foodSubType = '';
    favorite = '';
    preparedTime = '';
    caloriesRange = '';
    recipeDiet.dietList.clear();

    try {
      final dietViewModel = Provider.of<DietViewModel>(navigatorKey.currentState!.context, listen: false);
      dietViewModel.previousSelected = null;
      notifyListeners();
    } catch (_) {}
    notifyListeners();
  }

  void resetAllFilters() {
    resetData();
    recipeFilters = [
      Filter(name: AppString.all, value: 'all', isSelected: true),
      Filter(name: AppString.foodType, value: 'foodType', isSelected: false, isSpecial: true),
      Filter(name: AppString.category, value: 'category', isSelected: false, isSpecial: true),
      Filter(name: AppString.favourites, value: "favourites", isSelected: false),
      Filter(name: AppString.prepTime, value: 'prepTime', isSelected: false, isSpecial: true),
      Filter(name: AppString.calories, value: 'calories', isSelected: false, isSpecial: true),
      Filter(name: AppString.foodSubType, value: 'foodSubType', isSelected: false, isSpecial: true),
    ];
  }

  ///Api calls
  void parallelApiCall({required BuildContext context}) {
    searchController.clear();
    recipeDiet.dietList.clear();
    startDate = startDateGet;
    endDate = endDateGet;
    pageNo = 1;
    resetAllFilters();
    resetData();
    setLoadingMore(true);
    Future.wait([
      dietItemListingWeek(context: context),
      newDietItemListing(context: context),
      getBanners(),
    ]);
    paginateRecipe(context: context);
  }

  Future dietItemListingWeek({required BuildContext context}) async {
    try {
      setNewAddedLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().dietItemListingWeek,
        params: {
          "CustomerUserId": customerUserId,
          'PageNo': "1",
          "IsRecipe": "1",
          "StartDate": monday,
          "EndDate": sunday,
          "MealId": "0",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        newAddedRecipeDiet = recipeDietFromJson(jsonResponse.data!);
        notifyListeners();
        setNewAddedLoading(false);
      } else {
        setNewAddedLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('dietItemListingWeek=========>$e');
      setNewAddedLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future newDietItemListing({required BuildContext context}) async {
    try {
      setRecipeLoading(true);
      setLoadingMore(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().newDietItemListing,
        params: {
          "CustomerUserId": customerUserId,
          // "TrainerUserId": trainerUserId,
          'PageNo': "$pageNo",
          "IsRecipe": "1",
          "StartDate": startDate,
          "EndDate": endDate,
          "MealId": "0",
          "SearchTerm": searchController.text.trim(),
          "DietCategoryId": dietCategoryId,
          "FoodType": vegNonVeg,
          "FoodSubType": foodSubType,
          "Favorite": favorite,
          "PreparedTime": preparedTime,
          "CaloriesRange": caloriesRange,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        final dietListResp = List<Diet>.from(data["DietList"]!.map((x) => Diet.fromJson(x)));
        final t = data["TotalCount"];
        recipeDiet.totalCount = t;
        recipeDiet.dietList.addAll(dietListResp);
        notifyListeners();
        setRecipeLoading(false);
        setLoadingMore(false);
      } else {
        setRecipeLoading(false);
        setLoadingMore(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('newDietItemListing=========>$e');
      setRecipeLoading(false);
      setLoadingMore(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future recipeDetails({required BuildContext context, required String masterItemId}) async {
    try {
      setDetailsLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().recipeDetails,
        params: {
          "MasterItemId": masterItemId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = recipeDietFromJson(jsonResponse.data!);
        dietDetails = data.dietList.first;
        setDetailsLoading(false);
        notifyListeners();
      } else {
        setDetailsLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('recipeDetails=========>$e');
      setDetailsLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future fetchMealUnits({required BuildContext context}) async {
    try {
      ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
        path: ApiConstants().fetchMealUnits,
        params: {},
        cacheForTime: 12,
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final mealUnit = mealUnitsFromJson(jsonResponse.data!);
        if (mealUnit.mealUnits.isNotEmpty) {
          mealUnit.mealUnits.forEach((e) {
            selectUnitDownList.add(Filter(name: e.displayName, value: e.value));
            notifyListeners();
          });
        }
      }
    } catch (e) {
      debugPrint('fetchMealUnits=========>$e');
    }
  }

  Future fetchDietCategory({required BuildContext context}) async {
    try {
      ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
        path: ApiConstants().fetchDietCategory,
        params: {},
        cacheForTime: 12,
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        DietCategory categoryList = dietCategoryFromJson(jsonResponse.data!);
        if (categoryList.dietCategory != null) {
          categoryList.dietCategory?.forEach((e) {
            selectCategoryDropDownList.add(Filter(name: e.dietCategoryName?.capitalizeFirst ?? '', value: e.dietCategoryId ?? ""));
          });
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint('fetchDietCategory=========>$e');
    }
  }

  void validateAndAddRecipe(BuildContext context) async {
    if (recipeNameController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, 'Please enter the recipe name', color: Colors.amber);
      return;
    } else if (foodType.isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, 'Please select food type', color: Colors.amber);
      return;
    } else if (foodSubType.isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, 'Please select food sub type', color: Colors.amber);
      return;
    } else if (selectCategoryDropDown == null) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectCategory, color: Colors.amber);
      return;
    } else if (quantityController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterQuantity, color: Colors.amber);
      return;
    } else if (selectUnitDropDown == null) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectUnits, color: Colors.amber);
      return;
    } else if (isVersionEnable && quantityInVersion.text.isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterOneQuantity, color: Colors.amber);
      return;
    } else if (isVersionEnable && versionUnitDropDown == null) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectUnits, color: Colors.amber);
      return;
    } else if (proteinController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, "Please enter proteins in gram", color: Colors.amber);
      return;
    } else if (carbsController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, "Please enter carbs in gram", color: Colors.amber);
      return;
    } else if (fatsController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, "Please enter fats in gram", color: Colors.amber);
      return;
    } else if (totalCaloriesController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, "Please enter total calories", color: Colors.amber);
      return;
    } else if (videoController.text.trim().isNotEmpty && !videoController.text.contains('http')) {
      Utils().showErrorMessage(context, AppString.warning, "Please enter valid link", color: Colors.amber);
      return;
    }
    final hrs = double.tryParse(hrController.text.trim()) ?? 0.0;
    final mins = double.tryParse(minController.text.trim()) ?? 0.0;
    final totalTime = hrs * 60 + mins;
    if (totalTime > 0) {
      prepTime = totalTime.toStringAsFixed(2);
    }
    await addMasterMealItems(context: context);
  }

  Future addMasterMealItems({required BuildContext context}) async {
    try {
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addMasterMealItems,
        params: {
          "TrainerUserId": trainerUserId,
          "CustomerUserId": customerUserId,
          "TrainerId": trainerId,
          "ItemName": recipeNameController.text.trim().capitalizeFirst,
          "FoodType": foodType,
          "FoodSubType": foodSubType,
          "DietCategoryId": selectCategoryDropDown?.value ?? '',
          "PrepTime": prepTime,
          "Quantity": quantityController.text.trim(),
          "QuantityUnits": selectUnitDropDown?.value ?? "",
          "ProtiensInGms": proteinController.text.trim(),
          "CarbsInGms": carbsController.text.trim(),
          "FatsInGms": fatsController.text.trim(),
          "Calories": totalCaloriesController.text.trim(),
          "Notes": descController.text.trim(),
          "VideoLink": videoController.text.trim(),
          "Image": imageBase64,
          "Extension": selectedFileExtension ?? "",
          "IsRecipe": "1",
          "PDFLink": "",
          "QuantityInMl": versionUnitDropDown?.value == 'ml' ? quantityInVersion.text.trim() : "",
          "QuantityInGms": versionUnitDropDown?.value == 'gm' ? quantityInVersion.text.trim() : "",
          "PrimarySource": "PROTIEN",
          "ItemId": "",
          "FibersInGms": "",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        Navigator.pop(context);
        clearAddRecipeField();
        resetAllFilters();
        Utils().showSuccessMessage(context, AppString.successMsg, "Recipe added successfully!");
        parallelApiCall(context: context);
        notifyListeners();
      } else {
        Loader.hide(context);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('addMasterMealItems=========>$e');
      Loader.hide(context);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  void addFavoriteRecipe({required BuildContext context, required Diet diet}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().addFavoriteRecipe,
        params: {"CustomerUserId": customerUserId, "MasterItemId": diet.masterItemId, "IsRecipe": "1"},
      );
    } catch (e) {
      debugPrint('addFavoriteRecipe=========>$e');
    }
  }

  void removeFavoriteRecipe({required BuildContext context, required Diet diet}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().removeFavoriteRecipe,
        params: {"CustomerUserId": customerUserId, "MasterItemId": diet.masterItemId, "IsRecipe": "1"},
      );
    } catch (e) {
      debugPrint('removeItemFavoriteExercise=========>$e');
    }
  }

  Future customerTrainerUser({required BuildContext context}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerTrainerUser,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final data = jsonDecode(jsonResponse.data!);
        trainerUserId = data['TrainerUserId'];
        debugPrint('trainerUserId=========>$trainerUserId');
      }
      notifyListeners();
    } catch (e) {
      debugPrint('customerTrainerUser=========>$e');
    }
  }

  ///------------------------------------Ad Banners-----------------------------------------------------///

  AdvertisementContent advertisementContent = AdvertisementContent();
  bool get isContentAvailable=> advertisementContent.carouselContent.isNotEmpty;
  Future<void> getBanners() async {
    try {
      advertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'RECIPES_LIST');
    } catch (_) {}
  }
}

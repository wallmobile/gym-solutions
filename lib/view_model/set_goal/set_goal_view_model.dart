import 'dart:convert';
import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/confirmation_pop_up.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';

import '../../model/api_response_model.dart';
import '../../model/dashboard/new_workout/filter.dart';
import '../../model/set_goal/activity_level_model.dart';
import '../../model/set_goal/body_fat_model.dart';
import '../../model/set_goal/food_type_model.dart';
import '../../model/set_goal/gender_model.dart';
import '../../model/set_goal/goal_model.dart';
import '../../model/set_goal/pace_model.dart';
import '../../model/set_goal/set_goal_model.dart';
import '../../network/api_constants.dart';
import '../../network/network_manager.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/data_persistence.dart';
import '../../utils/utils.dart';
import '../../view/dashboard/home/normal_bottom_navigation_bar.dart';
import '../../view/set_goal/select_activity_level.dart';
import '../../view/set_goal/select_age.dart';
import '../../view/set_goal/select_body_fat.dart';
import '../../view/set_goal/select_food_type.dart';
import '../../view/set_goal/select_gender.dart';
import '../../view/set_goal/select_goal.dart';
import '../../view/set_goal/select_height.dart';
import '../../view/set_goal/select_pace.dart';
import '../../view/set_goal/select_target_weight.dart';
import '../../view/set_goal/select_weight.dart';
import '../../view/set_goal/select_workout_days.dart';

class SetGoalViewModel extends ChangeNotifier {
  PageController? _controller;
  PageController? get controller => _controller;

  List<Widget> _pages = [];
  List<Widget> get pages => _pages;

  int _totalPage = 0;
  int get totalPage => _totalPage;

  int _currentPage = 0;
  int get currentPage => _currentPage;

  List<int> _ageList = [];
  List<int> get ageList => _ageList;

  List<int> _weightList = [];
  List<int> get weightList => _weightList;

  List<int> _decimalList = [];
  List<int> get decimalList => _decimalList;

  List<int> _noWorkoutDaysList = [];
  List<int> get noWorkoutDaysList => _noWorkoutDaysList;

  List<int> _heightList = [];
  List<int> get heightList => _heightList;

  int _goalAchieveDays = 0;
  int get goalAchieveDays => _goalAchieveDays;

  int _selectedAge = 30;
  int get selectedAge => _selectedAge;

  int _selectedWeight = 50;
  int get selectedWeight => _selectedWeight;

  int _selectedDecimalWeight = 0;
  int get selectedDecimalWeight => _selectedDecimalWeight;

  double _preferredTargetWeight = 50;
  double get preferredTargetWeight => _preferredTargetWeight;

  int _selectedTargetWeight = 50;
  int get selectedTargetWeight => _selectedTargetWeight;

  int _selectedDecimalTargetWeight = 50;
  int get selectedDecimalTargetWeight => _selectedDecimalTargetWeight;

  int _selectedNoWorkoutDay = 3;
  int get selectedNoWorkoutDay => _selectedNoWorkoutDay;

  int _selectedHeightFeet = 5;
  int get selectedHeightFeet => _selectedHeightFeet;

  int _selectedHeightInches = 5;
  int get selectedHeightInches => _selectedHeightInches;

  bool _isSignUpFlow = false;
  bool get isSignUpFlow => _isSignUpFlow;

  late SetGoalModel _setGoalData;
  SetGoalModel get seGoalData => _setGoalData;

  bool _loading = true;
  bool get loading => _loading;

  DateTime? selectedGoalStartDateTime;
  String? selectedGoalStartDate;

  TextEditingController setGoalNoOfDaysController = TextEditingController();

  TextEditingController setManualCaloriesConsumptionController = TextEditingController();
  TextEditingController setManualCaloriesBurnController = TextEditingController();
  // String noOfDay = '';
  bool setManualCaloriesConsumption = false, setManualCaloriesBurn = false;

  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  // setNoOfDay({bool notify = false, result}) {
  //   if (result['LossWeightInKg'] != null && result['LossWeightInKg'] > 0) {
  //     gainOrLooseKg = unitsFormatDec(result['LossWeightInKg'].toString());
  //     title = ' days, you will lose';
  //   } else if (result['GainWeightInKg'] != null && result['GainWeightInKg'] > 0) {
  //     gainOrLooseKg = unitsFormatDec(result['GainWeightInKg'].toString());
  //     title = ' days, you will gain ';
  //   }
  //   print('title ===>$gainOrLooseKg $title');
  //   if (notify) {
  //     notifyListeners();
  //   }else{
  //     setGoalNoOfDaysController.text = goalAchieveDays.toString();
  //   }
  // }

  bool _isDetailsSave = false;
  bool get isDetailsSave => _isDetailsSave;
  setDetailsLoading(bool loading) {
    _isDetailsSave = loading;
    notifyListeners();
  }

  initMethod({required bool isSignUpFlow}) async {
    try {
      selectedGoalStartDate = null;
      setGoalNoOfDaysController.text = "";
      setManualCaloriesConsumptionController.text = "";
      setManualCaloriesBurnController.text = "";
      setManualCaloriesConsumption = true;
      setManualCaloriesBurn = true;

      String customerGender = await retrieveStringFromSharedPreferences("CUSTOMER_GENDER") ?? "";

      _isSignUpFlow = isSignUpFlow;
      _pages = [];

      if (customerGender.toString().toLowerCase() == "other" || customerGender.isEmpty) {
        _pages.add(const SelectGender());
      }

      _pages.add(const SelectAge());
      _pages.add(const SelectWeight());
      _pages.add(const SelectHeight());
      _pages.add(const SelectBodyFat());
      _pages.add(const SelectGoal());
      _pages.add(const SelectTargetWeight());
      _pages.add(const SelectPace());
      _pages.add(const SelectActivityLevel());
      _pages.add(const SelectFoodType());
      _pages.add(const SelectWorkoutDays());

      _currentPage = 0;
      _totalPage = pages.length;

      _controller = null;
      _controller = PageController(initialPage: currentPage);

      _setGoalData = SetGoalModel();

      dynamic data = jsonDecode(getJsonData());
      _setGoalData = SetGoalModel.fromJson(data);

      for (GenderModel data in (_setGoalData.gender ?? [])) {
        if ((data.value ?? "").toUpperCase() == customerGender.toUpperCase()) {
          data.isSelected = true;
        }
      }

      _ageList = [];
      _ageList = List<int>.generate(121, (index) => index + 10);

      _decimalList = [];
      _decimalList = List<int>.generate(10, (index) => index);

      _weightList = [];
      _weightList = List<int>.generate(183, (index) => index + 18);

      _noWorkoutDaysList = [];
      _noWorkoutDaysList = List<int>.generate(7, (index) => index + 1);

      _heightList = [];
      _heightList = List<int>.generate(12, (index) => index);

      setLoading(false);
    } catch (e) {
      mujjafarLog(e.toString());
    }

    notifyListeners();
  }

  goToNextPage() {
    if (currentPage < totalPage) {
      _currentPage++;
      controller?.animateToPage(currentPage, duration: const Duration(milliseconds: 300), curve: Curves.linear);

      notifyListeners();
    }
  }

  goToPreviousPage() {
    if (currentPage != 0) {
      _currentPage--;
      controller?.animateToPage(currentPage, duration: const Duration(milliseconds: 300), curve: Curves.linear);

      notifyListeners();
    }
  }

  setSelectedGender(int pos) {
    for (int i = 0; i < (_setGoalData.gender ?? []).length; i++) {
      if (i == pos) {
        _setGoalData.gender?[i].isSelected = !_setGoalData.gender![i].isSelected;
      } else {
        _setGoalData.gender?[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  setSelectedAge(int age) {
    _selectedAge = age;
    notifyListeners();
  }

  setSelectedWeight(int weight, int decimalWeight) {
    _selectedWeight = weight;
    _selectedDecimalWeight = decimalWeight;

    notifyListeners();
  }

  setSelectedHeight(int heightFeet, int heightInches) {
    _selectedHeightFeet = heightFeet;
    _selectedHeightInches = heightInches;
    notifyListeners();
  }

  setBodyFatModel(int pos) {
    for (int i = 0; i < (_setGoalData.bodyFat ?? []).length; i++) {
      if (i == pos) {
        _setGoalData.bodyFat?[i].isSelected = !_setGoalData.bodyFat![i].isSelected;
      } else {
        _setGoalData.bodyFat?[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  setGoalModel(int pos) {
    for (int i = 0; i < (_setGoalData.goal ?? []).length; i++) {
      if (i == pos) {
        _setGoalData.goal?[i].isSelected = !_setGoalData.goal![i].isSelected;
      } else {
        _setGoalData.goal?[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  showOrHideTargetWeightPace() {
    String selectedGoal = seGoalData.goal?.firstWhere((goal) => goal.isSelected, orElse: () => GoalModel(value: '')).value ?? '';
    int pos = 0;

    if (selectedGoal == "WEIGHTMAINTENANCE") {
      if (_pages.any((widget) => widget.runtimeType == SelectTargetWeight)) {
        pos = _pages.indexWhere((widget) => widget.runtimeType == SelectTargetWeight);
        _pages.removeAt(pos);
      }
      if (_pages.any((widget) => widget.runtimeType == SelectPace)) {
        pos = _pages.indexWhere((widget) => widget.runtimeType == SelectPace);
        _pages.removeAt(pos);
      }
    } else {
      if (!_pages.any((widget) => widget.runtimeType == SelectTargetWeight)) {
        pos = _pages.indexWhere((widget) => widget.runtimeType == SelectGoal);
        _pages.insert(pos + 1, const SelectTargetWeight());
      }
      if (!_pages.any((widget) => widget.runtimeType == SelectPace)) {
        pos = _pages.indexWhere((widget) => widget.runtimeType == SelectTargetWeight);
        _pages.insert(pos + 1, const SelectPace());
      }
    }

    _totalPage = _pages.length;

    notifyListeners();
  }

  setPaceModel(int pos) {
    for (int i = 0; i < (_setGoalData.pace ?? []).length; i++) {
      if (i == pos) {
        _setGoalData.pace?[i].isSelected = !_setGoalData.pace![i].isSelected;
      } else {
        _setGoalData.pace?[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  setFoodModel(int pos) {
    for (int i = 0; i < (_setGoalData.foodType ?? []).length; i++) {
      if (i == pos) {
        _setGoalData.foodType?[i].isSelected = !_setGoalData.foodType![i].isSelected;
      } else {
        _setGoalData.foodType?[i].isSelected = false;
      }
    }

    notifyListeners();
  }

  setSelectedTargetWeight(int weight, int decimalWeight) {
    _selectedTargetWeight = weight;
    _selectedDecimalTargetWeight = decimalWeight;
    notifyListeners();
  }

  setActivityLevelModel(int pos) {
    for (int i = 0; i < (_setGoalData.activityLevel ?? []).length; i++) {
      if (i == pos) {
        _setGoalData.activityLevel?[i].isSelected = !_setGoalData.activityLevel![i].isSelected;
      } else {
        _setGoalData.activityLevel?[i].isSelected = false;
      }

      if (_setGoalData.activityLevel![i].isSelected) {
        if (_setGoalData.activityLevel![i].value == "VERYACTIVE" || _setGoalData.activityLevel![i].value == "EXTREMELYACTIVE") {
          _selectedNoWorkoutDay = 6;
        } else {
          _selectedNoWorkoutDay = 3;
        }
      }
    }

    notifyListeners();
  }

  setSelectedNoOfWorkoutDay(int noOfWorkoutDay) {
    _selectedNoWorkoutDay = noOfWorkoutDay;
    notifyListeners();
  }

  setManualCaloriesConsumptionValue(bool value) {
    setManualCaloriesConsumption = value;
    notifyListeners();
  }

  setSelectedGoalStartDateTime(DateTime value) {
    selectedGoalStartDateTime = value;
    selectedGoalStartDate = DateFormat("dd/MM/yyyy").format(value);
    notifyListeners();
  }

  setManualCaloriesBurnValue(bool value) {
    setManualCaloriesBurn = value;
    notifyListeners();
  }

  getJsonData() {
    return '''
    {
      "gender": [
      {
        "title": "${AppString.male}",
        "value": "MALE",
        "image": "${AppString.maleImg}"
      },
      {
        "title": "${AppString.female}",
        "value": "FEMALE",
        "image": "${AppString.femaleImg}"
      }
    ],
    "bodyFat": [
      {
        "maleTitle": "8%",
        "maleFatPercentage": 8,
        "maleImg": "${AppString.maleEightPercentBodyFatImg}",
        "femaleTitle": "12%",
        "femaleFatPercentage": 12,
        "femaleImg": "${AppString.femaleTwelvePercentBodyFatImg}"
      },
      {
        "maleTitle": "10%",
        "maleFatPercentage": 10,
        "maleImg": "${AppString.maleTenPercentBodyFatImg}",
        "femaleTitle": "15%",
        "femaleFatPercentage": 15,
        "femaleImg": "${AppString.femaleFifteenPercentBodyFatImg}"
      },
      {
        "maleTitle": "15%",
        "maleFatPercentage": 15,
        "maleImg": "${AppString.maleFifteenPercentBodyFatImg}",
        "femaleTitle": "20%",
        "femaleFatPercentage": 20,
        "femaleImg": "${AppString.femaleTwentyPercentBodyFatImg}"
      },
      {
        "maleTitle": "20%",
        "maleFatPercentage": 20,
        "maleImg": "${AppString.maleTwentyPercentBodyFatImg}",
        "femaleTitle": "25%",
        "femaleFatPercentage": 25,
        "femaleImg": "${AppString.femaleTwentyFivePercentBodyFatImg}"
      },
      {
        "maleTitle": "25%",
        "maleFatPercentage": 25,
        "maleImg": "${AppString.maleTwentyFivePercentBodyFatImg}",
        "femaleTitle": "30%",
        "femaleFatPercentage": 30,
        "femaleImg": "${AppString.femaleThirtyPercentBodyFatImg}"
      },
      {
        "maleTitle": "30%",
        "maleFatPercentage": 30,
        "maleImg": "${AppString.maleThirtyPercentBodyFatImg}",
        "femaleTitle": "35%",
        "femaleFatPercentage": 35,
        "femaleImg": "${AppString.femaleThirtyFivePercentBodyFatImg}"
      },
      {
        "maleTitle": "35%",
        "maleFatPercentage": 35,
        "maleImg": "${AppString.maleThirtyFivePercentBodyFatImg}",
        "femaleTitle": "40%",
        "femaleFatPercentage": 40,
        "femaleImg": "${AppString.femaleFortyPercentBodyFatImg}"
      },
      {
        "maleTitle": "40%",
        "maleFatPercentage": 40,
        "maleImg": "${AppString.maleFortyPercentBodyFatImg}",
        "femaleTitle": "45%",
        "femaleFatPercentage": 45,
        "femaleImg": "${AppString.femaleFortyFivePercentBodyFatImg}"
      }
    ],
    "goal": [
        {
            "title": "${AppString.weightMuscleGain}",
            "value": "WEIGHTGAIN"
        },
        {
            "title": "${AppString.weightLoss}",
            "value": "WEIGHTLOSS"
        },
        {
            "title": "${AppString.weightMaintenance}",
            "value": "WEIGHTMAINTENANCE"
        }
    ],
    "pace": [
        {
            "title": "${AppString.paceZeroPointFive}",
            "value": 0.5
        },
        {
            "title": "${AppString.paceOne}",
            "value": 1
        }
    ],
    "activityLevel": [
        {
            "title": "${AppString.sedentary}",
            "subTitle": "${AppString.sedentarySubTitle}",
            "value": "SEDENTARY",
            "itemValue": 1.2
        },
        {
            "title": "${AppString.lightlyActive}",
            "subTitle": "${AppString.lightlyActiveSubTitle}",
            "value": "LIGHTLYACTIVE",
            "itemValue": 1.375  
        },
        {
            "title": "${AppString.moderatelyActive}",
            "subTitle": "${AppString.moderatelyActiveSubTitle}",
            "value": "MODERATELYACTIVE",
            "itemValue": 1.55
        },
        {
            "title": "${AppString.veryActive}",
            "subTitle": "${AppString.veryActiveSubTitle}",
            "value": "VERYACTIVE",
            "itemValue": 1.725
        },
        {
            "title": "${AppString.extremelyActive}",
            "subTitle": "${AppString.extremelyActiveSubTitle}",
            "value": "EXTREMELYACTIVE",
            "itemValue": 1.9
        }
    ], 
    "foodType": [
        {
            "title": "${AppString.veg}",
            "value": "VEG"
        },
        {
            "title": "${AppString.nonVeg}",
            "value": "NONVEG"  
        },
        {
            "title": "${AppString.vegnon}",
            "value": "VEGNONVEG"  
        },
        {
            "title": "${AppString.vegan}",
            "value": "VEGAN"
        },
        {
            "title": "${AppString.eggeterian}",
            "value": "EGGETERIAN"
        }
    ]
  }
  ''';
  }

  convertHeightToCm({required int feet, required int inches}) {
    double feetCm = feet * 30.48;
    double inchesCm = inches * 2.54;

    return (feetCm + inchesCm);
  }

  convertCmToMeter({required double heightInCm}) {
    return (heightInCm / 100);
  }

  setPreferredTargetWeight() {
    double temp = convertHeightToCm(
      feet: _selectedHeightFeet,
      inches: _selectedHeightInches,
    );

    _preferredTargetWeight = temp - 100;

    String convertedWeight;
    try {
      convertedWeight = _preferredTargetWeight.toStringAsFixed(1);
    } catch (e) {
      convertedWeight = _preferredTargetWeight.toString();
    }

    if (convertedWeight.toString().contains('.')) {
      dynamic data = convertedWeight.toString().split('.');
      _selectedTargetWeight = int.parse(data[0].toString());
      _selectedDecimalTargetWeight = int.parse(data[1].toString());
    } else {
      _selectedTargetWeight = int.parse(convertedWeight.toString());
    }

    notifyListeners();
  }

  calculate() {
    Map<String, dynamic> params = {};

    params['gender'] = seGoalData.gender?.firstWhere((gender) => gender.isSelected, orElse: () => GenderModel(value: "FEMALE")).title ?? "FEMALE";

    params['Age'] = selectedAge.toString();
    params['WeightInKG'] = '$selectedWeight.$selectedDecimalWeight';
    params['HeightInCM'] = convertHeightToCm(feet: selectedHeightFeet, inches: selectedHeightInches);
    params['HeightInMeter'] = params['HeightInCM'] / 100;
    params['HeightInFeet'] = selectedHeightFeet;
    params['HeightInInches'] = selectedHeightInches;

    params['Bmi'] = double.parse(params['WeightInKG'].toString()) / (double.parse(params['HeightInMeter'].toString()) * double.parse(params['HeightInMeter'].toString()));

    if (params['Bmi'] < 16) {
      params['Bmi_Category'] = 'Severely Underweight';
      params['Bmi_Category_Color'] = 0xffffe189;
    } else if (params['Bmi'] >= 16 && params['Bmi'] < 18.4) {
      params['Bmi_Category'] = 'Underweight';
      params['Bmi_Category_Color'] = 0xfffde28b;
    } else if (params['Bmi'] >= 18.5 && params['Bmi'] < 24.9) {
      params['Bmi_Category'] = 'Normal';
      params['Bmi_Category_Color'] = 0xff8ad580;
    } else if (params['Bmi'] >= 25 && params['Bmi'] < 29.9) {
      params['Bmi_Category'] = 'Overweight';
      params['Bmi_Category_Color'] = 0xffffb448;
    } else if (params['Bmi'] >= 30 && params['Bmi'] < 34.9) {
      params['Bmi_Category'] = 'Moderately Obese';
      params['Bmi_Category_Color'] = 0xffff6963;
    } else if (params['Bmi'] >= 35 && params['Bmi'] < 39.9) {
      params['Bmi_Category'] = 'Severely Obese';
      params['Bmi_Category_Color'] = 0xffff6b61;
    } else {
      params['Bmi_Category'] = 'Morbidly Obese';
      params['Bmi_Category_Color'] = 0xffff6b61;
    }

    if (params['gender'].toLowerCase() == "male") {
      params['BodyFatPercent'] = seGoalData.bodyFat?.firstWhere((bodyFat) => bodyFat.isSelected, orElse: () => BodyFatModel(maleFatPercentage: 0)).maleFatPercentage ?? 0;

      params['BMR'] = (10 * (double.parse(params['WeightInKG']))) + (6.25 * double.parse(params['HeightInCM'].toString())) - (5 * (int.parse(params['Age']))) + 5;
    } else {
      params['BodyFatPercent'] = seGoalData.bodyFat?.firstWhere((bodyFat) => bodyFat.isSelected, orElse: () => BodyFatModel(femaleFatPercentage: 0)).femaleFatPercentage ?? 0;

      params['BMR'] = (10 * (double.parse(params['WeightInKG']))) + (6.25 * double.parse(params['HeightInCM'].toString())) - (5 * (int.parse(params['Age']))) - 161;
    }

    params['FitnessGoal'] = seGoalData.goal?.firstWhere((goal) => goal.isSelected, orElse: () => GoalModel(value: '')).value ?? '';

    params['TargetWeightInKG'] = '$selectedTargetWeight.$selectedDecimalTargetWeight';

    if (double.parse(params['TargetWeightInKG']) < double.parse(params['WeightInKG'])) {
      params['LossWeightInKg'] = (double.parse(params['WeightInKG']) - double.parse(params['TargetWeightInKG'])).roundToDouble();
    } else {
      params['GainWeightInKg'] = (double.parse(params['TargetWeightInKG']) - double.parse(params['WeightInKG'])).roundToDouble();
    }

    params['WeightChangePace'] = seGoalData.pace?.firstWhere((pace) => pace.isSelected, orElse: () => PaceModel(value: 0.5)).value ?? 0.5;

    if (params['LossWeightInKg'] != null) {
      _goalAchieveDays = ((double.parse(params['LossWeightInKg'].toString()) / double.parse(params['WeightChangePace'].toString())) * 7).round();
      params['GoalAchieveDays'] = goalAchieveDays;
    } else if (params['GainWeightInKg'] != null) {
      _goalAchieveDays = ((double.parse(params['GainWeightInKg'].toString()) / double.parse(params['WeightChangePace'].toString())) * 7).round();
      params['GoalAchieveDays'] = goalAchieveDays;
    }

    params['ActivityLevel'] = seGoalData.activityLevel?.firstWhere((activityLevel) => activityLevel.isSelected, orElse: () => ActivityLevelModel(value: '')).value ?? '';

    params['WorkoutDaysCount'] = selectedNoWorkoutDay;

    params['FoodPreference'] = seGoalData.foodType?.firstWhere((foodType) => foodType.isSelected, orElse: () => FoodTypeModel(value: '')).value ?? '';

    params['Tdee'] = params['BMR'] * (seGoalData.activityLevel?.firstWhere((activityLevel) => activityLevel.isSelected, orElse: () => ActivityLevelModel(itemValue: 0)).itemValue ?? 0);

    String goalValue = seGoalData.goal?.firstWhere((goal) => goal.isSelected, orElse: () => GoalModel(title: '')).title ?? '';

    if (goalValue == AppString.weightMuscleGain) {
      if (params['WeightChangePace'] == 0.5) {
        params['CalorieConsumptionTarget'] = params['Tdee'] + 300;
      } else {
        params['CalorieConsumptionTarget'] = params['Tdee'] + 500;
      }
    } else if (goalValue == AppString.weightLoss) {
      if (params['WeightChangePace'] == 0.5) {
        params['CalorieConsumptionTarget'] = params['Tdee'] - 300;
      } else {
        params['CalorieConsumptionTarget'] = params['Tdee'] - 500;
      }
    } else {
      params['TargetWeightInKG'] = "";
      params['WeightChangePace'] = "";
      params['CalorieConsumptionTarget'] = params['Tdee'];
    }

    params['WeeklyCalorieConsumed'] = params['CalorieConsumptionTarget'] * 7;

    params['CaloriesBurned'] = params['Tdee'] - (params['BMR'] + ((params['Tdee'] * 15) / 100));

    params['WeeklyCalorieBurned'] = params['CaloriesBurned'] * params['WorkoutDaysCount'];

    setGoalStartDate();
    params['GoalStartDate'] = goalStartDate;
    log("Data params-${params.toString()}");

    return params;
  }

  String goalStartDate = '';

  void setGoalStartDate() {
    if ((selectedGoalStartDate ?? "").isNotEmpty) {
      goalStartDate = DateFormat("yyyy-MM-dd").format(selectedGoalStartDateTime ?? DateTime.now());
    } else {
      goalStartDate = DateFormat("yyyy-MM-dd").format(DateTime.now());
    }
  }

  void updateGoal(BuildContext context, Map<String, dynamic> params) async {
    String customerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID") ?? "";
    setGoalStartDate();
    String weeklyCaloriesBurnt = '';
    String weeklyCaloriesConsumed = '';
    if (setManualCaloriesConsumption && setManualCaloriesConsumptionController.text.isNotEmpty) {
      double d = double.parse(setManualCaloriesConsumptionController.text) * params['WorkoutDaysCount'];
      weeklyCaloriesConsumed = unitsFormatDec(d.toStringAsFixed(2));
    } else {
      weeklyCaloriesConsumed = unitsFormatDec(params['WeeklyCalorieConsumed'].toString());
    }

    if (setManualCaloriesBurn && setManualCaloriesBurnController.text.isNotEmpty) {
      double d = double.parse(setManualCaloriesBurnController.text) * params['WorkoutDaysCount'];
      weeklyCaloriesBurnt = unitsFormatDec(d.toStringAsFixed(2));
    } else {
      weeklyCaloriesBurnt = unitsFormatDec(params['WeeklyCalorieBurned'].toString());
    }
    Loader.show(context);
    ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
      path: ApiConstants().setGoalProfileUrl,
      params: {
        "CustomerUserId": customerUserId,
        "Age": params['Age'].toString(),
        "WeightInKG": params['WeightInKG'].toString(),
        "HeightInCM": unitsFormatDec(params['HeightInCM'].toString()),
        "HeightInFeet": params['HeightInFeet'].toString(),
        "HeightInInches": params['HeightInInches'].toString(),
        "BodyFatPercent": params['BodyFatPercent'].toString(),
        "FitnessGoal": params['FitnessGoal'].toString(),
        "TargetWeightInKG": params['TargetWeightInKG'].toString(),
        "WeightChangePace": params['WeightChangePace'].toString(),
        "ActivityLevel": params['ActivityLevel'].toString(),
        "WorkoutDaysCount": params['WorkoutDaysCount'].toString(),
        "FoodPreference": params['FoodPreference'].toString(),
        "BMI": unitsFormatDec(params['Bmi'].toString()),
        "BMR": unitsFormatDec(params['BMR'].toString()),
        "CalorieConsumptionTarget": setManualCaloriesConsumption && setManualCaloriesConsumptionController.text.isNotEmpty
            ? unitsFormatDec(double.parse(setManualCaloriesConsumptionController.text).toString())
            : unitsFormatDec(params['CalorieConsumptionTarget'].toString()),
        "CaloriesBurnTarget": setManualCaloriesBurn && setManualCaloriesBurnController.text.isNotEmpty
            ? unitsFormatDec(double.parse(setManualCaloriesBurnController.text).toString())
            : unitsFormatDec(params['CaloriesBurned'].toString()),
        "WeeklyCaloriesConsumed": weeklyCaloriesConsumed,
        "WeeklyCaloriesBurnt": weeklyCaloriesBurnt,
        "GoalStartDate": goalStartDate,
        "GoalAchieveDays": setGoalNoOfDaysController.text.trim(),
      },
    );

    if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      Loader.hide(context);
      if (context.mounted) {
        showConfirmationPopup(
            context: context,
            onConfirm: () async {
              setGoalNoOfDaysController.clear();
              String trainerId = await retrieveStringFromSharedPreferences("TRAINER_ID") ?? "";
              nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: customerUserId, trainerId: trainerId));
            },
            isConfirmOnly: false,
            confirmText: AppString.okay,
            title: "${AppString.congratulations}!",
            subTitle: AppString.customerFitnessGoalStoreSuccessfully,
            showGif: true
            // imagePath: AppString.successCheckSvg,
            );
      }
      setDetailsLoading(false);
    } else {
      Loader.hide(context);
      setDetailsLoading(false);
      if (context.mounted) {
        Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
      }
    }
  }

  unitsFormatDec(String? value) {
    try {
      var newValue = NumberFormat("###,###.0#", "en_US");
      return newValue.format(double.parse(value!)).toString();
    } catch (e) {
      return value;
    }
  }

  clearData() {
    _controller?.dispose();
    _controller = null;
    _loading = true;
  }

  (String, Color, int, double, double, double, double) bmiColor(String value) {
    try {
      /// name color angle left right bottom top
      final d = double.tryParse(value) ?? 0.0;
      if (d < 18.5) {
        return (AppString.underWeight, Colors.blue, -85, 0.0, 20.0, 0.0, -10.0);
      } else if (d > 18.5 && d < 24.9) {
        return (AppString.normal, AppColors.greenColor, -40, 0.0, 10.0, 10.0, 0.0);
      } else if (d < 29.9 && d > 24.9) {
        return (AppString.overWeight, Colors.amber, 0, 0.0, 0.0, 20.0, -4.0);
      } else if (d > 29.9 && d < 34.9) {
        return (AppString.obese, AppColors.redCherry.withValues(alpha:.5), 50, 10.0, 0.0, 20.0, -4.0);
      } else if (d > 34.9) {
        return (AppString.extremelyObese, AppColors.redCherry, 75, 20.0, 0.0, 10.0, 0.0);
      }
      return (AppString.normal, AppColors.greenColor, -40, 0.0, 10.0, 10.0, 0.0);
    } catch (_) {
      return (AppString.normal, AppColors.greenColor, -40, 0.0, 10.0, 10.0, 0.0);
    }
  }

  ///<--------------------------------- Goal & Prferences -------------------------------------------->///

  final calorieConsumedController = TextEditingController();
  final calorieBurnedController = TextEditingController();
  final targetWeightController = TextEditingController();
  final achieveGoalDaysController = TextEditingController();

  Filter? fitnessGoalDropDown;

  var fitnessGoalList = [
    Filter(name: AppString.weightMuscleGain, value: 'WEIGHTGAIN'),
    Filter(name: AppString.weightLoss, value: 'WEIGHTLOSS'),
    Filter(name: AppString.weightMaintenance, value: 'WEIGHTMAINTENANCE'),
  ];

  void fitnessGoalDropDownChanged(Filter? newValue) {
    if (newValue == null || fitnessGoalDropDown == newValue) return;
    fitnessGoalDropDown = newValue;
    notifyListeners();
  }

  Filter? noOfDaysDropDown;

  var noOfDaysList = [
    Filter(name: "1", value: "1"),
    Filter(name: "2", value: "2"),
    Filter(name: "3", value: "3"),
    Filter(name: "4", value: "4"),
    Filter(name: "5", value: "5"),
    Filter(name: "6", value: "6"),
    Filter(name: "7", value: "7"),
  ];

  void noOfDaysDropDownChanged(Filter? newValue) {
    if (newValue == null || noOfDaysDropDown == newValue) return;
    noOfDaysDropDown = newValue;
    notifyListeners();
  }

  Filter? foodPrefDropDown;

  var foodPrefList = [
    Filter(name: AppString.veg, value: 'VEG'),
    Filter(name: AppString.nonVeg, value: 'NONVEG'),
    Filter(name: AppString.vegan, value: 'VEGAN'),
    Filter(name: AppString.eggeterian, value: 'EGGETERIAN'),
  ];

  void foodPrefDropDownChanged(Filter? newValue) {
    if (newValue == null || foodPrefDropDown == newValue) return;
    foodPrefDropDown = newValue;
    notifyListeners();
  }

  void clearFields() {
    calorieConsumedController.clear();
    calorieBurnedController.clear();
    targetWeightController.clear();
    achieveGoalDaysController.clear();
    fitnessGoalDropDown = null;
    noOfDaysDropDown = null;
    foodPrefDropDown = null;
    notifyListeners();
  }

  void addManuallyGoalPref(BuildContext context) async {
    try {
      if (calorieConsumedController.text.trim().isEmpty) {
        Utils().showErrorMessage(context, AppString.warning, AppString.enterCaloriesMsg, color: Colors.amber);
        return;
      } else if (calorieBurnedController.text.trim().isEmpty) {
        Utils().showErrorMessage(context, AppString.warning, AppString.enterCaloriesMsg, color: Colors.amber);
        return;
      } else if (fitnessGoalDropDown == null) {
        Utils().showErrorMessage(context, AppString.warning, AppString.selectFitnessGoal, color: Colors.amber);
        return;
      } else if (targetWeightController.text.trim().isEmpty) {
        Utils().showErrorMessage(context, AppString.warning, AppString.enterTargetWeight, color: Colors.amber);
        return;
      } else if (achieveGoalDaysController.text.trim().isEmpty) {
        Utils().showErrorMessage(context, AppString.warning, "${AppString.enter} ${AppString.numberOfDays}", color: Colors.amber);
        return;
      }

      Loader.show(context);
      String customerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID") ?? "";
      double caloriesBurtDaily = double.tryParse(calorieBurnedController.text) ?? 0.0;
      double caloriesConsumeDaily = double.tryParse(calorieConsumedController.text) ?? 0.0;
      double caloriesBurtWeekly = caloriesBurtDaily * 7;
      double caloriesConsumeWeekly = caloriesConsumeDaily * 7;
      if (noOfDaysDropDown != null) {
        caloriesBurtWeekly = caloriesBurtDaily * int.parse(noOfDaysDropDown!.value);
        caloriesConsumeWeekly = caloriesConsumeDaily * int.parse(noOfDaysDropDown!.value);
      }

      setGoalStartDate();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().setGoalProfileUrl,
        params: {
          "CustomerUserId": customerUserId,
          "FitnessGoal": fitnessGoalDropDown?.value ?? '',
          "TargetWeightInKG": targetWeightController.text.trim(),
          "WorkoutDaysCount": noOfDaysDropDown?.value ?? '7',
          "FoodPreference": foodPrefDropDown?.value ?? '',
          "CalorieConsumptionTarget": caloriesConsumeDaily.toStringAsFixed(2),
          "CaloriesBurnTarget": caloriesBurtDaily.toStringAsFixed(2),
          "WeeklyCaloriesConsumed": caloriesConsumeWeekly.toStringAsFixed(2),
          "WeeklyCaloriesBurnt": caloriesBurtWeekly.toStringAsFixed(2),
          "GoalStartDate": goalStartDate,
          "GoalAchieveDays": achieveGoalDaysController.text.trim(),
        },
      );

      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        Loader.hide(context);
        if (context.mounted) {
          showConfirmationPopup(
            context: context,
            onConfirm: () async {
              clearFields();
              String trainerId = await retrieveStringFromSharedPreferences("TRAINER_ID") ?? "";
              nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: customerUserId, trainerId: trainerId));
            },
            isConfirmOnly: false,
            confirmText: AppString.okay,
            title: "${AppString.congratulations}!",
            subTitle: AppString.customerFitnessGoalStoreSuccessfully,
            showGif: true,
            // imagePath: AppString.successCheckSvg,
          );
        }

        setDetailsLoading(false);
      } else {
        Loader.hide(context);
        setDetailsLoading(false);
        if (context.mounted) {
          Utils().showErrorMessage(context, "Oops!..Error", jsonResponse.message!);
        }
      }
    } catch (e) {
      Loader.hide(context);
      setDetailsLoading(false);
      if (context.mounted) {
        Utils().showErrorMessage(context, "Oops!..Error", e.toString());
      }
    }
  }

  // setGoalAchieveDays(String value) {
  //   if (value.isNotEmpty) {
  //     _goalAchieveDays = int.parse(value);
  //     notifyListeners();
  //   } else {
  //     calculate();
  //   }
  // }
}

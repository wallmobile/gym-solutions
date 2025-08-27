import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/filter.dart';
import 'package:strong_kiddo/model/habit_tracker/habit.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';
import 'package:strong_kiddo/view/habit_tracker/widgets/guide_bottomsheet.dart';

import '../../model/api_response_model.dart';
import '../../model/habit_tracker/color_list.dart';
import '../../network/api_constants.dart';
import '../../network/network_manager.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../utils/data_persistence.dart';
import '../../utils/utils.dart';
import '../../view/habit_tracker/create_habit_screen.dart';

class HabitTrackerViewModel with ChangeNotifier{

  DateTime dateTime = DateTime.now();

  ///Booleans
  bool  isLoading = true;
  bool  isTodayLoading = true;
  bool  isWeeklyLoading = true;
  bool  isOverallLoading = true;

  setLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  setTodayLoading(bool loading) {
    isTodayLoading = loading;
    notifyListeners();
  }

  setWeeklyLoading(bool loading) {
    isWeeklyLoading = loading;
    notifyListeners();
  }

  setOverallLoading(bool loading) {
    isOverallLoading = loading;
    notifyListeners();
  }

  ///Variable
  String customerUserId = '';
  String trainerId = '';
  final titleController = TextEditingController();
  final noteController = TextEditingController();
  final durationController = TextEditingController();

  bool isColorCode = false;

  List<ColorsList> colors = [
    ColorsList(color: const Color(0xffA5D2DB), isCheckSelected: false, colorCode: '0xff23C1C8'),
    ColorsList(color: const Color(0xffebcbf8), isCheckSelected: false, colorCode: '0xffB94AE8'),
    ColorsList(color: const Color(0xffeea8c5), isCheckSelected: false, colorCode: "0xffDA407F"),
    ColorsList(color: const Color(0xfffccd9d), isCheckSelected: false, colorCode: '0xffF88A1A'),
    ColorsList(color: const Color(0xffa0eccd), isCheckSelected: false, colorCode: '0xff26C182'),
    ColorsList(color: const Color(0xffc2bad0), isCheckSelected: false, colorCode: '0xff8979a4'),
    ColorsList(color: const Color(0xffa7beef), isCheckSelected: false, colorCode: '0xff5380E0'),
  ];

  var daysList = [
    Filter(name:"M", value:"Monday", isSelected:false),
    Filter(name:"T", value:"Tuesday", isSelected:false),
    Filter(name:"W", value:"Wednesday", isSelected:false),
    Filter(name:"T", value:"Thursday", isSelected:false),
    Filter(name:"F", value:"Friday", isSelected:false),
    Filter(name:"S", value:"Saturday", isSelected:false),
    Filter(name:"S", value:"Sunday", isSelected:false),
  ];

  var dropdownValue = (AppString.days,"Days");
  var daysDropDownValue = ('','30days');
  var selectedColor = ColorsList(color: const Color(0xff62b6f2), isCheckSelected: true, colorCode: '0xff1C95EC');
  var defaultColor = ColorsList(color: const Color(0xff62b6f2), isCheckSelected: true, colorCode: '0xff1C95EC');

  bool selectAll = false;

  var todayHabitList = <Habit>[];
  var completedHabitList = <Habit>[];
  var skippedHabitList = <Habit>[];
  var remainedHabitList = <Habit>[];
  var weeklyHabitList = <Habit>[];
  var tempWeeklyHabitList = <Habit>[];
  var overallHabitList = <Habit>[];
  var tempOverallHabitList = <Habit>[];
  Habit? calenderHabit;
  int completed = 0;
  int todayCompleted = 0;
  int todayRemained = 0;
  int todaySkipped = 0;
  int failed = 0;
  int successRate = 0;
  Set<DateTime> selectedDays = {};

  bool showSkipped = true;
  bool showCompleted = true;
  bool showGuide = true;
  bool showNote = true;

  selectAllToggle() {
    selectAll = !selectAll;
    if(selectAll){
      daysList.forEach((element) => element.isSelected = true);
    }else{
      daysList.forEach((element) => element.isSelected = false);
    }
    notifyListeners();
  }

  setDayDropDownValue(context,newValue) {
    if(daysDropDownValue == newValue)return;
    daysDropDownValue = newValue;
    notifyListeners();
    if(daysDropDownValue.$2 == '30days'){
      custHabitTrackerOverall(context: context,lats60Days: false);
    }else{
      custHabitTrackerOverall(context: context,lats60Days: true);
    }
  }

  showSkippedToggle() {
    showSkipped = !showSkipped;
    saveBoolToSharedPreferences('SHOW_SKIPPED', showSkipped);
    notifyListeners();
  }

  setShowNote() {
    showNote = false;
    saveBoolToSharedPreferences('SHOW_NOTE', false);
    notifyListeners();
  }

  showCompletedToggle() {
    showCompleted = !showCompleted;
    saveBoolToSharedPreferences('SHOW_COMPLETED', showCompleted);
    notifyListeners();
  }

  bool get isListEmpty {
    return completedHabitList.isEmpty && skippedHabitList.isEmpty && remainedHabitList.isEmpty;
  }

  checkSelectAll() {
    selectAll = false;
    if(!daysList.any((element) => element.isSelected == false)){
      selectAll = true;
    }
    notifyListeners();
  }

  int get monthLastDay{
    DateTime now = DateTime.now();
    DateTime lastDayOfMonth = DateTime(now.year, now.month + 1, 1).subtract(const Duration(days: 1));
    if (now.month == 12) {
      lastDayOfMonth = DateTime(now.year + 1, 1, 1).subtract(const Duration(days: 1));
    }
    return lastDayOfMonth.day;
  }

  DateTime get monthLastDate{
    DateTime now = DateTime.now();
    DateTime lastDayOfMonth = DateTime(now.year, now.month + 1, 1).subtract(const Duration(days: 1));
    if (now.month == 12) {
      lastDayOfMonth = DateTime(now.year + 1, 1, 1).subtract(const Duration(days: 1));
    }
    return lastDayOfMonth;
  }

  DateTime lastDayOfMonth = DateTime.now();

  void initData() async {
    showSkipped = await retrieveBoolFromSharedPreferences('SHOW_SKIPPED',defaultValue: true) ?? true;
    showCompleted = await retrieveBoolFromSharedPreferences('SHOW_COMPLETED',defaultValue: true) ?? true;
    showGuide = await retrieveBoolFromSharedPreferences('SHOW_GUIDE',defaultValue: true) ?? true;
    showNote = await retrieveBoolFromSharedPreferences('SHOW_NOTE',defaultValue: true) ?? true;
  }

  void selectedMonth(date){
    lastDayOfMonth = DateTime(date.year, date.month + 1, 1).subtract(const Duration(days: 1));
    if (date.month == 12) {
      lastDayOfMonth = DateTime(date.year + 1, 1, 1).subtract(const Duration(days: 1));
    }
    focusedDay = date;
   notifyListeners();
  }

  String formattedDate(date) {
    try {
      return DateFormat("yyyy-MM-dd").format(date);
    } catch (_) {
      return DateFormat("yyyy-MM-dd").format(DateTime.now());
    }
  }

  void selectColorFromList(i){
    for (var colorItem in colors) {
      colorItem.isCheckSelected = false;
    }
    colors[i].isCheckSelected = true;
    selectedColor = colors[i];
    notifyListeners();
  }

  void skipHabit(Habit habit) {
    skippedHabitList.add(habit);
    remainedHabitList.remove(habit);
    todaySkipped++;
    notifyListeners();

    overallHabitList.forEach((element) {
      if (element.habitId == habit.habitId) {
        element.scheduledData.forEach((s) {
          if (isToday(s.trackerDate)) {
            s.isCompleted = '0';
            s.status = "Incomplete";
            notifyListeners();
          }
        });
      }
    });
    weeklyHabitList.forEach((element) {
      if (element.habitId == habit.habitId) {
        element.scheduledData.forEach((s) {
          if (isToday(s.trackerDate)) {
            s.isCompleted = '0';
            s.status = "Incomplete";
            notifyListeners();
          }
        });
      }
    });
    submitCustHabitTracker(habit: habit, status: 'Incomplete', isCompleted: '0');
    notifyListeners();
  }

  void completeHabit(Habit habit) {
    remainedHabitList.remove(habit);
    remainedHabitList.removeWhere((element) => element.habitId == habit.habitId);
    skippedHabitList.removeWhere((element) => element.habitId == habit.habitId);
    todayCompleted++;
    notifyListeners();

    overallHabitList.forEach((element) {
      if (element.habitId == habit.habitId) {
        element.scheduledData.forEach((s) {
          if (isToday(s.trackerDate) && s.habitStatus != HabitStatus.notDefined ) {
            s.isCompleted = '1';
            s.status = "Completed";
            notifyListeners();
          }
        });
      }
    });

    weeklyHabitList.forEach((element) {
      if (element.habitId == habit.habitId) {
        element.scheduledData.forEach((s) {
          if (isToday(s.trackerDate) && s.habitStatus != HabitStatus.notDefined ) {
            s.isCompleted = '1';
            s.status = "Completed";
            notifyListeners();
          }
        });
      }
    });
    if (habit.todayHabitStatus != HabitStatus.notDefined) {
      completedHabitList.add(habit);
      submitCustHabitTracker(habit: habit, status: 'Completed', isCompleted: '1');
    }
    notifyListeners();
  }

  bool isTodayHabit(ScheduledDatum s) {
    bool b = false;
    if (isToday(s.trackerDate) && s.isCompleted != '1') {
      b = true;
    }
    return b;
  }

  void clearFields() {
    titleController.clear();
    durationController.clear();
    noteController.clear();
    daysList.forEach((element) => element.isSelected = false);
    colors.forEach((element) => element.isCheckSelected = false);
    isColorCode = false;
    selectAll = false;
    selectedColor = defaultColor;
    notifyListeners();
  }

  DateTime focusedDay =  DateTime.now();

  void onDaySelected(BuildContext context,DateTime selectedDay,DateTime focusedDay,Habit habit){
    try {
      final data = habit.scheduledData.firstWhere((e) => isSameDay(e.trackerDate, selectedDay.toIso8601String()));
      if(data.habitStatus == HabitStatus.notDefined){
        Utils().showErrorMessage(context, AppString.warning, AppString.habitErrorOne,color: Colors.amber);
        return;
      }

      if(data.habitStatus == HabitStatus.incomplete){
        Utils().showErrorMessage(context, AppString.warning, AppString.habitErrorTwo,color: Colors.amber);
        return;
      }

      DateTime tomorrow = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day + 1);
      if (selectedDay.isAfter(tomorrow)) {
        Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
        return;
      }

      if(data.isCompleted == '0' && data.status.toLowerCase() == 'pending'){
        completeHabit(habit);
        completed++;
        selectedDays.add(selectedDay);
        notifyListeners();
      }
      this.focusedDay = selectedDay;
      selectedDays.add(selectedDay);
      final sortedDays = selectedDays.toList()..sort();
      selectedDays = sortedDays.toSet();
      notifyListeners();
    } catch (_) {}
  }

  ///API Calls

  Future callParallelApi({required BuildContext context}) async {
    Future.wait([
      custHabitTrackerToday(context: context),
      custHabitTrackerWeekly(context: context),
      custHabitTrackerOverall(context: context),
    ]);
  }

  void submitCustHabitTracker({required Habit habit,required String status,required String isCompleted}) async{
    try{
      await NetworkManager.makeAPICall(
          path: ApiConstants().submitCustHabitTracker,
          params: {
            "CustomerUserId":customerUserId,
            'HabitId': habit.habitId,
            'CompletedDate': formattedDate(DateTime.now()),
            'IsCompleted': isCompleted,
            'HabitScheduleId':habit.todayHabitScheduleId,
            'status': status
          }
      );
    }catch(_){}
  }

  Future custHabitTrackerToday({required BuildContext context}) async{
    try{
      final startDate = formattedDate(DateTime.now());
      final endDate = formattedDate(DateTime.now());
      setTodayLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().custHabitTracker,
          params: {
            "CustomerUserId": customerUserId,
            "StartDate": startDate,
            "EndDate": endDate
          }
      );

      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null){
        final response = jsonResponse.data!;
        final json = jsonDecode(response);
        completedHabitList.clear();
        remainedHabitList.clear();
        skippedHabitList.clear();
        todayHabitList = List<Habit>.from(json.map((e)=>Habit.fromJson(e)));
        completedHabitList.addAll(todayHabitList.where((element) => element.todayHabitStatus == HabitStatus.completed,));
        skippedHabitList.addAll(todayHabitList.where((element) => element.todayHabitStatus == HabitStatus.incomplete));
        // remainedHabitList.addAll(todayHabitList.where((element) => element.todayHabitStatus == HabitStatus.pending));
        remainedHabitList.addAll(todayHabitList.where((element) => element.todayHabitStatus == HabitStatus.pending && element.todayHabitScheduleId.isNotEmpty));
        todayCompleted = completedHabitList.length;
        todaySkipped = skippedHabitList.length;
        todayRemained = remainedHabitList.length;
        setTodayLoading(false);
      }else{
        setTodayLoading(false);
      }
      notifyListeners();
    }catch(e){
      setTodayLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      }
    }
  }

  Future custHabitTrackerWeekly({required BuildContext context}) async{
    try{
      DateTime now = DateTime.now();
      DateTime startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));
      final startDate = formattedDate(startOfWeek);
      final endDate = formattedDate(endOfWeek);

      setWeeklyLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().custHabitTracker,
          params: {
            "CustomerUserId": customerUserId,
            "StartDate": startDate,
            "EndDate": endDate
          }
      );

      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null){
        try {
          final response = jsonResponse.data!;
          final json = jsonDecode(response);
          weeklyHabitList = List<Habit>.from(json.map((e)=>Habit.fromJson(e)));
          notifyListeners();
        } on Exception catch (e) {
          mujjafarLog("custHabitTrackerWeekly ========> $e");
        }
        setWeeklyLoading(false);
      }else{
        setWeeklyLoading(false);
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    }catch(e){
      mujjafarLog("custHabitTrackerWeekly ========> $e");
      setWeeklyLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future custHabitTrackerOverall({required BuildContext context,bool lats60Days = false}) async{
    try{
      DateTime now = DateTime.now();
      DateTime startOfMonth = DateTime(now.year, now.month, 1);
      if (lats60Days) {
        daysDropDownValue = (AppString.lastDays(60), '60days');
        startOfMonth = DateTime(now.year, now.month - 1, 1);
      } else {
        daysDropDownValue = (AppString.lastDays(monthLastDay), '30days');
        startOfMonth = DateTime(now.year, now.month, 1);
      }

      DateTime endOfMonth = DateTime(now.year, now.month + 1, 1).subtract(const Duration(days: 1));
      if (now.month == 12) {
        endOfMonth = DateTime(now.year + 1, 1, 1).subtract(const Duration(days: 1));
      }
      final startDate = formattedDate(startOfMonth);
      final endDate = formattedDate(endOfMonth);

      setOverallLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().custHabitTracker,
          params: {
            "CustomerUserId": customerUserId,
            "StartDate": startDate,
            "EndDate": endDate
          }
      );

      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null){
        mujjafarLog("overall ========>");
        final response = jsonResponse.data!;
        final json = jsonDecode(response);
        overallHabitList = List<Habit>.from(json.map((e)=>Habit.fromJson(e)));
        setOverallLoading(false);
      }else{
        setOverallLoading(false);
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    }catch(e){
      setOverallLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future custHabitTrackerForCalender({required BuildContext context,required Habit habit}) async{
    try{
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().custHabitTracker,
          params: {
            "CustomerUserId": customerUserId,
            "StartDate": habit.habitDate,
            "EndDate": formattedDate(DateTime.now()),
            "HabitId":habit.habitId,
          }
      );

      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null){
        final response = jsonResponse.data!;
        final json = jsonDecode(response);
        final d = List<Habit>.from(json.map((e)=>Habit.fromJson(e)));
        calenderHabit = null;
        calenderHabit = d.first;
        selectedDays.clear();
        notifyListeners();
        if(calenderHabit != null && calenderHabit!.scheduledData.isNotEmpty) {
          final d = calenderHabit!.scheduledData
              .where((element) => element.habitStatus == HabitStatus.completed)
              .map((e) => DateTime.parse(e.trackerDate));
          completed = calenderHabit!.scheduledData.where((element) => element.status.toLowerCase() == 'completed',).length;
          failed = calenderHabit!.scheduledData.where((element) => element.status.toLowerCase() == 'incomplete',).length;
          successRate = ((completed/calenderHabit!.scheduledData.length)*100).round();
          selectedDays.addAll(d);
        }
        // selectedDays.addAll();
        notifyListeners();
        setLoading(false);
      }else{
        setLoading(false);
      }
      notifyListeners();
    }catch(e){
      setLoading(false);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future createHabit({required BuildContext context}) async{
    final d = daysList.where((element) => element.isSelected).map((e) => e.value.toString()).join(',');
    final count = daysList.where((element) => element.isSelected).length;
    if(titleController.text.trim().isEmpty){
      Utils().showErrorMessage(context, AppString.warning, AppString.habitTileError,color: Colors.amber);
      return;
    }else if(durationController.text.trim().isEmpty){
      Utils().showErrorMessage(context, AppString.warning, AppString.habitDurationError,color: Colors.amber);
      return;
    }else if((int.tryParse(durationController.text.trim()) ??0) == 0){
      Utils().showErrorMessage(context, AppString.warning, AppString.habitDurationError,color: Colors.amber);
      return;
    }else if(d.trim().isEmpty){
      Utils().showErrorMessage(context, AppString.warning, AppString.selectDaysError,color: Colors.amber);
      return;
    }
      int dayEntered = int.parse(durationController.text);
      if (dropdownValue.$2.toLowerCase() == "days" && dayEntered <= 7 && count != dayEntered) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectValidDays, color: Colors.amber);
      return;
    }

    try{
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().createHabit,
          params: {
            "CustomerUserId": customerUserId,
            "HabitName": titleController.text.trim(),
            "HabitNote": noteController.text.trim(),
            "HabitDuration": durationController.text.trim(),
            "HabitDurationUnits": dropdownValue.$2, // "Days","Weeks","Months"
            "SelectedDays": d,
            "HabitColor": isColorCode ? selectedColor.colorCode : "0xff1C95EC",
            "IsColorCode": isColorCode ? "1" : "0",
            "HabitRepeationTime": "",
            "HabitStartDate": formattedDate(DateTime.now()),
            "IsHabitRepeat": "0",
            "HabitTime": "",
            "IsHabitReminder": "0",
          }
      );

      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null){
        Navigator.pop(context,'show');
        Utils().showSuccessMessage(context, AppString.successMsg, AppString.habitAddedMsg);
        await callParallelApi(context: context);
        clearFields();
        Loader.hide(context);
      }else{
        Navigator.pop(context);
        Loader.hide(context);
        if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    }catch(e){
      Navigator.pop(context);
      Loader.hide(context);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future deleteHabit({required BuildContext context,required String habitId,bool isFromToday = false}) async{
    try{
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().deleteHabit,
          params: {
            "CustomerUserId":customerUserId,
            'HabitId': habitId,
          }
      );

      if(jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null){
        Navigator.pop(context);
        await callParallelApi(context: context);
        Utils().showSuccessMessage(context, AppString.successMsg, AppString.deleteHabitSuccessMsg);
        Loader.hide(context);
      }else{
        Navigator.pop(context);
        Loader.hide(context);
        if(context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    }catch(e){
      Navigator.pop(context);
      Loader.hide(context);
      if (e is IOException) {
        if(context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  navigateToCreateHabit(BuildContext context) {
    clearFields();
    Navigator.push(context, createTransition(const CreateHabitScreen())).then(
      (value) async {
        if (showGuide) {
          await Future.delayed(const Duration(seconds: 2), () {
            showGuideBottomSheet(context);
            showGuide = false;
          });
        }
      },
    );
  }
}
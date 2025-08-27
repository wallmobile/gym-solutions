import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/widgets/drop_down_with_title.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';
import '../dashboard/new_workout/widgets/square_filled_button.dart';

class GoalPreferenceScreen extends StatefulWidget {
  const GoalPreferenceScreen({super.key});

  @override
  State<GoalPreferenceScreen> createState() => _GoalPreferenceScreenState();
}

class _GoalPreferenceScreenState extends State<GoalPreferenceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final setGoalViewModel = Provider.of<SetGoalViewModel>(context, listen: false);
      setGoalViewModel.clearFields();
    });
  }

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(Icons.arrow_back_ios, size: 24),
            ),
          ),
          centerTitle: true,
          title: Text(
            AppString.goalAndPreference,
            style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextfieldWithUnit(
                controller: setGoalViewModel.calorieConsumedController,
                isMandatory: true,
                title: AppString.dailyCaloriesConsumed,
                hintText: AppString.enterCalories,
                unit: AppString.kcal,
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: setGoalViewModel.calorieBurnedController,
                title: AppString.dailyCaloriesBurnedToBe,
                isMandatory: true,
                hintText: AppString.enterCalories,
                unit: AppString.kcal,
              ),
              const SizedBox(height: 16),
              TitleDropDown(
                list: setGoalViewModel.fitnessGoalList,
                title: AppString.fitnessGoal,
                isMandatory: true,
                onChanged: (newValue) {
                  setGoalViewModel.fitnessGoalDropDownChanged(newValue);
                },
                hintText: AppString.selectPrimaryGoal,
                dropDownValue: setGoalViewModel.fitnessGoalDropDown,
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: setGoalViewModel.targetWeightController,
                title: AppString.targetWeight,
                isMandatory: true,
                hintText: AppString.enterTargetWeight,
                unit: AppString.kg,
              ),
              const SizedBox(height: 16),
              TextfieldWithUnit(
                controller: setGoalViewModel.achieveGoalDaysController,
                title: AppString.toAchieveYourDesiredGoalIn,
                isMandatory: true,
                hintText: "${AppString.enter} ${AppString.numberOfDays}",
                unit: AppString.days,
              ),
              const SizedBox(height: 16),
              TitleDropDown(
                list: setGoalViewModel.noOfDaysList,
                title: AppString.workoutDaysPlanning,
                onChanged: (newValue) {
                  setGoalViewModel.noOfDaysDropDownChanged(newValue);
                },
                hintText: AppString.selectNumberOfDays,
                dropDownValue: setGoalViewModel.noOfDaysDropDown,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    " ${AppString.note}",
                    style: textStyle(fontSize: screenWidth(context) * .022, fontWeight: FontWeight.w600, color: AppColors.instance.redWithTheme),
                  ),
                  Expanded(
                    child: Text(
                      " ${AppString.setWorkoutSubTitle}",
                      style: textStyle(fontSize: screenWidth(context) * .022, fontWeight: FontWeight.w500, color: AppColors.instance.redWithTheme),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TitleDropDown(
                list: setGoalViewModel.foodPrefList,
                title: AppString.foodPreference,
                onChanged: (newValue) {
                  setGoalViewModel.foodPrefDropDownChanged(newValue);
                },
                hintText: AppString.selectYourPreference,
                dropDownValue: setGoalViewModel.foodPrefDropDown,
              ),
              const SizedBox(height: 16),
              Text(
                AppString.startDate,
                style: textStyle(
                  fontSize: screenWidth(context) * .03,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: setGoalViewModel.selectedGoalStartDateTime ?? DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2050),
                  );
      
                  if (picked != null) {
                    setGoalViewModel.setSelectedGoalStartDateTime(picked);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      textWidget(
                          title: setGoalViewModel.selectedGoalStartDate ?? AppString.today,
                          fontSize: screenWidth(context) * 0.03,
                          color: AppColors.primaryLightColor,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w600),
                      const SizedBox(width: 8),
                      Icon(Icons.calendar_today_outlined, size: 16, color: AppColors.primaryLightColor),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          height: 48,
          margin: const EdgeInsets.fromLTRB(40, 0, 40, 22),
          child: SquareFilledButton(
            title: AppString.save,
            onTap: () {
              setGoalViewModel.addManuallyGoalPref(context);
            },
          ),
        ),
      ),
    );
  }
}

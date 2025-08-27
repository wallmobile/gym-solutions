import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/set_goal/set_goal_confirmation_screen.dart';
import 'package:strong_kiddo/view/set_goal/widget/option_popup.dart';
import 'package:strong_kiddo/view/widgets/reference_data_widget.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../utils/data_persistence.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';
import '../dashboard/home/normal_bottom_navigation_bar.dart';
import '../dashboard/new_workout/widgets/square_filled_button.dart';
import 'goal_preference_screen.dart';

class SetGoalResultScreen extends StatefulWidget {
  const SetGoalResultScreen({super.key});

  @override
  State<SetGoalResultScreen> createState() => _SetGoalResultScreenState();
}

class _SetGoalResultScreenState extends State<SetGoalResultScreen> {
  Map<String, dynamic> result = {};

  @override
  void initState() {
    super.initState();
    initCall();
  }

  void initCall() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final setGoalViewModel = Provider.of<SetGoalViewModel>(context, listen: false);
      Future.delayed(const Duration(milliseconds: 100), () {
        setGoalViewModel.setGoalNoOfDaysController.text = setGoalViewModel.goalAchieveDays.toString();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();
    result = setGoalViewModel.calculate();
    final height = MediaQuery.of(context).size.height;
    return LayoutWidget(
      child: Scaffold(
        body: ListView(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryLightColor, AppColors.instance.scaffoldBack],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.instance.scaffoldBack.withValues(alpha:0.2),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    textWidget(title: AppString.basedOnTheCalculations, fontSize: screenWidth(context) * 0.036, color: Colors.white, textAlign: TextAlign.center, fontWeight: FontWeight.w600),
                    const SizedBox(height: 4),
                    showBmiTdeeBmrSection(setGoalViewModel, screenWidth(context), height),
                    const SizedBox(height: 20),
                    weightGainLossSection(setGoalViewModel, screenWidth(context)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            showCalorieSection(setGoalViewModel, screenWidth(context), height),
            const SizedBox(height: 20),
            achieveDesiredGoalInDaysSection(setGoalViewModel, screenWidth(context)),
            const SizedBox(height: 20),
            SvgPicture.asset(
              AppString.downArrowSvg,
              width: screenWidth(context) * 0.22,
              height: height * 0.04,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            showWeeklyTargetSection(setGoalViewModel, screenWidth(context), height),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ReferenceDataWidget(),
            ),
            const SizedBox(height: 20),
          ],
        ),
        bottomNavigationBar: Container(
          height: 45,
          margin: const EdgeInsets.fromLTRB(18, 0, 18, 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 2,
                child: SquareFilledButton(
                  title: AppString.skip,
                  onTap: () async {
                    showOptionPopup(
                      context: context,
                      onConfirm: () {
                        Navigator.pop(context);
                        navigateToScreen(context, const GoalPreferenceScreen());
                      },
                      onCancel: () async {
                        setGoalViewModel.clearData();
                        String customerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID") ?? "";
                        String trainerId = await retrieveStringFromSharedPreferences("TRAINER_ID") ?? "";
                        if (setGoalViewModel.isSignUpFlow) {
                          nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: customerUserId, trainerId: trainerId));
                        } else {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        }
                      },
                    );
                  },
                  borderRadius: 24,
                  color: const Color(0xFFfcedec),
                  textColor: AppColors.redCherry,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                flex: 3,
                child: SquareFilledButton(
                  onTap: () {
                    navigateToScreen(context, const SetGoalConfirmationScreen());
                  },
                  borderRadius: 24,
                  title: AppString.continueToGoal,
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  showBmiTdeeBmrSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 12),
          Stack(
            children: [
              SvgPicture.asset(
                AppString.bmiMeterSvg,
                height: 70,
              ),
              Positioned(
                left: setGoalViewModel.bmiColor(result['Bmi'].toString()).$4,
                right: setGoalViewModel.bmiColor(result['Bmi'].toString()).$5,
                bottom: setGoalViewModel.bmiColor(result['Bmi'].toString()).$6,
                top: setGoalViewModel.bmiColor(result['Bmi'].toString()).$7,
                child: RotationTransition(
                  turns: AlwaysStoppedAnimation(setGoalViewModel.bmiColor(result['Bmi'].toString()).$3 / 360),
                  child: SvgPicture.asset(
                    AppString.bmiPointerSvg,
                    height: 10,
                  ),
                ),
              ),
            ],
          ),
          Card(
            color: AppColors.instance.scaffoldBack,
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    showBmiSection(setGoalViewModel, width, height),
                    const SizedBox(height: 8),
                    Container(
                      height: 1,
                      width: double.maxFinite,
                      color: AppColors.instance.shadowColor,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        showTdeeSection(setGoalViewModel, width, height),
                        Container(
                          height: 60,
                          width: 1,
                          color: AppColors.instance.shadowColor,
                        ),
                        showBmrSection(setGoalViewModel, width, height),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  showBmiSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Column(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: AppString.your,
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: " ${AppString.bmi}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: " ${AppString.isLabel}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: " ${setGoalViewModel.bmiColor(result['Bmi'].toString()).$1}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600, color: setGoalViewModel.bmiColor(result['Bmi'].toString()).$2),
              ),
            ],
          ),
        ),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: setGoalViewModel.unitsFormatDec(result['Bmi'].toString()),
                style: textStyle(fontSize: width * 0.04, fontWeight: FontWeight.w600, color: setGoalViewModel.bmiColor(result['Bmi'].toString()).$2),
              ),
              TextSpan(
                text: " ${AppString.bmiUnit}",
                style: textStyle(fontSize: width * 0.025, fontWeight: FontWeight.w600, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  showTdeeSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Column(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: AppString.your,
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: " ${AppString.tdee}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600, color: AppColors.redColor),
              ),
              TextSpan(
                text: " ${AppString.isLabel}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        textWidget(title: setGoalViewModel.unitsFormatDec(result['Tdee'].toString()), fontSize: width * 0.04, color: AppColors.redColor, textAlign: TextAlign.center, fontWeight: FontWeight.w600),
      ],
    );
  }

  showBmrSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Column(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: AppString.your,
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: " ${AppString.bmr}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600, color: Colors.blueAccent),
              ),
              TextSpan(
                text: " ${AppString.isLabel}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        textWidget(title: setGoalViewModel.unitsFormatDec(result['BMR'].toString()), fontSize: width * 0.04, color: Colors.blueAccent, textAlign: TextAlign.center, fontWeight: FontWeight.w600),
      ],
    );
  }

  showCalorieSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 2,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6), // Border radius
                side: const BorderSide(color: Colors.white, width: 1.0),
              ),
              elevation: 1,
              color: AppColors.instance.scaffoldBack,
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    textWidget(
                      title: AppString.youNeedToConsume,
                      fontSize: width * 0.03,
                      textAlign: TextAlign.center,
                    ),
                    textWidget(
                      title: setGoalViewModel.unitsFormatDec(result['CalorieConsumptionTarget'].toString()),
                      fontSize: width * 0.06,
                      color: AppColors.primaryLightColor,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                    ),
                    textWidget(
                      title: AppString.caloriesPerDay,
                      fontSize: width * 0.028,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            flex: 2,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6), // Border radius
                side: const BorderSide(color: Colors.white, width: 1.0),
              ),
              color: AppColors.instance.scaffoldBack,
              elevation: 1,
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    textWidget(
                      title: AppString.youNeedToBurnAtleast,
                      fontSize: width * 0.03,
                      textAlign: TextAlign.center,
                    ),
                    textWidget(
                      // changes done by manish on instructions of Shrutika ma'am
                      title: setGoalViewModel.unitsFormatDec(((result['CaloriesBurned'] * 7) / result['WorkoutDaysCount']).toString()),
                      fontSize: width * 0.06,
                      color: Colors.red,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                    ),
                    textWidget(
                      title: AppString.caloriesPerWorkout,
                      fontSize: width * 0.028,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  showWeeklyTargetSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          children: [
            textWidget(title: AppString.yourWeeklyTargetWillBe, fontSize: width * 0.03, textAlign: TextAlign.center, fontWeight: FontWeight.w600),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6), // Border radius
                side: const BorderSide(color: Colors.white, width: 1.0),
              ),
              color: AppColors.instance.scaffoldBack,
              elevation: 1,
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            textWidget(
                              title: setGoalViewModel.unitsFormatDec(result['WeeklyCalorieConsumed'].toString()),
                              fontSize: width * 0.07,
                              color: Colors.green,
                              textAlign: TextAlign.center,
                              fontWeight: FontWeight.w600,
                            ),
                            textWidget(
                              title: AppString.caloriesToBeConsumed,
                              fontSize: width * 0.03,
                              textAlign: TextAlign.center,
                              fontWeight: FontWeight.w600,
                            ),
                            textWidget(
                              title: AppString.perWeek,
                              fontSize: width * 0.028,
                              textAlign: TextAlign.center,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 2),
                      VerticalDivider(thickness: 1, color: Colors.grey.withValues(alpha:0.2)),
                      const SizedBox(width: 2),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            textWidget(
                              title: setGoalViewModel.unitsFormatDec((result['CaloriesBurned'] * 7).toString()),
                              fontSize: width * 0.07,
                              color: Colors.red.shade900,
                              textAlign: TextAlign.center,
                              fontWeight: FontWeight.w600,
                            ),
                            textWidget(
                              title: AppString.caloriesToBeBurnt,
                              fontSize: width * 0.03,
                              textAlign: TextAlign.center,
                              fontWeight: FontWeight.w600,
                            ),
                            textWidget(
                              title: AppString.perWeek,
                              fontSize: width * 0.028,
                              textAlign: TextAlign.center,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  weightGainLossSection(SetGoalViewModel setGoalViewModel, double width) {
    String? title, value;
    if (result['FitnessGoal'] == 'WEIGHTMAINTENANCE') {
      title = AppString.inOrderToMaintain;
      value = '';
    } else if (result['LossWeightInKg'] != null && result['LossWeightInKg'] > 0) {
      title = AppString.inOrderToLose;
      value = setGoalViewModel.unitsFormatDec(result['LossWeightInKg'].toString());
    } else if (result['GainWeightInKg'] != null && result['GainWeightInKg'] > 0) {
      title = AppString.inOrderToGain;
      value = setGoalViewModel.unitsFormatDec(result['GainWeightInKg'].toString());
    }

    return Visibility(
      visible: (title ?? "").isNotEmpty && (value ?? "").isNotEmpty && result['FitnessGoal'] != 'WEIGHTMAINTENANCE',
      replacement: Center(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: title,
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              )
            ],
          ),
        ),
      ),
      child: Center(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: title,
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: " $value ${AppString.kg}",
                style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600, color: Colors.blueAccent),
              ),
            ],
          ),
        ),
      ),
    );
  }

  achieveDesiredGoalInDaysSection(SetGoalViewModel setGoalViewModel, double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Visibility(
        visible: setGoalViewModel.goalAchieveDays != null && result['FitnessGoal'] != 'WEIGHTMAINTENANCE',
        child: Center(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: AppString.toAchieveYourDesiredGoalIn,
                  style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600),
                ),
                TextSpan(
                  text: " ${setGoalViewModel.goalAchieveDays.toString()} ${AppString.days}",
                  style: textStyle(fontSize: width * 0.032, fontWeight: FontWeight.w600, color: Colors.blueAccent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

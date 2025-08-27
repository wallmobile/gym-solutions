import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/set_goal/widget/option_popup.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../utils/data_persistence.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';
import '../dashboard/home/normal_bottom_navigation_bar.dart';
import '../dashboard/new_workout/widgets/push_up_tile.dart';
import '../dashboard/new_workout/widgets/square_filled_button.dart';
import 'goal_preference_screen.dart';

class SetGoalConfirmationScreen extends StatefulWidget {
  const SetGoalConfirmationScreen({super.key});

  @override
  State<SetGoalConfirmationScreen> createState() => _SetGoalConfirmationScreenState();
}

class _SetGoalConfirmationScreenState extends State<SetGoalConfirmationScreen> {
  Map<String, dynamic> result = {};

  String gainOrLooseKg = '';
  String isSet = '';
  String title = '';

  calculateGainLoose(SetGoalViewModel setGoalViewModel) {
    if (result['FitnessGoal'] == 'WEIGHTMAINTENANCE') {
      gainOrLooseKg = "";
      title = '${AppString.goalOf} ';
      isSet = AppString.isSet;
    } else if (result['LossWeightInKg'] != null && result['LossWeightInKg'] > 0) {
      final l = double.parse(result['LossWeightInKg'].toString());
      final prevN = setGoalViewModel.goalAchieveDays;
      final text = setGoalViewModel.setGoalNoOfDaysController.text.isNotEmpty ? setGoalViewModel.setGoalNoOfDaysController.text : setGoalViewModel.goalAchieveDays.toString();

      final n = double.parse(text);
      gainOrLooseKg = ((n * l) / prevN).toStringAsFixed(2);
      title = '${AppString.youLoose} ';
    } else if (result['GainWeightInKg'] != null && result['GainWeightInKg'] > 0) {
      final l = double.parse(result['GainWeightInKg'].toString());
      final prevN = setGoalViewModel.goalAchieveDays;
      final text = setGoalViewModel.setGoalNoOfDaysController.text.isNotEmpty ? setGoalViewModel.setGoalNoOfDaysController.text : setGoalViewModel.goalAchieveDays.toString();

      final n = double.parse(text);
      gainOrLooseKg = ((n * l) / prevN).toStringAsFixed(2);
      title = '${AppString.youGain} ';
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    initCall();
  }

  void initCall() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final setGoalViewModel = Provider.of<SetGoalViewModel>(context, listen: false);
      setGoalViewModel.setGoalNoOfDaysController.text = setGoalViewModel.goalAchieveDays.toString();
      calculateGainLoose(setGoalViewModel);
    });
  }

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();
    result = setGoalViewModel.calculate();
    final height = MediaQuery.of(context).size.height;
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: Text(
            AppString.confirmGoal,
            style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          ),
          elevation: 0,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
          icon: Icons.arrow_back_ios_new_outlined,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              showSetMyCaloriesGoalSection(setGoalViewModel, screenWidth(context), height),
              const SizedBox(height: 20),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
                  width: screenWidth(context),
                  height: 45,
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
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
                  width: screenWidth(context),
                  height: 45,
                  child: setGoalViewModel.isDetailsSave
                      ? loadingWidgetMaker()
                      : SquareFilledButton(
                    title: AppString.startTracking,
                    onTap: () => setGoalViewModel.updateGoal(context, result),
                    borderRadius: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  showSetMyCaloriesGoalSection(SetGoalViewModel setGoalViewModel, double width, double height) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Center(
            child: Image.asset(
              AppString.weeklyTargetImg,
              width: width * 0.2,
              height: height * 0.06,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 24),
          textWidget(title: AppString.setMyCaloriesGoal, fontSize: width * 0.04, textAlign: TextAlign.center, fontWeight: FontWeight.w600),
          SizedBox(height: screenWidth(context) * .1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: CheckboxListTile(
                  enabled: false,
                  fillColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return AppColors.primaryLightColor;
                    }
                    return null;
                  }),
                  side: WidgetStateBorderSide.resolveWith(
                    (states) {
                      if (!states.contains(WidgetState.selected)) {
                        return BorderSide(
                          width: 1.5,
                          color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                        );
                      }
                      return null;
                    },
                  ),
                  checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Transform.translate(
                    offset: const Offset(-6, 0),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: AppString.setMyCaloriesConsumptionGoalOf, style: textStyle(fontSize: width * 0.032)),
                          TextSpan(
                            text:
                                " ${setGoalViewModel.setManualCaloriesConsumptionController.text.isNotEmpty ? setGoalViewModel.setManualCaloriesConsumptionController.text : setGoalViewModel.unitsFormatDec(result['CalorieConsumptionTarget'].toString())}",
                            style: TextStyle(fontSize: width * 0.036, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                          ),
                          TextSpan(text: " (${AppString.kcalPerDay})", style: textStyle(fontSize: width * 0.032)),
                        ],
                      ),
                    ),
                  ),
                  value: setGoalViewModel.setManualCaloriesConsumption,
                  onChanged: (value) {},
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: () => showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return Padding(
                        padding: EdgeInsets.only(top: 14.0, left: 14, right: 14, bottom: (MediaQuery.of(context).viewInsets.bottom + 20)),
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            textFormFieldBorderWidget(
                              context: context,
                              hintText: "Set My Calories Consumption Goal",
                              fontSize: width * 0.033,
                              maxLength: 10,
                              textEditingController: setGoalViewModel.setManualCaloriesConsumptionController,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                                FilteringTextInputFormatter.deny(RegExp(r'^0{2,}')),
                              ],
                              keyboardType: numberKeyboard,
                            ),
                            const SizedBox(height: 20),
                            FractionallySizedBox(
                              widthFactor: 1,
                              child: SquareFilledButton(
                                onTap: () {
                                  if (setGoalViewModel.setManualCaloriesConsumptionController.text.trim().isNotEmpty) {
                                    if (double.parse(setGoalViewModel.setManualCaloriesConsumptionController.text) > 0) {
                                      setGoalViewModel.setManualCaloriesConsumptionValue(true);
                                    }
                                  } else {
                                    setGoalViewModel.setManualCaloriesConsumptionValue(false);
                                  }

                                  Navigator.pop(context);
                                },
                                title: AppString.submit,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                icon: Icon(
                  Icons.edit,
                  size: 20,
                  color: AppColors.primaryLightColor,
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: CheckboxListTile(
                  enabled: false,
                  fillColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return AppColors.primaryLightColor;
                    }
                    return null;
                  }),
                  side: WidgetStateBorderSide.resolveWith(
                    (states) {
                      if (!states.contains(WidgetState.selected)) {
                        return BorderSide(
                          width: 1.5,
                          color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                        );
                      }
                      return null;
                    },
                  ),
                  checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Transform.translate(
                    offset: const Offset(-6, 0),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: AppString.setMyCaloriesBurnGoalOf, style: textStyle(fontSize: width * 0.032)),
                          TextSpan(
                            text:
                                " ${setGoalViewModel.setManualCaloriesBurnController.text.isNotEmpty ? setGoalViewModel.setManualCaloriesBurnController.text : setGoalViewModel.unitsFormatDec(result['CaloriesBurned'].toString())}",
                            style: TextStyle(fontSize: width * 0.036, fontWeight: FontWeight.w600, color: AppColors.redColor),
                          ),
                          TextSpan(text: " (${AppString.kcalPerDay})", style: textStyle(fontSize: width * 0.032)),
                        ],
                      ),
                    ),
                  ),
                  value: setGoalViewModel.setManualCaloriesBurn,
                  onChanged: (value) {},
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: () => showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return Padding(
                        padding: EdgeInsets.only(top: 14.0, left: 14, right: 14, bottom: (MediaQuery.of(context).viewInsets.bottom + 20)),
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            textFormFieldBorderWidget(
                              context: context,
                              hintText: "Set My Calories Burnt Goal",
                              fontSize: width * 0.033,
                              maxLength: 10,
                              textEditingController: setGoalViewModel.setManualCaloriesBurnController,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                                FilteringTextInputFormatter.deny(RegExp(r'^0{2,}')),
                              ],
                              keyboardType: numberKeyboard,
                            ),
                            const SizedBox(height: 20),
                            FractionallySizedBox(
                              widthFactor: 1,
                              child: SquareFilledButton(
                                onTap: () {
                                  if (setGoalViewModel.setManualCaloriesBurnController.text.trim().isNotEmpty) {
                                    if (double.parse(setGoalViewModel.setManualCaloriesBurnController.text) > 0) {
                                      setGoalViewModel.setManualCaloriesBurnValue(true);
                                    }
                                  } else {
                                    setGoalViewModel.setManualCaloriesBurnValue(false);
                                  }

                                  Navigator.pop(context);
                                },
                                title: AppString.submit,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                icon: Icon(
                  Icons.edit,
                  size: 20,
                  color: AppColors.primaryLightColor,
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          textFormFieldBorderWidget(
            context: context,
            hintText: AppString.numberOfDays,
            fontSize: width * 0.033,
            maxLength: 10,
            labelText: AppString.numberOfDays,
            textEditingController: setGoalViewModel.setGoalNoOfDaysController,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp("[0-9]")),
              FilteringTextInputFormatter.deny(RegExp(r'^0+')),
            ],
            keyboardType: numberKeyboard,
            onChanged: (_) {
              calculateGainLoose(setGoalViewModel);
            },
          ),
          const SizedBox(height: 20),
          SvgPicture.asset('assets/svg/goal_calendar.svg', height: 30),
          const SizedBox(height: 16),
          Consumer(
            builder: (context, _, child) {
              return Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.instance.shadowColor)),
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: title, style: textStyle(fontWeight: FontWeight.w500, fontSize: screenWidth(context) * .034)),
                        TextSpan(
                          text: gainOrLooseKg,
                          style: textStyle(fontWeight: FontWeight.w600, color: AppColors.primaryLightColor, fontSize: screenWidth(context) * .04),
                        ),
                        if (gainOrLooseKg.isNotEmpty) TextSpan(text: ' ${AppString.kg}s ', style: textStyle(fontWeight: FontWeight.w500, fontSize: screenWidth(context) * .034)),
                        if (gainOrLooseKg.isNotEmpty) TextSpan(text: '${AppString.inWord} ', style: textStyle(fontWeight: FontWeight.w500, fontSize: screenWidth(context) * .034)),
                        TextSpan(
                          text: setGoalViewModel.setGoalNoOfDaysController.text.isNotEmpty ? setGoalViewModel.setGoalNoOfDaysController.text : setGoalViewModel.goalAchieveDays.toString(),
                          style: textStyle(fontWeight: FontWeight.w600, color: AppColors.secondaryColor, fontSize: screenWidth(context) * .04),
                        ),
                        TextSpan(
                          text: ' ${AppString.days}',
                          style: textStyle(fontWeight: FontWeight.w600, color: AppColors.secondaryColor, fontSize: screenWidth(context) * .04),
                        ),
                        if (isSet.isNotEmpty) TextSpan(text: ' $isSet', style: textStyle(fontWeight: FontWeight.w500, fontSize: screenWidth(context) * .034)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: screenWidth(context) * .1),
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.instance.shadowColor)),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppString.startYourJourney,
                  style: textStyle(fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(width: 10),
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
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                    child: Row(
                      children: [
                        textWidget(
                            title: setGoalViewModel.selectedGoalStartDate ?? AppString.today,
                            fontSize: width * 0.03,
                            color: AppColors.primaryLightColor,
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w600),
                        const SizedBox(width: 8),
                        const Icon(Icons.calendar_today_outlined, size: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

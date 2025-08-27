import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/select_activity_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/confirmation_pop_up.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/workout_intensity_pop_up.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_tracker_screen.dart';
import 'package:strong_kiddo/view/widgets/or_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';

class ActivityDetailsScreen extends StatefulWidget {
  final Activity activity;
  final bool comingFromLogBody;
  const ActivityDetailsScreen({super.key, required this.activity, this.comingFromLogBody = false});

  @override
  State<ActivityDetailsScreen> createState() => _ActivityDetailsScreenState();
}

class _ActivityDetailsScreenState extends State<ActivityDetailsScreen> {
  var totalCalories = 0.0;
  String intensity = '';
  @override
  Widget build(BuildContext context) {
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          centerTitle: true,
          onPressed: () => Navigator.pop(context),
          icon: Icons.arrow_back_ios_outlined,
          mainWidget: textWidget(
            title: widget.activity.displayName,
            fontSize: screenWidth(context) * .04,
            fontWeight: FontWeight.w600,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                widget.activity.imagePath,
                width: double.maxFinite,
                height: screenWidth(context) * .3,
                fit: BoxFit.fitHeight,
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    barrierColor: AppColors.instance.shadowColor,
                    builder: (context) {
                      return const WorkoutIntensityPop();
                    },
                  ).then((value) {
                    if (value == null || value.toString().isEmpty) {
                      return;
                    }
                    intensity = value.toString();
                    setState(() {});
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      textWidget(
                        title: intensity.isNotEmpty ? intensity : AppString.selectIntensity,
                        fontSize: screenWidth(context) * .03,
                        color: intensity.isNotEmpty ? AppColors.instance.textColor : Colors.grey,
                      ),
                      Icon(Icons.arrow_drop_down_sharp, color: AppColors.instance.antiScaffoldColor, size: 16)
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: widget.activity.hrsController,
                              cursorColor: AppColors.instance.antiScaffoldColor,
                              keyboardType: numberKeyboard,
                              autofocus: false,
                              autocorrect: true,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp('^([0-9]+(-[0-9]+)?)'))],
                              autofillHints: const ['10', "20", "30"],
                              decoration: InputDecoration(
                                hintText: AppString.timeInHours,
                                border: InputBorder.none,
                                hintStyle: textStyleWidget(
                                  screenWidth(context) * .025,
                                  Colors.grey,
                                  FontWeight.w400,
                                ),
                                disabledBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          textWidget(
                            title: AppString.hrs,
                            fontSize: screenWidth(context) * .03,
                            color: AppColors.secondaryColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: widget.activity.minController,
                              onChanged: (v) {},
                              cursorColor: AppColors.instance.antiScaffoldColor,
                              keyboardType: numberKeyboard,
                              autofocus: false,
                              autocorrect: true,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp('^([0-9]+(-[0-9]+)?)'))],
                              autofillHints: const ['10', "20", "30"],
                              decoration: InputDecoration(
                                hintText: AppString.timeInMinutes,
                                border: InputBorder.none,
                                hintStyle: textStyleWidget(
                                  screenWidth(context) * .025,
                                  Colors.grey,
                                  FontWeight.w400,
                                ),
                                disabledBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          textWidget(
                            title: AppString.min,
                            fontSize: screenWidth(context) * .03,
                            color: AppColors.secondaryColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: widget.activity.weightController,
                        onChanged: (v) {},
                        cursorColor: AppColors.instance.antiScaffoldColor,
                        keyboardType: numberKeyboard,
                        autofocus: false,
                        autocorrect: true,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                        autofillHints: const ['10', "20", "30"],
                        decoration: InputDecoration(
                          hintText: AppString.bodyWeightInKgs,
                          border: InputBorder.none,
                          hintStyle: textStyleWidget(
                            screenWidth(context) * .025,
                            Colors.grey,
                            FontWeight.w400,
                          ),
                          disabledBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    textWidget(
                      title: AppString.kg,
                      fontSize: screenWidth(context) * .03,
                      color: AppColors.secondaryColor,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const OrWidget(),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: widget.activity.calorieController,
                        onChanged: (v) {},
                        cursorColor: AppColors.instance.antiScaffoldColor,
                        keyboardType: numberKeyboard,
                        autofocus: false,
                        autocorrect: true,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                        autofillHints: const ['10', "20", "30"],
                        decoration: InputDecoration(
                          hintText: AppString.enterCaloriesBurnt,
                          border: InputBorder.none,
                          hintStyle: textStyleWidget(
                            screenWidth(context) * .025,
                            Colors.grey,
                            FontWeight.w400,
                          ),
                          disabledBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    textWidget(
                      title: AppString.cal,
                      fontSize: screenWidth(context) * .03,
                      color: AppColors.secondaryColor,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          height: 44,
          width: screenWidth(context) * .7,
          margin: const EdgeInsets.fromLTRB(40, 0, 40, 24),
          child: SquareFilledButton(
            onTap: () {
              calculate(context, widget.activity);
            },
            title: AppString.submit,
            padding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }

  void calculate(BuildContext context, Activity activity) {
    if (activity.calorieController.text.trim().isNotEmpty && activity.hrsController.text.trim().isEmpty && activity.weightController.text.trim().isEmpty && intensity.trim().isEmpty) {
      totalCalories = double.parse(activity.calorieController.text.trim());
      showConfirmationPopup(
          context: context,
          onConfirm: () {
            submitAndNavigate(activity);
          },
          onCancel: () {
            Navigator.pop(context);
          },
          title: AppString.successMsg,
          imagePath: activity.imagePath,
          subTitle: AppString.caloriesBurnedMsg(totalCalories.round()));
      return;
    }

    if (intensity.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.selectIntensityMsg, color: Colors.amber);
      return;
    }
    if (activity.hrsController.text.trim().isEmpty && activity.minController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterTimeMsg, color: Colors.amber);
      return;
    } else if (activity.weightController.text.trim().isEmpty) {
      Utils().showErrorMessage(context, AppString.warning, AppString.enterWeightMsg, color: Colors.amber);
      return;
    }

    if (activity.calorieController.text.trim().isNotEmpty && (activity.hrsController.text.trim().isNotEmpty || activity.weightController.text.trim().isNotEmpty || intensity.trim().isNotEmpty)) {
      Utils().showErrorMessage(context, AppString.warning, AppString.caloriesOrWeightTimeMsg, color: Colors.amber);
      return;
    }

    final weight = double.tryParse(activity.weightController.text.trim()) ?? 1.0;
    final hrs = double.tryParse(activity.hrsController.text.trim()) ?? 0.0;
    final mins = double.tryParse(activity.minController.text.trim()) ?? 0.0;
    final totalTime = hrs + (mins / 60);

    totalCalories = weight * totalTime * getMetValue(activity, intensity);
    showConfirmationPopup(
        context: context,
        onConfirm: () {
          Navigator.pop(context);
          submitAndNavigate(activity);
        },
        onCancel: () {
          Navigator.pop(context);
        },
        title: AppString.successMsg,
        imagePath: activity.imagePath,
        subTitle: AppString.caloriesBurnedMsg(totalCalories.round()));
  }

  Future<void> submitAndNavigate(activity) async {
    final workoutModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    final c = workoutModel.customerUserId;
    final t = workoutModel.trainerId;
    Loader.show(context);
    debugPrint("track date===>${workoutModel.trackerSelectedDate}");
    if (widget.comingFromLogBody) {
      await workoutModel.logBodyPart(context: context, bodyPartId: workoutModel.selectedBodyPartIds).then((value) async {
        await workoutModel.storeWorkoutCalories(context: context, activity: activity, burnedCalories: totalCalories.toString(), intensity: intensity).then(
          (value) {
            Loader.hide(navigatorKey.currentContext ?? context);
            navigateToPreviousScreen(navigatorKey.currentContext ?? context);
            Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, AppString.caloriesAddedMsg);
            workoutModel.checkinID = '';
            workoutModel.setStartWorkoutLoading(false);
            workoutModel.trackerSelectedDate = DateTime.now();
            navigatePopUntilScreen(navigatorKey.currentContext ?? context, WorkoutTrackerScreen(customerUserId: c, trainerId: t, trackerDate: DateTime.now()));
          },
        ).onError(
          (error, stackTrace) {
            debugPrint('error==>$error $stackTrace');
            Loader.hide(navigatorKey.currentContext ?? context);
          },
        );
      });
    } else {
      await workoutModel.storeWorkoutCalories(context: context, activity: activity, burnedCalories: totalCalories.toString(), intensity: intensity).then(
        (value) {
          Loader.hide(navigatorKey.currentContext ?? context);
          Utils().showSuccessMessage(navigatorKey.currentContext ?? context, AppString.successMsg, AppString.caloriesAddedMsg);
          navigatePopUntilScreen(navigatorKey.currentContext ?? context, WorkoutTrackerScreen(customerUserId: c, trainerId: t, trackerDate: workoutModel.trackerSelectedDate));
        },
      ).onError(
        (error, stackTrace) {
          debugPrint('error==>$error $stackTrace');
          Loader.hide(navigatorKey.currentContext ?? context);
        },
      );
    }
  }
}

double getMetValue(Activity activity, String intensity) {
  final value = intensity.toLowerCase().split(' ').first;
  if (value == "low") {
    return activity.metaValues.first;
  } else if (value == "medium") {
    return activity.metaValues[1];
  } else if (value == "high") {
    return activity.metaValues.last;
  }
  return 1;
}

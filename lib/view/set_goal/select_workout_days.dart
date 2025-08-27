import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/set_goal/set_goal_result_screen.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';

class SelectWorkoutDays extends StatelessWidget {
  const SelectWorkoutDays({super.key});

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 10, 22, 0),
                  child: Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: AppString.noOfDaysYouArePlanningTo,
                          style: TextStyle(fontSize: screenWidth(context) * 0.045, fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: " ${AppString.workout}",
                          style: TextStyle(fontSize: screenWidth(context) * 0.045, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: textWidget(title: AppString.setWorkoutSubTitle, fontSize: screenWidth(context) * 0.036, textAlign: TextAlign.center, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 30),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: SizedBox(
                        height: screenWidth(context) * 0.8,
                        child: CupertinoPicker(
                          itemExtent: 60,
                          scrollController: FixedExtentScrollController(initialItem: setGoalViewModel.noWorkoutDaysList.indexOf(setGoalViewModel.selectedNoWorkoutDay)),
                          selectionOverlay: null,
                          backgroundColor: Colors.transparent,
                          onSelectedItemChanged: (value) => setGoalViewModel.setSelectedNoOfWorkoutDay(setGoalViewModel.noWorkoutDaysList.elementAt(value)),
                          children: setGoalViewModel.noWorkoutDaysList.map((data) => Center(child: textWidget(title: '$data', fontSize: screenWidth(context) * 0.06, textAlign: TextAlign.center, fontWeight: FontWeight.w600))).toList(),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                          width: 36,
                          color: Colors.transparent,
                          child: Image.asset(
                            AppString.rightArrowImg,
                            fit: BoxFit.fitWidth,
                            width: 30,
                            height: 30,
                            color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                          )),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                          width: 24,
                          color: Colors.transparent,
                          child: Image.asset(
                            AppString.leftArrowImg,
                            fit: BoxFit.fitWidth,
                            width: 30,
                            height: 40,
                            color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                          )),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: screenWidth(context) * 0.9,
            height: 45,
            margin: const EdgeInsets.only(top: 20, bottom: 20),
            child: customElevatedButton(
                context: context,
                label: AppString.next,
                onPressed: () => setGoalViewModel.setSelectedNoOfWorkoutDay != null ? nextScreenReplace(context, const SetGoalResultScreen()) : null,
                backgroundColor: setGoalViewModel.setSelectedNoOfWorkoutDay != null ? AppColors.primaryLightColor : Colors.grey,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                fontWeight: FontWeight.normal,
                textColor: AppColors.whiteColor),
          ),
        ),
      ],
    );
  }
}

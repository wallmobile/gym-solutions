import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/select_body_part_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_plan_screen.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';

class NoWorkoutPlanWidget extends StatefulWidget {
  const NoWorkoutPlanWidget({super.key});

  @override
  State<NoWorkoutPlanWidget> createState() => _NoWorkoutPlanWidgetState();
}

class _NoWorkoutPlanWidgetState extends State<NoWorkoutPlanWidget> {
  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: screenHeight(context) * .3),
          SvgPicture.asset(AppString.noWorkoutPlanSvg, height: screenHeight(context) * .2),
          const SizedBox(height: 20),
          textWidget(
            title: AppString.noWorkoutPlanMessage,
            fontSize: screenWidth(context) * .03,
            color: Colors.black54,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: screenHeight(context) * .4),
          ElevatedButton(
            onPressed: () {
              navigateToScreen(context, const WorkoutPlanScreen());
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              alignment: Alignment.center,
              fixedSize: const Size(double.maxFinite, 44),
              backgroundColor: AppColors.secondaryColor,
              foregroundColor: AppColors.whiteColor,
            ),
            child: textWidget(
              title: AppString.browsePlan,
              fontSize: screenWidth(context) * .03,
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {
              navigateToScreen(context, SelectBodyPartScreen(customerUserId: workoutViewModel.customerUserId, trainerId: workoutViewModel.trainerId));
            },
            child: textWidget(
              title: AppString.trackOwnWorkout,
              fontSize: screenWidth(context) * .03,
              color: AppColors.secondaryColor,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}

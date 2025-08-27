import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/text_cloud.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_tracker_screen.dart';
import 'package:strong_kiddo/view_model/dashboard/new_workout/workout_view_model.dart';

import '../../../../utils/utils.dart';
import '../../../widgets/tag_widget.dart';

class HomeWorkoutTimer extends StatelessWidget {
  final WorkoutTrackerViewModel workoutTrackerViewModel;
  final EdgeInsets? padding;
  final bool comingFromHome;
  const HomeWorkoutTimer({super.key, required this.workoutTrackerViewModel, this.padding, required this.comingFromHome});

  @override
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        width: screenWidth(context),
        child: ShadowContainer(
          padding: EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Positioned(
                    top: 22,
                    bottom: 0,
                    left: 16,
                    child: CustomPaint(
                      painter: ChatBubbleTriangle(),
                    ),
                  ),
                  TagWidget(
                    title: AppString.totalWorkoutTime,
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    borderRadius: 20,
                    textColor: AppColors.whiteColor,
                    backgroundColor: AppColors.secondaryColor,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset('assets/svg/workout_timer.svg'),
                  const SizedBox(width: 6),
                  Text(
                    workoutTrackerViewModel.checkoutTime,
                    style: timerStyle(fontSize: screenWidth(context) * .075),
                  ),
                  Spacer(),
                  SizedBox(
                    width: screenWidth(context) * .3,
                    child: SquareFilledButton(
                      onTap: () {
                        workoutTrackerViewModel.checkoutWithOutside(context: context);
                      },
                      borderRadius: 10,
                      color: AppColors.redCherry.withValues(alpha:.1),
                      textColor: AppColors.redCherry,
                      title: AppString.checkout,
                    ),
                  ),
                ],
              ),
              if (comingFromHome) ...[
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    if (workoutTrackerViewModel.validDate <= 0) {
                      navigateToScreen(
                          context,
                          WorkoutTrackerScreen(
                            customerUserId: workoutTrackerViewModel.customerUserId,
                            trainerId: workoutTrackerViewModel.trainerId,
                            trackerDate: DateTime.now(),
                          ));
                    } else {
                      Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
                    }
                  },
                  child: Container(
                    width: double.maxFinite,
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppString.startWorkoutActivity,
                          style: textStyle(
                            fontSize: screenWidth(context) * 0.03,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          AppString.workoutArrowSvg,
                          height: 24,
                          colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                        )
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 6),
              Center(
                child: Text(
                  '*${AppString.youCheckedIndAt} ${DateFormat('hh:mma').format(workoutTrackerViewModel.startDateTime).toLowerCase()}',
                  style: textStyle(fontSize: 11, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

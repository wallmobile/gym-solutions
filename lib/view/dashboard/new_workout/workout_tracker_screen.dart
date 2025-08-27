import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/half_border_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/exercise_analysis_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/exercise_graph_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_report_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/select_activity_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/select_body_part_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/home_workout_timer.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_insight_screen.dart';
import 'package:strong_kiddo/view/widgets/banners_widget.dart';
import 'package:strong_kiddo/view/widgets/reference_data_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/common_api_helper.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import '../home/normal_bottom_navigation_bar.dart';
import 'widgets/next_listtile.dart';
import 'widgets/shadow_container.dart';

class WorkoutTrackerScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  final DateTime trackerDate;
  final bool commingFromReport;

  const WorkoutTrackerScreen({super.key, required this.customerUserId, required this.trainerId, required this.trackerDate, this.commingFromReport = false});

  @override
  State<WorkoutTrackerScreen> createState() => _WorkoutTrackerScreenState();
}

class _WorkoutTrackerScreenState extends State<WorkoutTrackerScreen> {
  bool isExpanded = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.trainerId = widget.trainerId;
    classesViewModel.initData(context: context);
    if (classesViewModel.trainerUserId.isEmpty) {
      final id = await CommonApiHelper.instance.customerTrainerUser(context: context, customerUserId: widget.customerUserId);
      classesViewModel.trainerUserId = id;
    }
    if (classesViewModel.trainerId.isEmpty) {
      classesViewModel.trainerId = CommonApiHelper.instance.trainerId;
    }
    Future.wait([
      classesViewModel.customerWorkoutTrackerScreen(context: context, date: widget.trackerDate),
      classesViewModel.getBanners(),
    ]);
    classesViewModel.trackerSelectedDate = widget.trackerDate;
  }

  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: textWidget(title: AppString.workoutTracker, fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          leading: GestureDetector(
            onTap: () {
              if (widget.commingFromReport) {
                navigateToPushAndRemoveUntilScreen(context, NormalBottomNavigationBar(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
              } else {
                Navigator.pop(context);
              }
            },
            child: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              DatePicker(
                width: screenWidth(context) / 8,
                locale: context.locale.toStringWithSeparator(),
                DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)),
                initialSelectedDate: workoutViewModel.trackerSelectedDate,
                selectionColor: AppColors.secondaryColor,
                selectedTextColor: AppColors.whiteColor,
                dayTextStyle: textStyle(fontSize: 9, color: getTextColor(context)),
                dateTextStyle: textStyle(fontSize: 19, fontWeight: FontWeight.w600, color: getTextColor(context)),
                monthTextStyle: textStyle(fontSize: 9, color: getTextColor(context)),
                daysCount: 7,
                onDateChange: (date) {
                  workoutViewModel.trackerSelectedDate = date;
                  workoutViewModel.validDate = workoutViewModel.trackerSelectedDate.compareTo(DateTime.now());
                  Future.delayed(
                    const Duration(milliseconds: 200),
                    () async {
                      await workoutViewModel.customerWorkoutTrackerScreen(context: context, date: date);
                    },
                  );
                },
              ),
              const SizedBox(height: 24),
              if (homeScreenViewModel.workoutConsumed > 1 && !CommonApiHelper.instance.goalEnded && workoutViewModel.setGoalData != null)
                Builder(builder: (context) {
                  final goal = workoutViewModel.setGoalData!;
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: HalfBorderContainer(
                      padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
                      child: ExpansionTile(
                        childrenPadding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                        shape: InputBorder.none,
                        tilePadding: EdgeInsets.zero,
                        showTrailingIcon: false,
                        onExpansionChanged: (value) {
                          setState(() {
                            isExpanded = value;
                          });
                        },
                        trailing: SizedBox.shrink(),
                        title: Column(
                          children: [
                            Row(
                              children: [
                                const SizedBox(width: 14),
                                Text(AppString.myFitnessGoal, style: textStyle(fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600)),
                                const Spacer(),
                                Text(AppString.moreDetails, style: textStyle(fontSize: screenWidth(context) * .028, color: AppColors.primaryLightColor)),
                                Icon(
                                  isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                  color: AppColors.primaryLightColor,
                                  size: screenWidth(context) * .035,
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(width: 14),
                                SvgPicture.asset(
                                  AppString.workoutArrowSvg,
                                  height: screenWidth(context) * .07,
                                  colorFilter: ColorFilter.mode(AppColors.secondaryColor, BlendMode.srcIn),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: goal.workoutCompletedDaysCount,
                                            style: textStyle(fontSize: screenWidth(context) * .044, fontWeight: FontWeight.w700),
                                          ),
                                          TextSpan(
                                            text: '/${goal.minWorkoutSessions}',
                                            style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w600, color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(AppString.workoutSessions, style: textStyle(fontSize: screenWidth(context) * .028)),
                                  ],
                                ),
                                const Spacer(),
                                SvgPicture.asset(AppString.calorieSvg, height: screenWidth(context) * .06),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "${goal.calBurnedEachWorkout} ",
                                            style: textStyle(fontSize: screenWidth(context) * .044, fontWeight: FontWeight.w700),
                                          ),
                                          TextSpan(
                                            text: AppString.cal,
                                            style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w600, color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(AppString.toBurntPerWorkout, style: textStyle(fontSize: screenWidth(context) * .028)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        children: [
                          Divider(color: AppColors.primaryLightColor.withValues(alpha:.2), thickness: 1.3),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${AppString.startDate} :',
                                style: textStyle(fontSize: screenWidth(context) * .03),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                goal.startDateFormatted,
                                style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                              ),
                              Spacer(),
                              Text(
                                '${AppString.endDate} :',
                                style: textStyle(fontSize: screenWidth(context) * .03),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                goal.endDateFormatted,
                                style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${AppString.targetWeight} :',
                                style: textStyle(fontSize: screenWidth(context) * .03),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "${goal.targetWeightInKG} ${AppString.kg}",
                                style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600, color: AppColors.greenColor),
                              ),
                              Spacer(),
                              Text(
                                '${AppString.totalDays} :',
                                style: textStyle(fontSize: screenWidth(context) * .03),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                goal.goalAchieveDays,
                                style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text(
                                '${AppString.workoutSessionsPerWeek} :',
                                style: textStyle(fontSize: screenWidth(context) * .03),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "${goal.workoutDaysCount} ${AppString.days}",
                                style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              if (workoutViewModel.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: ShimmerContainer(width: double.maxFinite, height: 70),
                ),
              if (!workoutViewModel.isLoading && workoutViewModel.customerTrackerData != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ShadowContainer(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          AppString.burnedCalculator,
                          style: textStyle(fontWeight: FontWeight.w500),
                        ),
                        Divider(),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          leading: CircularPercentIndicator(
                            animation: true,
                            animationDuration: 1000,
                            lineWidth: 5,
                            progressColor: AppColors.secondaryColor,
                            backgroundColor: AppColors.greyBorderColor.withValues(alpha:0.3),
                            percent: workoutViewModel.customerTrackerData!.caloriesPercentage,
                            radius: 20,
                            center: CircleAvatar(
                              backgroundColor: Colors.transparent,
                              radius: 18,
                              child: SvgPicture.asset(
                                AppString.dumbbell,
                                height: 15,
                                colorFilter: ColorFilter.mode(
                                  AppColors.instance.antiScaffoldColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          title: textWidget(
                            title: "${workoutViewModel.customerTrackerData!.caloriesToBeBurned} ${AppString.outOf} ${workoutViewModel.customerTrackerData!.caloriesTarget}",
                            fontSize: screenWidth(context) * 0.03,
                            fontWeight: FontWeight.w600,
                          ),
                          subtitle: textWidget(title: AppString.caloriesBurnt, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w500),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  navigateToScreen(context, ExerciseAnalysisScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                                },
                                child: CircleAvatar(
                                  backgroundColor: AppColors.instance.shadowColor,
                                  radius: 16,
                                  child: Icon(Icons.bar_chart_rounded, color: AppColors.secondaryColor),
                                ),
                              ),
                              const SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  if (workoutViewModel.validDate <= 0) {
                                    navigateToScreen(context, const SelectActivityScreen());
                                  } else {
                                    Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
                                  }
                                },
                                child: CircleAvatar(
                                  backgroundColor: AppColors.primaryLightColor,
                                  radius: 16,
                                  child: const Icon(Icons.add, color: AppColors.whiteColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              if (workoutViewModel.startWorkoutLoading && workoutViewModel.checkoutTime.isEmpty) ...[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: ShimmerContainer(
                    height: 300,
                    width: double.maxFinite,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (workoutViewModel.checkoutTime.isNotEmpty && !workoutViewModel.startWorkoutLoading) ...[
                HomeWorkoutTimer(workoutTrackerViewModel: workoutViewModel, comingFromHome: false),
                const SizedBox(height: 16),
              ],
              if (workoutViewModel.customerTrackerData != null && !workoutViewModel.isLoading && workoutViewModel.customerTrackerData!.checkedInId.isNotEmpty)
                Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.fromLTRB(16, 14, 0, 4),
                  child: textWidget(title: AppString.lastWorkouts, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
                ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Divider(height: 1, color: Colors.grey),
              ),
              if (workoutViewModel.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: ShimmerContainer(
                    width: double.maxFinite,
                    height: 70,
                  ),
                ),
              if (workoutViewModel.customerTrackerData != null && !workoutViewModel.isLoading && workoutViewModel.customerTrackerData!.checkedInId.isNotEmpty)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  dense: true,
                  title: textWidget(
                    title: workoutViewModel.customerTrackerData?.lastBodyPartWorkoutName ?? '-',
                    fontSize: screenWidth(context) * 0.03,
                    fontWeight: FontWeight.w500,
                  ),
                  subtitle: textWidget(
                    title: workoutViewModel.customerTrackerData?.formattedDate ?? "-",
                    fontSize: screenWidth(context) * 0.02,
                    fontWeight: FontWeight.w400,
                  ),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      surfaceTintColor: AppColors.secondaryColor,
                      overlayColor: AppColors.secondaryColor,
                    ),
                    onPressed: () {
                      workoutViewModel.checkinID = workoutViewModel.customerTrackerData!.checkedInId;
                      navigateToScreen(context, MyReportScreen(comingFromCheckout: false));
                    },
                    child: workoutViewModel.customerTrackerData!.checkedInId.isEmpty
                        ? const SizedBox(width: 40, height: 40)
                        : textWidget(
                            title: AppString.viewReport,
                            fontSize: screenWidth(context) * 0.03,
                            color: AppColors.secondaryColor,
                          ),
                  ),
                ),
              const SizedBox(height: 24),
              if(!AppHelper.hideExerciseLibrary)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (workoutViewModel.validDate <= 0) {
                            navigateToScreen(context, MyWorkoutPlanScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                          } else {
                            Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
                          }
                        },
                        child: ShadowContainer(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(AppString.myWorkPlan, height: 32),
                              const SizedBox(height: 10),
                              textWidget(title: AppString.myWorkoutPlan, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (workoutViewModel.validDate <= 0) {
                            navigateToScreen(context, SelectBodyPartScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                          } else {
                            Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
                          }
                        },
                        child: ShadowContainer(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(AppString.lockDumbbell, height: 32),
                              const SizedBox(height: 10),
                              textWidget(title: AppString.weightTrainingLibrary, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if(AppHelper.hideExerciseLibrary)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: NextListTile(
                  onTap: () {
                    if (workoutViewModel.validDate <= 0) {
                      navigateToScreen(context, MyWorkoutPlanScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                    } else {
                      Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
                    }
                  },
                  onIconTap: () {
                    if (workoutViewModel.validDate <= 0) {
                      navigateToScreen(context, MyWorkoutPlanScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                    } else {
                      Utils().showErrorMessage(context, AppString.warning, AppString.futureDate, color: Colors.amber);
                    }
                  },
                  title: AppString.myWorkoutPlan,
                  imagePath: AppString.myWorkPlan,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: NextListTile(
                  onTap: () {
                    navigateToScreen(context, ExerciseGraphScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                  },
                  onIconTap: () {
                    navigateToScreen(context, ExerciseGraphScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                  },
                  title: AppString.exerciseGraph,
                  imagePath: AppString.chartBar,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: NextListTile(
                  onTap: () {
                    navigateToScreen(context, WorkoutInsightScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                  },
                  onIconTap: () {
                    navigateToScreen(context, WorkoutInsightScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                  },
                  title: AppString.workoutAnalysis,
                  imagePath: AppString.searchBarChart,
                ),
              ),
              const SizedBox(height: 24),
              BannersWidget(
                content: workoutViewModel.advertisementContent,
              ),
              const SizedBox(height: 16),
              ReferenceDataWidget(),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

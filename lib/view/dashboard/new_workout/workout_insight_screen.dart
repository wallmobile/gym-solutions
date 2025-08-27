import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_report_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/body_part_log_bottomsheet.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/next_listtile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/title_subtitle_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import 'check_calender_insight_screen.dart';
import 'widgets/layout_widget.dart';

class WorkoutInsightScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  const WorkoutInsightScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<WorkoutInsightScreen> createState() => _WorkoutInsightScreenState();
}

class _WorkoutInsightScreenState extends State<WorkoutInsightScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        initCall();
      },
    );
  }

  void initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.trainerId = widget.trainerId;
    classesViewModel.startDate = DateTime.now().subtract(const Duration(days: 7));
    classesViewModel.endDate = DateTime.now();
    await classesViewModel.bodyPartStats(context: context);
    await classesViewModel.checkinLogs(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icons.arrow_back_ios_outlined,
          centerTitle: true,
          mainWidget: textWidget(title: AppString.workoutAnalysis, fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          actions: [
            GestureDetector(
              onTap: () {
                workoutTrackerViewModel.showCalender(context, isWorkoutInsight: true);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SvgPicture.asset(
                  AppString.calendar,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.instance.antiScaffoldColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (workoutTrackerViewModel.isExerciseLoading) ...[
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 20),
                    ShimmerContainer(height: screenHeight(context) * .15, width: double.maxFinite),
                    const SizedBox(height: 20),
                    ShimmerContainer(height: screenHeight(context) * .6, width: double.maxFinite),
                  ],
                )
              ],
              if (workoutTrackerViewModel.selectedBodyPartSession != null && workoutTrackerViewModel.bodyPartSession.isNotEmpty)
                ShadowContainer(
                  blurRadius: 4,
                  spreadRadius: 2,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleSubtitle(
                        title: "${workoutTrackerViewModel.selectedBodyPartSession!.customerSessions}",
                        subtitle: AppString.totalWorkout,
                        titleColor: AppColors.secondaryColor,
                        titleSize: 0.03,
                        crossAxisAlignment: CrossAxisAlignment.center,
                      ),
                      TitleSubtitle(
                        title: "${workoutTrackerViewModel.selectedBodyPartSession!.totalSets}",
                        subtitle: AppString.totalSets,
                        titleColor: AppColors.secondaryColor,
                        titleSize: 0.03,
                        crossAxisAlignment: CrossAxisAlignment.center,
                      ),
                      TitleSubtitle(
                        title: "${workoutTrackerViewModel.selectedBodyPartSession!.totalReps}",
                        subtitle: AppString.totalReps,
                        titleColor: AppColors.secondaryColor,
                        titleSize: 0.03,
                        crossAxisAlignment: CrossAxisAlignment.center,
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 20),
              if (workoutTrackerViewModel.workoutAnalysis != null && !workoutTrackerViewModel.isExerciseLoading && workoutTrackerViewModel.workoutAnalysis!.bodyPartSession.isNotEmpty)
                ShadowContainer(
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: textWidget(title: AppString.basedBodyPart, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w600),
                        trailing: textWidget(title: "${AppString.last} 7 ${AppString.days}", fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
                      ),
                      const Divider(height: 1, color: Colors.grey),
                      const SizedBox(height: 14),
                      if (workoutTrackerViewModel.workoutAnalysis == null || workoutTrackerViewModel.isExerciseLoading) ShimmerContainer(height: screenWidth(context) * .5),
                      if (workoutTrackerViewModel.workoutAnalysis != null && !workoutTrackerViewModel.isExerciseLoading)
                        SfCircularChart(
                          legend: const Legend(position: LegendPosition.bottom, isVisible: true),
                          series: workoutTrackerViewModel.getRoundedDoughnutSeries(),
                          palette: Colors.primaries,
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 20),
              if (!workoutTrackerViewModel.isExerciseLoading)
                NextListTile(
                  imagePath: AppString.checkInCalenderSvg,
                  title: AppString.checkInCalendar,
                  onTap: () {
                    navigateToScreen(context, const CheckCalenderInsightScreen());
                  },
                  onIconTap: () {
                    navigateToScreen(context, const CheckCalenderInsightScreen());
                  },
                ),
              const SizedBox(height: 24),
              if (workoutTrackerViewModel.isLoading) const ListTileShimmer(itemCount: 5),
              if (workoutTrackerViewModel.bodyPartSessionsLogList.isNotEmpty && !workoutTrackerViewModel.isLoading) ...[
                Row(
                  children: [
                    textWidget(title: AppString.recentWorkoutSessions, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
                    const SizedBox(width: 2),
                    // textWidget(title: "(${AppString.todays.capitalizeFirst})", fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(height: 1, color: Colors.grey),
                const SizedBox(height: 14),
                ShadowContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: ListView.separated(
                    itemCount: workoutTrackerViewModel.bodyPartSessionsLogList.length,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    separatorBuilder: (context, index) => const Divider(
                      height: 1,
                      color: Colors.grey,
                    ),
                    itemBuilder: (context, index) {
                      final model = workoutTrackerViewModel.bodyPartSessionsLogList[index];
                      return ListTile(
                        onTap: () {
                          if (model.allowLog) {
                            showBodyPartBottomSheet(context: context, model: model,bodyPart: model.title);
                          } else {
                            workoutTrackerViewModel.checkinID = model.checkedInId;
                            navigateToScreen(context, MyReportScreen(comingFromInsight: true));
                          }
                        },
                        contentPadding: EdgeInsets.zero,
                        title: textWidget(title: model.bodyPartTitle, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
                        subtitle: Row(
                          children: [
                            textWidget(title: model.exerciseDate, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w400),
                            const SizedBox(width: 4),
                            textWidget(title: "${model.caloriesBurned} ${AppString.kcal}", fontSize: screenWidth(context) * 0.025, fontWeight: FontWeight.w500, color: AppColors.primaryLightColor),
                          ],
                        ),
                        trailing: Icon(Icons.arrow_forward_ios_outlined, size: 20),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
              ],
              if (workoutTrackerViewModel.workoutAnalysis != null && !workoutTrackerViewModel.isExerciseLoading && workoutTrackerViewModel.workoutAnalysis!.bodyPartSession.isEmpty)
                Center(child: EmptyWidget(title: AppString.recordNotAvailable)),
            ],
          ),
        ),
      ),
    );
  }
}

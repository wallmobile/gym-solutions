import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/widgets/app_graph_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../model/dashboard/new_workout/exercise_analysis.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import '../../set_goal/set_goal_screen.dart';
import 'widgets/layout_widget.dart';

class ExerciseAnalysisScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const ExerciseAnalysisScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<ExerciseAnalysisScreen> createState() => _ExerciseAnalysisScreenState();
}

class _ExerciseAnalysisScreenState extends State<ExerciseAnalysisScreen> {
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
    classesViewModel.startDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));
    classesViewModel.endDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).add(const Duration(days: 6));
    classesViewModel.exerciseDropDown = classesViewModel.dropDownList.first;
    await classesViewModel.exerciseAnalysisApi(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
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
          mainWidget: textWidget(title: AppString.exerciseAnalysis, fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          // actions: [
          //   GestureDetector(
          //     onTap: () {
          //       workoutViewModel.showCalender(context);
          //     },
          //     child: Padding(
          //       padding: const EdgeInsets.symmetric(horizontal: 10),
          //       child: SvgPicture.asset(AppString.calendar, height: 24, colorFilter:ColorFilter.mode(AppColors.instance.textColor, BlendMode.srcIn),),
          //     ),
          //   ),
          // ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (workoutViewModel.exerciseAnalysis == null && !workoutViewModel.isExerciseLoading) ...[EmptyWidget(title: AppString.recordNotAvailable)],
              ExerciseAnalysisGraphWidget(workoutViewModel: workoutViewModel),
              if (workoutViewModel.exerciseAnalysis != null) ...[
                if (workoutViewModel.exerciseAnalysis != null && workoutViewModel.isCurrentWeek)
                  HereIsFeedbackWidget(
                    weeklyTarget: workoutViewModel.exerciseAnalysis?.targetCaloies ?? "",
                    burnerOrConsumed: workoutViewModel.exerciseAnalysis?.weeklyTotalBurned ?? "",
                    burnerOrConsumedRemained: workoutViewModel.exerciseAnalysis!.burnedRemained,
                    weekAnd: AppString.weekAnd,
                    yourWeeklyTarget: AppString.yourWeeklyTarget,
                    noOfDaysRemained: workoutViewModel.exerciseAnalysis!.noOfDaysRemained,
                    goalCompleted: workoutViewModel.exerciseAnalysis!.goalEnded,
                  ),
                const SizedBox(height: 24),
                if (workoutViewModel.exerciseAnalysis != null && workoutViewModel.exerciseAnalysis!.activityData.isNotEmpty)
                  ShadowContainer(
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: textWidget(
                            title: AppString.basedOnExerciseCategory,
                            fontSize: screenWidth(context) * 0.03,
                            fontWeight: FontWeight.w600,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: workoutViewModel.isCurrentWeek
                              ? textWidget(
                                  title: "${AppString.last} 7 ${AppString.days}",
                                  fontSize: screenWidth(context) * 0.03,
                                  fontWeight: FontWeight.w500,
                                  overflow: TextOverflow.ellipsis,
                                )
                              : const SizedBox(height: 10, width: 10),
                        ),
                        Divider(height: 1, color: Colors.grey.shade300),
                        const SizedBox(height: 14),
                        if (workoutViewModel.exerciseAnalysis == null || workoutViewModel.isExerciseLoading) ShimmerContainer(height: screenWidth(context) * .5),
                        if (workoutViewModel.exerciseAnalysis != null && !workoutViewModel.isExerciseLoading)
                          SfCircularChart(
                            legend: const Legend(position: LegendPosition.bottom, isVisible: true),
                            series: workoutViewModel.getRoundedDoughnutSeriesForActivity(),
                            palette: Colors.primaries,
                          ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class MyProgressScreenShimmer extends StatelessWidget {
  const MyProgressScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ShimmerContainer(
        height: screenHeight(context) * .6,
        width: double.maxFinite,
      ),
    );
  }
}

class ExerciseAnalysisGraphWidget extends StatefulWidget {
  final WorkoutTrackerViewModel workoutViewModel;

  const ExerciseAnalysisGraphWidget({super.key, required this.workoutViewModel});

  @override
  State<ExerciseAnalysisGraphWidget> createState() => _ExerciseAnalysisGraphWidgetState();
}

class _ExerciseAnalysisGraphWidgetState extends State<ExerciseAnalysisGraphWidget> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          leading: textWidget(title: AppString.dailyCaloriesBurned, fontSize: screenWidth(context) * 0.032, fontWeight: FontWeight.w600),
          trailing: DropdownButton(
            style: textStyle(fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
            iconEnabledColor: AppColors.secondaryColor,
            dropdownColor: Theme.of(context).cardColor,
            value: widget.workoutViewModel.exerciseDropDown,
            items: widget.workoutViewModel.dropDownList.map(((String, String) value) {
              return DropdownMenuItem(
                value: value,
                child: Text(value.$1),
              );
            }).toList(),
            underline: const SizedBox.shrink(),
            focusColor: Colors.transparent,
            onChanged: (newValue) {
              widget.workoutViewModel.onDropDownChanged(context, newValue);
            },
          ),
        ),
        if (widget.workoutViewModel.isExerciseLoading) const MyProgressScreenShimmer(),
        if (!widget.workoutViewModel.isExerciseLoading) ...[
          const Divider(height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              if (widget.workoutViewModel.isCurrentWeek) ...[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(children: [
                        TextSpan(
                          text: widget.workoutViewModel.exerciseAnalysis?.weeklyTotalBurned ?? "0.0",
                          style: textStyleWidget(screenWidth(context) * .032, AppColors.secondaryColor, FontWeight.w700),
                        ),
                        TextSpan(
                          text: " ${AppString.cal}",
                          style: textStyleWidget(screenWidth(context) * .032, AppColors.instance.textColor, FontWeight.w700),
                        ),
                      ]),
                    ),
                    Text(
                      AppString.weeklyTotal,
                      style: textStyleWidget(screenWidth(context) * .03, AppColors.instance.textColor, FontWeight.w500),
                    ),
                  ],
                ),
                const SizedBox(width: 30),
              ],
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: widget.workoutViewModel.exerciseAnalysis?.averageCalories ?? "0.0",
                        style: textStyleWidget(screenWidth(context) * .032, AppColors.secondaryColor, FontWeight.w700),
                      ),
                      TextSpan(
                        text: ' ${AppString.cal}',
                        style: textStyleWidget(screenWidth(context) * .032, AppColors.instance.textColor, FontWeight.w700),
                      ),
                    ]),
                  ),
                  Text(
                    AppString.averagePerWorkout,
                    style: textStyleWidget(screenWidth(context) * .03, AppColors.instance.textColor, FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          if (widget.workoutViewModel.exerciseAnalysis != null && widget.workoutViewModel.exerciseAnalysis!.caloiesData.isNotEmpty)
            AppGraphWidget(
              maximum: widget.workoutViewModel.exerciseAnalysis?.maxValue ?? 100,
              minimum: widget.workoutViewModel.exerciseAnalysis?.minValue ?? 0.0,
              interval: widget.workoutViewModel.exerciseAnalysis?.interval ?? 20.0,
              average: widget.workoutViewModel.exerciseAnalysis?.averageCalories ?? '0',
              tooltipBehavior: tooltipBehavior,
              series: <CartesianSeries>[
                SplineAreaSeries<CaloiesDatum, String>(
                  dataSource: widget.workoutViewModel.exerciseAnalysis!.caloiesData,
                  color: AppColors.secondaryColor,
                  markerSettings: MarkerSettings(isVisible: true, color: AppColors.secondaryColor),
                  name: AppString.caloriesBurnt,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.secondaryColor, Colors.white],
                  ),
                  xValueMapper: (CaloiesDatum datum, _) {
                    return datum.date;
                  },
                  yValueMapper: (CaloiesDatum datum, _) {
                    return datum.calorie;
                  },
                )
              ],
            ),
          const SizedBox(height: 24),
        ],
      ],
    );
  }
}

class HereIsFeedbackWidget extends StatelessWidget {
  final String weeklyTarget;
  final String burnerOrConsumed;
  final String burnerOrConsumedRemained;
  final String weekAnd;
  final String yourWeeklyTarget;
  final String noOfDaysRemained;
  final bool goalCompleted;

  const HereIsFeedbackWidget({
    super.key,
    required this.weeklyTarget,
    required this.burnerOrConsumed,
    required this.burnerOrConsumedRemained,
    required this.weekAnd,
    required this.yourWeeklyTarget,
    required this.noOfDaysRemained,
    required this.goalCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        textWidget(title: AppString.hereIsFeedback, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600, color: AppColors.secondaryColor),
        const SizedBox(height: 10),
        SizedBox(
          width: double.maxFinite,
          child: ShadowContainer(
            padding: const EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShadowContainer(
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    child: SvgPicture.asset(AppString.commentSvg, height: 20),
                  ),
                ),
                const SizedBox(width: 10),
                if (!goalCompleted)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          softWrap: true,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: yourWeeklyTarget,
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: weeklyTarget,
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.secondaryColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: "${AppString.kcalWeek}\n$weekAnd",
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: burnerOrConsumed,
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.secondaryColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: " ${AppString.kcal}",
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          softWrap: true,
                          // overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppString.soYouAre,
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: burnerOrConsumedRemained,
                                style: textStyleWidget(screenWidth(context) * 0.03, Colors.red, FontWeight.w600),
                              ),
                              TextSpan(
                                text: AppString.theTargetCalories,
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: " & ${AppString.noOfDaysRemainedPart1}",
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: " $noOfDaysRemained ",
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.primaryLightColor, FontWeight.w600),
                              ),
                              TextSpan(
                                text: AppString.noOfDaysRemainedPart2,
                                style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                if (goalCompleted)
                  Flexible(
                    child: GestureDetector(
                      onTap: () {
                        navigateToScreen(context, const SetGoalScreen(isSignUpFlow: false, isCouponAssigned: false,));
                      },
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: AppString.goalEnded,
                              style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                            ),
                            TextSpan(
                              text: "${AppString.clickHereWord} ",
                              style: textStyleWidget(screenWidth(context) * 0.03, AppColors.secondaryColor, FontWeight.w600),
                            ),
                            TextSpan(
                              text: AppString.goalEndedPart2,
                              style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        )
      ],
    );
  }
}

///Text(
//                         AppString.goalEnded,
//                         style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
//                       )

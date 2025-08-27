import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/view/dashboard/diet/diet_insights.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/exercise_analysis_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/next_listtile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_tracker_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipes_listing_screen.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import '../../set_goal/goal_preference_screen.dart';
import '../../set_goal/set_goal_screen.dart';
import '../../set_goal/widget/option_popup.dart';
import '../../widgets/reference_data_widget.dart';
import '../diet/diet_plans_screen.dart';
import '../membership_plan/half_border_container.dart';
import '../new_workout/my_workout_plan_screen.dart';

class ProgressAnalysisScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  final bool isGoalSet;

  const ProgressAnalysisScreen({super.key, required this.customerUserId, required this.trainerId, this.isGoalSet = false});

  @override
  State<ProgressAnalysisScreen> createState() => _ProgressAnalysisScreenState();
}

class _ProgressAnalysisScreenState extends State<ProgressAnalysisScreen> with TickerProviderStateMixin {
  late final TabController tabController;
  int tabIndex = 0;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void initCall() async {
    tabController.addListener(
      () {
        if (tabController.indexIsChanging || tabController.index != tabController.previousIndex) {
          tabIndex = tabController.index;
          setState(() {});
        }
      },
    );
    final workoutViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    workoutViewModel.customerUserId = widget.customerUserId;
    workoutViewModel.trainerId = widget.trainerId;
    workoutViewModel.exerciseDropDown = workoutViewModel.dropDownList.first;
    workoutViewModel.startDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));
    workoutViewModel.endDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).add(const Duration(days: 6));
    workoutViewModel.exerciseDropDown = workoutViewModel.dropDownList.first;

    dietViewModel.dietGraphSelectedFilter = dietViewModel.graphFilterDropDownList.first;
    dietViewModel.graphStartDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));
    dietViewModel.graphEndDate = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).add(const Duration(days: 6));
    Future.wait([
      workoutViewModel.exerciseAnalysisApi(context: context),
      dietViewModel.fetchCustomerDietData(widget.customerUserId, context, DateTime.now()),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios_outlined, color: AppColors.instance.antiScaffoldColor, size: 22),
          ),
          centerTitle: true,
          title: Text(
            widget.isGoalSet ? AppString.goalTrackingAnalysis : AppString.progressAnalysis,
            style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
          ),
          actions: [
            if (workoutViewModel.exerciseAnalysis != null && workoutViewModel.isReset && !workoutViewModel.exerciseAnalysis!.goalEnded)
              GestureDetector(
                onTap: () async {
                  showOptionPopup(
                    context: context,
                    onConfirm: () {
                      Navigator.pop(context);
                      navigateToScreen(context, const SetGoalScreen(isSignUpFlow: false, isCouponAssigned: false,));
                    },
                    onCancel: () {
                      Navigator.pop(context);
                      navigateToScreen(context, const GoalPreferenceScreen());
                    },
                    confirmText: AppString.startFitnessGoal,
                    cancelText: AppString.setYourGoalManually,
                  );
                },
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 14, 0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.refresh, color: AppColors.primaryLightColor, size: 20),
                        const SizedBox(width: 4),
                        textWidget(
                          title: AppString.reset,
                          color: AppColors.primaryLightColor,
                          fontSize: screenWidth(context) * 0.034,
                          fontWeight: FontWeight.w600,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            if (workoutViewModel.exerciseAnalysis != null && !workoutViewModel.isReset || (workoutViewModel.exerciseAnalysis != null && workoutViewModel.exerciseAnalysis!.goalEnded))
              GestureDetector(
                onTap: () async {
                  navigateToScreen(context, const SetGoalScreen(isSignUpFlow: true, isCouponAssigned: false,));
                },
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 14, 0),
                    child: textWidget(
                      title: AppString.setMyGoals,
                      color: AppColors.primaryLightColor,
                      fontSize: screenWidth(context) * 0.03,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
              ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomScrollView(
            slivers: [
              if (widget.isGoalSet)
                SliverAppBar(
                  expandedHeight: platFormHeight(context, .47) * .55,
                  automaticallyImplyLeading: false,
                  flexibleSpace: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (workoutViewModel.setGoalLoading)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ShimmerContainer(
                              height: screenHeight(context) * .5,
                              width: double.maxFinite,
                            ),
                          ),
                        if (!workoutViewModel.setGoalLoading && workoutViewModel.setGoalData != null && widget.isGoalSet) ...[
                          Builder(builder: (context) {
                            final goal = workoutViewModel.setGoalData!;
                            return HalfBorderContainer(
                              padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
                              child: ExpansionTile(
                                childrenPadding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                shape: InputBorder.none,
                                initiallyExpanded: true,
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
                                        Text(AppString.myGoalDetails, style: textStyle(fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600)),
                                        const Spacer(),
                                        if (goal.fitnessGoalFormatted.isNotEmpty)
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: AppColors.primaryLightColor.withValues(alpha:.1),
                                              borderRadius: BorderRadius.circular(24),
                                            ),
                                            child: Text(
                                              goal.fitnessGoalFormatted,
                                              style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor, fontWeight: FontWeight.w600),
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(width: 14),
                                        SvgPicture.asset(AppString.consumedSpoonSvg, height: screenWidth(context) * .07),
                                        const SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: goal.calorieConsumptionTarget,
                                                    style: textStyle(fontSize: screenWidth(context) * .044, fontWeight: FontWeight.w700),
                                                  ),
                                                  TextSpan(
                                                    text: ' ${AppString.cal}',
                                                    style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w600, color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Text(AppString.consumePerDay, style: textStyle(fontSize: screenWidth(context) * .028)),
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
                                        style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600, color: AppColors.redCherry),
                                      ),
                                    ],
                                  ),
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
                            );
                          }),
                          const SizedBox(height: 20)
                        ],
                      ],
                    ),
                  ),
                ),
              if (workoutViewModel.isExerciseLoading && dietViewModel.isExerciseLoading)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ShimmerContainer(
                          height: screenHeight(context) * .6,
                          width: double.maxFinite,
                        ),
                        const SizedBox(height: 16),
                        ShimmerContainer(
                          height: screenHeight(context) * .4,
                          width: double.maxFinite,
                        ),
                      ],
                    ),
                  ),
                ),
              if (!workoutViewModel.isExerciseLoading || !dietViewModel.isExerciseLoading) ...[
                SliverPersistentHeader(
                  pinned: true,
                  delegate: PersistentHeader(
                      height: 44,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.instance.tabBackgroundColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.greyColor.withValues(alpha:.1),
                          ),
                        ),
                        child: TabBar(
                          controller: tabController,
                          indicator: BoxDecoration(
                            color: tabIndex == 0 ? AppColors.primaryLightColor : AppColors.secondaryColor,
                            borderRadius: tabIndex == 0
                                ? const BorderRadius.horizontal(left: Radius.circular(10))
                                : const BorderRadius.horizontal(
                                    right: Radius.circular(10),
                                  ),
                          ),
                          physics: const ClampingScrollPhysics(),
                          splashBorderRadius: BorderRadius.circular(10),
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerColor: Colors.transparent,
                          dividerHeight: 0,
                          labelStyle: textStyleWidget(screenWidth(context) * .025, Colors.white, FontWeight.w600),
                          unselectedLabelStyle: textStyleWidget(screenWidth(context) * .025, AppColors.greyColor, FontWeight.w500),
                          padding: EdgeInsets.zero,
                          tabs: <Widget>[
                            Tab(
                              text: AppString.caloriesConsumed,
                            ),
                            Tab(
                              text: AppString.caloriesBurnt,
                            ),
                          ],
                          onTap: (i) {
                            tabIndex = i;
                            setState(() {});
                          },
                        ),
                      )),
                ),
                SliverToBoxAdapter(child: const SizedBox(height: 10)),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: platFormHeight(context, .56) * 1.7,
                    child: TabBarView(
                      controller: tabController,
                      clipBehavior: Clip.hardEdge,
                      children: [
                        Column(
                          children: [
                            DietInsightGraphWidget(dietViewModel: dietViewModel),
                            const SizedBox(height: 24),
                            if (dietViewModel.isCurrentWeek)
                              HereIsFeedbackWidget(
                                weeklyTarget: dietViewModel.customerDietAnalysis.weeklyConsumeTarget,
                                burnerOrConsumed: dietViewModel.customerDietAnalysis.caloriesConsumed != "0"
                                    ? double.tryParse(dietViewModel.customerDietAnalysis.caloriesConsumed ?? '')?.toStringAsFixed(2) ?? "- -"
                                    : "--",
                                burnerOrConsumedRemained: dietViewModel.customerDietAnalysis.consumeRemained,
                                weekAnd: AppString.weekAndConsumed,
                                yourWeeklyTarget: AppString.yourWeeklyConsumeTarget,
                                noOfDaysRemained: dietViewModel.customerDietAnalysis.noOfDaysRemained ?? '',
                                goalCompleted: dietViewModel.customerDietAnalysis.goalEnded,
                              ),
                            const SizedBox(height: 24),
                            NextListTile(
                              imagePath: AppString.trackYourDietImg,
                              title: AppString.trackYourDiet,
                              onTap: () => navigateToScreen(context, DietPlansScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId)),
                              onIconTap: () => navigateToScreen(context, DietPlansScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId)),
                            ),
                            const SizedBox(height: 16),
                            ReferenceDataWidget(),
                            const SizedBox(height: 24),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ExerciseAnalysisGraphWidget(workoutViewModel: workoutViewModel),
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
                            NextListTile(
                              imagePath: AppString.workoutImg,
                              title: AppString.trackYourWorkout,
                              onTap: () => navigateToScreen(
                                  context,
                                  WorkoutTrackerScreen(
                                    customerUserId: widget.customerUserId,
                                    trainerId: widget.trainerId,
                                    trackerDate: DateTime.now(),
                                  )),
                              onIconTap: () => navigateToScreen(
                                  context,
                                  WorkoutTrackerScreen(
                                    customerUserId: widget.customerUserId,
                                    trainerId: widget.trainerId,
                                    trackerDate: DateTime.now(),
                                  )),
                            ),
                            const SizedBox(height: 16),
                            ReferenceDataWidget(),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ],
                    ),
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

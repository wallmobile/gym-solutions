import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/app_search_bar.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/new_workout/workout_view_model.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../widgets/reference_data_widget.dart';

class WorkoutPlanScreen extends StatefulWidget {
  const WorkoutPlanScreen({super.key});

  @override
  State<WorkoutPlanScreen> createState() => _WorkoutPlanScreenState();
}

class _WorkoutPlanScreenState extends State<WorkoutPlanScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        intCall();
      },
    );
  }

  void intCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    await classesViewModel.fetchTrainerWorkoutPlan(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutVieModel = context.watch<WorkoutTrackerViewModel>();

    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          centerTitle: true,
          onPressed: () => Navigator.pop(context),
          icon: Icons.arrow_back_ios_outlined,
          mainWidget: textWidget(title: "${AppString.workoutPlan}s", fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(text: AppString.choose, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                      TextSpan(text: AppString.suitable, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                      TextSpan(text: AppString.workoutPlan.toLowerCase(), style: textStyleWidget(screenWidth(context) * .04, AppColors.secondaryColor, FontWeight.w600)),
                      TextSpan(text: AppString.fromBelow, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AppSearchBar(
                controller: workoutVieModel.planSearchController,
                hintText: AppString.searchWorkoutPlan,
                onChanged: (value) {
                  workoutVieModel.localSearchPlans();
                },
              ),
              const SizedBox(height: 14),
              if (workoutVieModel.isLoading) const ListTileShimmer(itemCount: 8),
              if (!workoutVieModel.isLoading && workoutVieModel.trainerWorkoutPlanData != null && workoutVieModel.trainerWorkoutPlanData!.trainerWorkoutPlans.isNotEmpty) ...[
                ListView.separated(
                  itemCount: workoutVieModel.trainerWorkoutPlanData!.trainerWorkoutPlans.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final model = workoutVieModel.trainerWorkoutPlanData!.trainerWorkoutPlans[index];
                    return ShadowContainer(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                      blurRadius: 1,
                      spreadRadius: 1,
                      child: ListTile(
                        dense: true,
                        titleAlignment: ListTileTitleAlignment.center,
                        contentPadding: EdgeInsets.zero,
                        title: textWidget(title: model.workoutPlanLevel, fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor),
                        subtitle: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 2),
                            textWidget(title: model.workoutPlanName, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (model.workoutPlanTotalDays.isNotEmpty) ...[
                                  TagWidget(title: "${model.workoutPlanTotalDays} ${AppString.days}"),
                                  const SizedBox(width: 8),
                                ],
                                if (model.workoutPlanGoal.isNotEmpty) TagWidget(title: model.workoutPlanGoal)
                              ],
                            ),
                          ],
                        ),
                        trailing: SizedBox(
                          width: 80,
                          height: 40,
                          child: SquareFilledButton(
                            onTap: () {
                              workoutVieModel.selectPlan(context: context, workoutPlanId: model.workoutPlanId, maxDays: model.workoutPlanDaysInAWeek);
                            },
                            color: AppColors.secondaryColor,
                            padding: EdgeInsets.zero,
                            borderRadius: 24,
                            title: AppString.select,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                ReferenceDataWidget(),
                const SizedBox(height: 20),
              ],
              if (!workoutVieModel.isLoading && workoutVieModel.trainerWorkoutPlanData != null && workoutVieModel.trainerWorkoutPlanData!.trainerWorkoutPlans.isEmpty)
                EmptyWidget(title: AppString.noDataFound)
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_report_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/add_more_bottomsheet.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/edit_delete_popup_menu.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/timer_body_widget.dart';
import 'package:strong_kiddo/view/widgets/app_search_bar.dart';

import '../../../utils/app_colors.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import '../../widgets/reference_data_widget.dart';
import 'add_own_exercise_screen.dart';
import 'my_workout_plan_screen.dart';

class SelectExerciseScreen extends StatefulWidget {
  final String? title;
  const SelectExerciseScreen({super.key, this.title});

  @override
  State<SelectExerciseScreen> createState() => _SelectExerciseScreenState();
}

class _SelectExerciseScreenState extends State<SelectExerciseScreen> {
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
    classesViewModel.refreshFilters();
    await classesViewModel.fetchExercise(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          // workoutTrackerViewModel.cancelTimer();
        },
        child: Scaffold(
          appBar: appBarWidget(
            context: context,
            elevation: 0,
            centerTitle: true,
            onPressed: () {
              Navigator.pop(context);
              // workoutTrackerViewModel.cancelTimer();
            },
            icon: Icons.arrow_back_ios_outlined,
            mainWidget: textWidget(
              title: AppString.selectExercise,
              fontSize: screenWidth(context) * .04,
              fontWeight: FontWeight.w600,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              AbsorbPointer(
                absorbing: workoutTrackerViewModel.isExerciseLoading,
                child: GestureDetector(
                  onTap: () {
                    navigateToScreen(context, const AddOwnExerciseScreen());
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 18, 0),
                    child: Icon(Icons.add, color: AppColors.primaryLightColor, size: 24),
                  ),
                ),
              ),
            ],
          ),
          body: workoutTrackerViewModel.isLoading
              ? const SelectExerciseScreenSkeleton()
              : Column(
                  children: [
                    if (workoutTrackerViewModel.startWorkoutLoading && workoutTrackerViewModel.checkoutTime.isEmpty)
                      const ShimmerContainer(
                        height: 70,
                        width: double.maxFinite,
                      ),
                    if (workoutTrackerViewModel.checkoutTime.isNotEmpty && !workoutTrackerViewModel.startWorkoutLoading)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: ShadowContainer(
                          child: ListTile(
                            leading: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  AppString.clockSvg,
                                  height: 20,
                                  colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                                ),
                                const SizedBox(width: 2),
                                textWidget(
                                  title: "${AppString.workoutTime} :",
                                  fontSize: screenWidth(context) * .03,
                                  fontWeight: FontWeight.w500,
                                )
                              ],
                            ),
                            dense: true,
                            title: TimerBody(
                              time: workoutTrackerViewModel.checkoutTime.split(':'),
                            ),
                            trailing: GestureDetector(
                              onTap: () => navigateToScreen(context, const MyReportScreen()),
                              child: GestureDetector(
                                onTap: () => workoutTrackerViewModel.checkoutWithOutside(context: context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(color: AppColors.secondaryColor, borderRadius: BorderRadius.circular(6)),
                                  child: textWidget(
                                    title: AppString.checkout,
                                    fontSize: screenWidth(context) * .03,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: workoutTrackerViewModel.exerciseScrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          children: [
                            ///Filters
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    workoutTrackerViewModel.refreshFilters();
                                    workoutTrackerViewModel.fetchExercise(context: context);
                                  },
                                  child: SvgPicture.asset(
                                    AppString.adjustmentSvg,
                                    height: 28,
                                    colorFilter: ColorFilter.mode(
                                      AppColors.instance.antiScaffoldColor,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: SizedBox(
                                    height: 40,
                                    child: ListView.builder(
                                      itemCount: workoutTrackerViewModel.selectExerciseFilters.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        final model = workoutTrackerViewModel.selectExerciseFilters[index];
                                        return AbsorbPointer(
                                          absorbing: workoutTrackerViewModel.isExerciseLoading,
                                          child: GestureDetector(
                                            onTap: () {
                                              workoutTrackerViewModel.onTapExerciseFilters(context, model);
                                            },
                                            child: Container(
                                              alignment: Alignment.center,
                                              padding: model.isSpecial ? const EdgeInsets.fromLTRB(16, 0, 8, 0) : const EdgeInsets.symmetric(horizontal: 16),
                                              margin: const EdgeInsets.only(right: 8),
                                              decoration: BoxDecoration(
                                                border: Border.all(color: model.isSelected ? AppColors.secondaryColor : Colors.grey.shade300),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  textWidget(
                                                    title: model.name,
                                                    fontSize: screenWidth(context) * .025,
                                                    fontWeight: FontWeight.w500,
                                                    color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                                                  ),
                                                  if (model.isSpecial) ...[
                                                    const SizedBox(width: 4),
                                                    Icon(
                                                      Icons.keyboard_arrow_down_rounded,
                                                      color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                                                    )
                                                  ],
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            ///Search Bar
                            AppSearchBar(
                              controller: workoutTrackerViewModel.searchController,
                              onChanged: (value) {
                                workoutTrackerViewModel.searchExercise(context);
                              },
                              hintText: AppString.searchAnyExercise,
                              onCancel: workoutTrackerViewModel.searchController.text.isNotEmpty
                                  ? () {
                                      workoutTrackerViewModel.cancelExercise(context);
                                    }
                                  : null,
                            ),
                            const SizedBox(height: 14),
                            if (workoutTrackerViewModel.isExerciseLoading && workoutTrackerViewModel.exerciseData == null && workoutTrackerViewModel.exercisesList.isEmpty) const ListTileShimmer(),

                            ///Exercise All List
                            if (workoutTrackerViewModel.exercisesList.isNotEmpty)
                              ListView.separated(
                                itemCount: workoutTrackerViewModel.exercisesList.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                separatorBuilder: (context, index) => const SizedBox(height: 14),
                                itemBuilder: (context, index) {
                                  final model = workoutTrackerViewModel.exercisesList[index];
                                  return ExerciseTile(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        barrierColor: AppColors.instance.shadowColor,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(16),
                                            topRight: Radius.circular(16),
                                          ),
                                        ),
                                        builder: (context) => AddMoreSetsBottomSheet(
                                          customerWorkoutExerciseId: model.customerWorkoutExerciseId,
                                          customerWorkoutId: model.customerWorkoutId,
                                          customerWorkoutExercise: model,
                                          isComingFromExercise: true,
                                        ),
                                        isScrollControlled: true,
                                        enableDrag: true,
                                      );
                                    },
                                    onFavoriote: () {
                                      setState(() {
                                        model.isFavorite = !model.isFavorite;
                                      });
                                      if (model.isFavorite) {
                                        workoutTrackerViewModel.addFavorites(context, model);
                                      } else {
                                        workoutTrackerViewModel.removeFavorites(context, model);
                                      }
                                    },
                                    subtitle: "${model.setType} ${AppString.set}",
                                    title: model.customerWorkoutExercise,
                                    subtitleTag: model.customerWorkoutExerciseBodyPart,
                                    imageUrl: model.thumbnail,
                                    isFavorite: model.isFavorite,
                                    isMyExercise: model.isMyExercise,
                                    isTrainer: model.isTrainer,
                                    icon: model.isMyExercise
                                        ? EditDeletePopupMenu(
                                            onEdit: () {
                                              navigateToScreen(context, AddOwnExerciseScreen(customerWorkoutExercise: model));
                                            },
                                            onDelete: () {
                                              showDeletePopUp(
                                                context: context,
                                                onConfirm: () {
                                                  Navigator.pop(context);
                                                  workoutTrackerViewModel.deleteMyCustomExercise(context, model);
                                                },
                                                onCancel: () {
                                                  Navigator.pop(context);
                                                },
                                                title: AppString.deleteExercise,
                                                subTitle: AppString.deleteExerciseMsg,
                                              );
                                            },
                                          )
                                        : null,
                                  );
                                },
                              ),
                            if (workoutTrackerViewModel.loadingMore) ...[
                              const SizedBox(height: 10),
                              Center(
                                child: CircularProgressIndicator(color: AppColors.primaryLightColor, strokeWidth: 1),
                              ),
                            ],
                            if (workoutTrackerViewModel.exercisesList.isEmpty) EmptyWidget(title: AppString.noExerciseMessage),
                            const SizedBox(height: 24),
                            const SizedBox(height: 16),
                            ReferenceDataWidget(),
                            const SizedBox(height: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class SelectExerciseScreenSkeleton extends StatelessWidget {
  const SelectExerciseScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.white,
            child: Container(
              width: screenWidth(context) * .8,
              height: 20,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          const SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.white,
            child: Container(
              width: screenWidth(context) * .8,
              height: 20,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          const SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.white,
            child: Container(
              width: screenWidth(context) * .2,
              height: 16,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          const SizedBox(height: 16),
          const ListTileShimmer(),
        ],
      ),
    );
  }
}

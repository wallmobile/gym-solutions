import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/no_workout_plan_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/add_more_bottomsheet.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/timer_body_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_plan_screen.dart';
import 'package:strong_kiddo/view/widgets/read_more_bottomsheet.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';

class MyWorkoutPlanScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const MyWorkoutPlanScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<MyWorkoutPlanScreen> createState() => _MyWorkoutPlanScreenState();
}

class _MyWorkoutPlanScreenState extends State<MyWorkoutPlanScreen> {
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
    await classesViewModel.fetchCustomerWorkoutDays(customerUserId: widget.customerUserId, context: context);
    await classesViewModel.fetchCustomerWorkoutExercise(context: context);
    // classesViewModel.getFirstCheckout();
  }

  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          // workoutViewModel.cancelTimer();
        },
        child: Scaffold(
          appBar: appBarWidget(
            context: context,
            elevation: 0,
            centerTitle: true,
            onPressed: () {
              Navigator.pop(context);
              // workoutViewModel.cancelTimer();
            },
            icon: Icons.arrow_back_ios_outlined,
            mainWidget: textWidget(title: AppString.myWorkoutPlan, fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
            actions: [
              if (workoutViewModel.newWorkoutPlan != null && workoutViewModel.newWorkoutPlan!.customerWorkoutData.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                  child: PopupMenuButton(
                    onSelected: (String result) {
                      if (result == 'changeWorkoutPlan') {
                        showDeletePopUp(
                          context: context,
                          onConfirm: () {
                            Navigator.pop(context);
                            navigateToScreen(context, const WorkoutPlanScreen());
                          },
                          title: AppString.changeWorkoutPlan,
                          subTitle: AppString.changePlanMsg,
                          icon: Icons.change_circle_outlined,
                          iconColor: AppColors.primaryLightColor,
                          onCancel: () {
                            Navigator.pop(context);
                          },
                        );
                      }
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem(
                        value: 'changeWorkoutPlan',
                        child: Text(AppString.changeWorkoutPlan, style: textStyle()),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          body: workoutViewModel.isLoading || workoutViewModel.newWorkoutPlan == null
              ? const MyWorkoutPlanSkeleton()
              : SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (workoutViewModel.newWorkoutPlan!.customerWorkoutData.isEmpty) ...[const NoWorkoutPlanWidget()],
                      if (workoutViewModel.newWorkoutPlan != null && workoutViewModel.newWorkoutPlan!.customerWorkoutData.isNotEmpty) ...[
                        if (workoutViewModel.startWorkoutLoading && workoutViewModel.checkoutTime.isEmpty) ...[
                          const ShimmerContainer(height: 70, width: double.maxFinite),
                          const SizedBox(height: 14),
                        ],
                        if (workoutViewModel.checkoutTime.isNotEmpty && !workoutViewModel.startWorkoutLoading) ...[
                          ShadowContainer(
                            child: ListTile(
                              leading: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(AppString.clockSvg, height: 20),
                                  const SizedBox(width: 2),
                                  textWidget(
                                    title: "${AppString.workoutTime} :",
                                    fontSize: screenWidth(context) * .03,
                                    fontWeight: FontWeight.w500,
                                  )
                                ],
                              ),
                              dense: true,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 2),
                              title: TimerBody(
                                time: workoutViewModel.checkoutTime.split(':'),
                              ),
                              trailing: GestureDetector(
                                onTap: () => workoutViewModel.checkoutWithOutside(context: context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(color: AppColors.secondaryColor, borderRadius: BorderRadius.circular(6)),
                                  child: textWidget(
                                    title: AppString.checkout,
                                    fontSize: screenWidth(context) * .03,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                        if (workoutViewModel.newWorkoutPlan!.notes.trim().isNotEmpty)
                          Row(
                            children: [
                              Text(
                                AppString.note,
                                style: textStyleWidget(screenWidth(context) * .025, AppColors.secondaryColor, FontWeight.w500),
                              ),
                              Expanded(
                                child: ReadMoreTextWidget(
                                  text: workoutViewModel.newWorkoutPlan?.notes ?? '',
                                  style: textStyleWidget(screenWidth(context) * .025, Colors.black87, FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(height: 8),
                        if (workoutViewModel.newWorkoutPlan != null && workoutViewModel.newWorkoutPlan!.customerWorkoutData.isNotEmpty)
                          SizedBox(
                            height: screenHeight(context) * .22,
                            child: ListView.builder(
                              itemCount: workoutViewModel.newWorkoutPlan!.customerWorkoutData.length,
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final model = workoutViewModel.newWorkoutPlan!.customerWorkoutData[index];
                                return AbsorbPointer(
                                  absorbing: workoutViewModel.isExerciseLoading,
                                  child: GestureDetector(
                                    onTap: () => workoutViewModel.onSelectionOfDay(context: context, customerWorkout: model),
                                    child: Container(
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.only(right: 14),
                                      constraints: BoxConstraints(minWidth: screenWidth(context) * .12),
                                      decoration: BoxDecoration(
                                        color: model.isSelected ? AppColors.secondaryColor : Theme.of(context).scaffoldBackgroundColor,
                                        borderRadius: BorderRadius.circular(28),
                                        border: Border.all(color: model.isSelected ? Colors.transparent : Colors.grey.shade200),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          textWidget(
                                            title: AppString.day,
                                            fontSize: screenWidth(context) * .03,
                                            fontWeight: FontWeight.w600,
                                            color: model.isSelected ? AppColors.whiteColor : AppColors.instance.antiScaffoldColor,
                                          ),
                                          const SizedBox(height: 4),
                                          textWidget(
                                            title: model.daysCount,
                                            fontSize: screenWidth(context) * .03,
                                            fontWeight: FontWeight.w600,
                                            color: model.isSelected ? AppColors.whiteColor : AppColors.instance.antiScaffoldColor,
                                          ),
                                          const SizedBox(height: 4),
                                          if (model.isSelected)
                                            RotatedBox(
                                              quarterTurns: 1,
                                              child: SvgPicture.asset(
                                                AppString.forward,
                                                colorFilter: ColorFilter.mode(model.isSelected ? AppColors.whiteColor : AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        const SizedBox(height: 16),
                        Builder(builder: (context) {
                          final model = workoutViewModel.newWorkoutPlan?.customerWorkoutData.where((element) => element.isSelected);
                          return model == null || model.isEmpty
                              ? Container()
                              : Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text(
                                        "${AppString.day} ${model.first.daysCount}\t:\t",
                                        style: textStyleWidget(screenWidth(context) * .03, Colors.black87, FontWeight.w600),
                                      ),
                                      Expanded(child: ReadMoreTextWidget(text: model.first.customerWorkoutNames, style: textStyleWidget(screenWidth(context) * .025, Colors.black87, FontWeight.w500)))
                                    ],
                                  ),
                                );
                        }),
                        Builder(builder: (context) {
                          final model = workoutViewModel.newWorkoutPlan?.customerWorkoutData.where((element) => element.isSelected);
                          return model == null || model.isEmpty || model.first.dayNotes.trim().isEmpty
                              ? Container()
                              : Column(
                                  children: [
                                    SizedBox(height: 8),
                                    ShadowContainer(
                                      blurRadius: .1,
                                      spreadRadius: .1,
                                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Row(
                                          children: [
                                            Text(
                                              "${AppString.day} ${AppString.note.replaceAll(":", "")}: \t",
                                              style: textStyleWidget(screenWidth(context) * .025, AppColors.primaryLightColor, FontWeight.w600),
                                            ),
                                            Expanded(
                                              child: ReadMoreTextWidget(text: model.first.dayNotes, style: textStyleWidget(screenWidth(context) * .025, Colors.black87, FontWeight.w500)),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                  ],
                                );
                        }),
                        const SizedBox(height: 10),
                        if (workoutViewModel.isExerciseLoading)
                          const ListTileShimmer(itemCount: 8)
                        else if (workoutViewModel.customerWorkoutExerciseData != null && workoutViewModel.customerWorkoutExerciseData!.customerWorkoutExercise.isNotEmpty)
                          ListView.separated(
                            itemCount: workoutViewModel.customerWorkoutExerciseData!.customerWorkoutExercise.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            separatorBuilder: (context, index) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final model = workoutViewModel.customerWorkoutExerciseData!.customerWorkoutExercise[index];
                              return PushUpTile(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    barrierColor: AppColors.instance.shadowColor,
                                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
                                    builder: (context) => AddMoreSetsBottomSheet(
                                      customerWorkoutExerciseId: model.customerWorkoutExerciseId,
                                      customerWorkoutId: model.customerWorkoutId,
                                      customerWorkoutExercise: model,
                                    ),
                                    isScrollControlled: true,
                                    enableDrag: true,
                                  );
                                },
                                imageUrl: model.thumbnail,
                                subtitle: "${model.noOfSets} Set",
                                title: model.customerWorkoutExercise,
                                subtitleTag: model.customerWorkoutExerciseBodyPart,
                              );
                            },
                          )
                        else if (workoutViewModel.customerWorkoutExerciseData == null || !workoutViewModel.isExerciseLoading && workoutViewModel.customerWorkoutExerciseData!.customerWorkoutExercise.isEmpty)
                          EmptyWidget(title: AppString.noWorkoutPlanMessage)
                      ],
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class MyWorkoutPlanSkeleton extends StatelessWidget {
  const MyWorkoutPlanSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
            child: Container(
              width: screenWidth(context) * .8,
              height: 20,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [1, 2, 3, 4, 5].map((e) {
              return Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: AppColors.whiteColor,
                child: Container(
                  height: screenHeight(context) * .2,
                  width: screenWidth(context) * .13,
                  margin: const EdgeInsets.only(right: 14),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), color: Colors.grey.shade300),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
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

class ListTileShimmer extends StatelessWidget {
  final int? itemCount;

  const ListTileShimmer({super.key, this.itemCount});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount ?? 14,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        return ListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          leading: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
            child: Container(
              width: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
              ),
            ),
          ),
          title: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              height: 20,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          subtitle: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
            child: Container(
              height: 20,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          trailing: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(color: Colors.grey.shade300, shape: BoxShape.circle),
            ),
          ),
        );
      },
    );
  }
}

class ShimmerContainer extends StatelessWidget {
  final double? height;
  final double? width;

  const ShimmerContainer({super.key, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: AppColors.whiteColor,
      child: Container(
        width: width ?? screenWidth(context) * .8,
        height: height ?? 20,
        decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}

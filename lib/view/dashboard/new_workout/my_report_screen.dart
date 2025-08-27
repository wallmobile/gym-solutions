import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/title_subtitle_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_tracker_screen.dart';
import 'package:strong_kiddo/view/dashboard/offers/offer_listing_widget.dart';
import 'package:strong_kiddo/view/widgets/banners_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/new_workout/workout_view_model.dart';

import 'widgets/square_filled_button.dart';

class MyReportScreen extends StatefulWidget {
  final bool comingFromCheckout;
  final bool comingFromInsight;
  const MyReportScreen({super.key, this.comingFromCheckout = true, this.comingFromInsight = false});

  @override
  State<MyReportScreen> createState() => _MyReportScreenState();
}

class _MyReportScreenState extends State<MyReportScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final workoutModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    Future.wait([
      workoutModel.checkOutDetails(context: context),
      workoutModel.getCheckoutBanners(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: PopScope(
        canPop: false,
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Color(0xFFF5F5F5),
            body: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.secondaryColor, AppColors.secondaryColor, AppColors.whiteColor],
                    ),
                  ),
                  child: Image.asset(AppString.decorationPng),
                ),
                Column(
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: GestureDetector(
                        onTap: () {
                          final c = workoutTrackerViewModel.customerUserId;
                          final t = workoutTrackerViewModel.trainerId;
                          if (widget.comingFromInsight) {
                            navigateToPreviousScreen(context);
                          } else {
                            navigatePopUntilScreen(
                              context,
                              WorkoutTrackerScreen(
                                customerUserId: c,
                                trainerId: t,
                                trackerDate: workoutTrackerViewModel.trackerSelectedDate,
                                commingFromReport: true,
                              ),
                            );
                          }

                          workoutTrackerViewModel.markCheckout(context);
                        },
                        child: const Icon(Icons.arrow_back_ios_outlined, color: AppColors.whiteColor, size: 24),
                      ),
                    ),
                    if (workoutTrackerViewModel.isDetailsLoading) const Expanded(child: MyReportShimmer()),
                    if (!workoutTrackerViewModel.isDetailsLoading && workoutTrackerViewModel.checkoutDetails == null) const EmptyWidget(title: "Something went wrong please try in sometime"),
                    if (!workoutTrackerViewModel.isDetailsLoading && workoutTrackerViewModel.checkoutDetails != null)
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              const SizedBox(height: 64),
                              if (widget.comingFromInsight) ...[
                                textWidget(
                                  title: AppString.greatJob2,
                                  fontSize: screenWidth(context) * .04,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.whiteColor,
                                ),
                                const SizedBox(height: 10),
                                textWidget(
                                  title: AppString.keepUpAmazingWork,
                                  fontSize: screenWidth(context) * .03,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.whiteColor,
                                ),
                              ],
                              if (!widget.comingFromInsight) ...[
                                textWidget(
                                  title: AppString.goodWorkChamp,
                                  fontSize: screenWidth(context) * .04,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.whiteColor,
                                ),
                                const SizedBox(height: 10),
                                textWidget(
                                  title: AppString.reportMessage,
                                  fontSize: screenWidth(context) * .03,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.whiteColor,
                                ),
                              ],
                              const SizedBox(height: 24),
                              SizedBox(
                                width: double.maxFinite,
                                child: ShadowContainer(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.check_circle, color: AppColors.instance.antiScaffoldColor),
                                          const SizedBox(width: 2),
                                          textWidget(title: AppString.greatJob, fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w600)
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          TitleSubtitle(
                                            title: widget.comingFromCheckout
                                                ? "${workoutTrackerViewModel.totalCalories.toStringAsFixed(0)} ${AppString.cal}"
                                                : "${workoutTrackerViewModel.checkoutDetails?.totalCal} ${AppString.cal}",
                                            subtitle: AppString.burntApprox,
                                            titleColor: AppColors.secondaryColor,
                                            titleSize: 0.03,
                                          ),
                                          TitleSubtitle(
                                            title: workoutTrackerViewModel.checkoutDetails!.intensity.isNotEmpty ? workoutTrackerViewModel.checkoutDetails!.intensity : "High",
                                            subtitle: AppString.intensity,
                                            titleColor: Colors.deepOrangeAccent,
                                            titleSize: 0.03,
                                          ),
                                          TitleSubtitle(
                                            title: workoutTrackerViewModel.checkoutDetails?.totalTime ?? "00",
                                            subtitle: AppString.spentToday,
                                            titleColor: AppColors.instance.textColor,
                                            titleSize: 0.03,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      const Divider(height: 10),
                                      if (workoutTrackerViewModel.checkoutDetails!.exercise.isNotEmpty)
                                        ListView.builder(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          itemCount: workoutTrackerViewModel.checkoutDetails!.exercise.length,
                                          itemBuilder: (context, index) {
                                            final model = workoutTrackerViewModel.checkoutDetails!.exercise[index];
                                            return ListTile(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                                              dense: true,
                                              title: textWidget(title: model.exerciseName, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w600),
                                              subtitle: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  if (workoutTrackerViewModel.checkoutDetails != null && model.bodyPartName.isNotEmpty)
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                                                      decoration: BoxDecoration(color: AppColors.instance.shadowColor, borderRadius: BorderRadius.circular(2)),
                                                      child: textWidget(
                                                          title: model.bodyPartName, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w500, color: AppColors.instance.textColor),
                                                    ),
                                                  const SizedBox(width: 6),
                                                  textWidget(title: model.bestSet, fontSize: screenWidth(context) * 0.02, fontWeight: FontWeight.w400)
                                                ],
                                              ),
                                              // trailing: const Icon(Icons.more_vert_rounded, size: 24, color: Colors.black87),
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              /*   const SizedBox(height: 24),
                               SquareFilledButton(
                                onTap: () {
                                  workoutTrackerViewModel.shareScreenShot(
                                    context: context,
                                    intensity: workoutTrackerViewModel.checkoutDetails!.intensity.isNotEmpty ? workoutTrackerViewModel.checkoutDetails!.intensity : "High",
                                    totalCal: workoutTrackerViewModel.checkoutDetails?.totalCal ?? '',
                                    totalTime: workoutTrackerViewModel.checkoutDetails?.totalTime ?? "00",
                                    exercise: workoutTrackerViewModel.checkoutDetails?.exercise ?? [],
                                  );
                                },
                                borderRadius: 24,
                                title: AppString.shareFriends,
                              ),
                            const SizedBox(height: 10),
                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  surfaceTintColor:AppColors.blueColor,
                                  overlayColor:AppColors.blueColor,
                                ),
                                child: Text(
                                  AppString.goToWorkoutAnalysis,
                                  style: textStyleWidget(screenWidth(context) * .025,AppColors.blueColor, FontWeight.w500).copyWith(
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),*/
                              const SizedBox(height: 24),
                              if (workoutTrackerViewModel.checkoutDetails != null)
                                SizedBox(
                                  width: double.maxFinite,
                                  child: ShadowContainer(
                                    padding: const EdgeInsets.all(8),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ShadowContainer(
                                            child: Container(
                                                margin: const EdgeInsets.all(8),
                                                child: Image.asset(
                                                  AppString.lightBulb,
                                                  height: 30,
                                                ))),
                                        const SizedBox(width: 10),
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            textWidget(
                                              title: AppString.friendlyReminder,
                                              fontSize: screenWidth(context) * 0.03,
                                              fontWeight: FontWeight.w600,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              workoutTrackerViewModel.checkoutDetails!.rules.isNotEmpty ? workoutTrackerViewModel.checkoutDetails!.ruleMessage : AppString.skipMessage,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 10,
                                              softWrap: true,
                                              style: textStyleWidget(screenWidth(context) * 0.025, AppColors.instance.textColor, FontWeight.w400).copyWith(
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 24),
                              OfferListingWidget(
                                assignedCoupons: workoutTrackerViewModel.offerContent,
                                customerUserId: workoutTrackerViewModel.customerUserId,
                                trainerId: workoutTrackerViewModel.trainerId,
                                callCDSApi: '',// TODO : - call cds api needed
                              ),
                              const SizedBox(height: 24),
                              BannersWidget(content: workoutTrackerViewModel.checkoutAdvertisementContent, padding: EdgeInsets.zero),
                            ],
                          ),
                        ),
                      ),
                  ],
                )
              ],
            ),
            bottomNavigationBar: Container(
              height: 44,
              width: screenWidth(context) * .7,
              margin: const EdgeInsets.fromLTRB(40, 10, 40, 20),
              child: SquareFilledButton(
                onTap: () {
                  final c = workoutTrackerViewModel.customerUserId;
                  final t = workoutTrackerViewModel.trainerId;
                  if (widget.comingFromInsight) {
                    navigateToPreviousScreen(context);
                  } else {
                    navigatePopUntilScreen(
                      context,
                      WorkoutTrackerScreen(
                        customerUserId: c,
                        trainerId: t,
                        trackerDate: workoutTrackerViewModel.trackerSelectedDate,
                        commingFromReport: true,
                      ),
                    );
                  }
                  workoutTrackerViewModel.markCheckout(context);
                },
                title: AppString.backToWorkout,
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyReportShimmer extends StatelessWidget {
  const MyReportShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 64),
          ShimmerContainer(height: 14, width: screenWidth(context) * .7),
          const SizedBox(height: 12),
          ShimmerContainer(height: 10, width: screenWidth(context) * .5),
          const SizedBox(height: 24),
          const SizedBox(
            width: double.maxFinite,
            child: ShadowContainer(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ShimmerContainer(height: 10),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShimmerContainer(
                            height: 16,
                          ),
                          SizedBox(height: 8),
                          ShimmerContainer(
                            height: 10,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    dense: true,
                    title: ShimmerContainer(height: 14),
                    subtitle: ShimmerContainer(height: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const SizedBox(height: 4),
            itemCount: 3,
            itemBuilder: (context, index) {
              return ShimmerContainer(
                height: screenWidth(context) * .3,
                width: screenWidth(context) * .8,
              );
            },
          ),
        ],
      ),
    );
  }
}

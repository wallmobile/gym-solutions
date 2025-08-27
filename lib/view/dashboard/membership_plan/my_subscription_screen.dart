import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/dashboard/pt/personal_training_session_screen.dart';
import 'package:strong_kiddo/view/dashboard/pt/pt_plan_details_screen.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';

import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';

class MySubscriptionScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  const MySubscriptionScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<MySubscriptionScreen> createState() => _MySubscriptionScreenState();
}

class _MySubscriptionScreenState extends State<MySubscriptionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    homeScreenViewModel.initIds(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    await homeScreenViewModel.customerSubscriptions(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
          centerTitle: true,
          mainWidget: Text(
            AppString.mySubscriptions,
            style: textStyle(fontWeight: FontWeight.w600, fontSize: screenWidth(context) * .043),
          ),
        ),
        body: Column(
          children: [
            Visibility(
              visible: homeScreenViewModel.loading,
              replacement: SizedBox.shrink(),
              child: Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: ListTileShimmer(),
                ),
              ),
            ),
            Visibility(
              visible: homeScreenViewModel.customerSubscriptionsList.isEmpty && !homeScreenViewModel.loading,
              replacement: SizedBox.shrink(),
              child: EmptyWidget(
                title: AppString.noDataFound,
              ),
            ),
            Visibility(
              visible: homeScreenViewModel.customerSubscriptionsList.isNotEmpty && !homeScreenViewModel.loading,
              child: Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  padding: EdgeInsets.all(16),
                  itemCount: homeScreenViewModel.customerSubscriptionsList.length,
                  itemBuilder: (context, index) {
                    final model = homeScreenViewModel.customerSubscriptionsList[index];
                    return GestureDetector(
                      onTap: () {
                        if (model.status == "EX") return;
                        if (model.trainerName.isNotEmpty) {
                          navigateToScreen(
                            context,
                            PersonalTrainingSessionScreen(
                              customerUserId: widget.customerUserId,
                              trainerId: widget.trainerId,
                              membershipPlan: model,
                            ),
                          );
                        } else {
                          navigateToScreen(context, PtPlanDetailsScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, membershipPlan: model));
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.instance.shadowColor, width: 1, strokeAlign: .2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  model.membershipPlanName,
                                  style: textStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                                SizedBox(
                                  height: 28,
                                  width: screenWidth(context) * .2,
                                  child: SquareFilledButton(
                                    onTap: () {
                                      if (model.status == "EX") return;
                                      if (model.trainerName.isNotEmpty) {
                                        navigateToScreen(
                                          context,
                                          PersonalTrainingSessionScreen(
                                            customerUserId: widget.customerUserId,
                                            trainerId: widget.trainerId,
                                            membershipPlan: model,
                                          ),
                                        );
                                      } else {
                                        navigateToScreen(context, PtPlanDetailsScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, membershipPlan: model));
                                      }
                                    },
                                    color: model.displayColor,
                                    borderRadius: 20,
                                    padding: EdgeInsets.zero,
                                    title: model.displayStatus,
                                  ),
                                )
                              ],
                            ),
                            Text(
                              model.totalPriceWithUnit,
                              style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w700),
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TagWidget(
                                      title: "${model.startDate}-${model.endDate}",
                                      backgroundColor: AppColors.primaryLightColor.withValues(alpha:.1),
                                      textColor: AppColors.primaryLightColor,
                                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                    ),
                                    if (model.trainerName.isNotEmpty) ...[
                                      SizedBox(height: 8),
                                      Text(
                                        AppString.trainer,
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      SizedBox(height: 8),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          roundCircleProfileWidget(imageUrl: model.trainerProfilePic, width: 30, height: 30),
                                          SizedBox(width: 8),
                                          Flexible(
                                            child: Text(
                                              model.trainerName,
                                              style: textStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {
                                    navigateToScreen(context, PtPlanDetailsScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, membershipPlan: model));
                                  },
                                  child: Text(
                                    AppString.paymentDetails,
                                    style: textStyle(color: AppColors.primaryLightColor, fontWeight: FontWeight.w600).copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

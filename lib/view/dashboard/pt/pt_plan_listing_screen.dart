import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/pt/personal_training_session_screen.dart';
import 'package:strong_kiddo/view/dashboard/pt/pt_details_screen.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/tag_widget.dart';
import '../new_workout/widgets/empty_widget.dart';
import '../new_workout/widgets/layout_widget.dart';
import '../new_workout/widgets/square_filled_button.dart';

class PtPlanListingScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  const PtPlanListingScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<PtPlanListingScreen> createState() => _PtPlanListingScreenState();
}

class _PtPlanListingScreenState extends State<PtPlanListingScreen> {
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
    await homeScreenViewModel.homePtCustomerPtSessions(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Text(
            AppString.personalTraining,
            style: textStyle(fontWeight: FontWeight.w600, fontSize: screenWidth(context) * .043),
          ),
        ),
        body: homeScreenViewModel.isSingleLoading
            ? Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: ListTileShimmer(),
                ),
              )
            : Column(
                children: [
                  if (homeScreenViewModel.homePTCustomerSubscriptionList.length > 1) ...[
                    ListView.separated(
                      separatorBuilder: (context, index) => SizedBox(height: 14),
                      itemCount: homeScreenViewModel.homePTCustomerSubscriptionList.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        final model = homeScreenViewModel.homePTCustomerSubscriptionList[index];
                        return GestureDetector(
                          onTap: () {
                            navigateToScreen(
                              context,
                              PersonalTrainingSessionScreen(
                                customerUserId: widget.customerUserId,
                                trainerId: widget.trainerId,
                                membershipPlan: model,
                              ),
                            );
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
                                        onTap: () {},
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
                                      onTap: () {},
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
                  ] else ...[
                    Builder(builder: (context) {
                      if (homeScreenViewModel.homePTCustomerSubscriptionList.isEmpty) {
                        return EmptyWidget(title: AppString.noDataFound);
                      } else {
                        final plan = homeScreenViewModel.homePTCustomerSubscriptionList.first;
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: PtDetailsScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, membershipPlan: plan),
                        );
                      }
                    }),
                  ]
                ],
              ),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/single_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/app_search_bar.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../new_workout/my_workout_plan_screen.dart';
import 'half_border_container.dart';

class MembershipPlanScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  final bool isCustomerPlans;

  const MembershipPlanScreen({super.key, required this.customerUserId, required this.trainerId, required this.isCustomerPlans});

  @override
  State<MembershipPlanScreen> createState() => _MembershipPlanScreenState();
}

class _MembershipPlanScreenState extends State<MembershipPlanScreen> {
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
    await homeScreenViewModel.fetchMembershipPlansDetails(customerUserId: widget.customerUserId, trainerId: widget.trainerId, isCustomerPlans: widget.isCustomerPlans, context: context);
    homeScreenViewModel.searchMemberShipControler.clear();
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.membershipPlan, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: homeScreenViewModel.loading
            ? const MemberShipPlanShimmer()
            : SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: homeScreenViewModel.membershipPlansModel == null
              ? EmptyWidget(title: AppString.noDataFound)
              : Column(
            children: [
              const SizedBox(height: 20),
              AppSearchBar(
                controller: homeScreenViewModel.searchMemberShipControler,
                onChanged: (p0) {
                  homeScreenViewModel.searchMemberShip();
                },
                hintText: AppString.searchMembershipPlan,
              ),
              const SizedBox(height: 16),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(text: AppString.choose, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                      TextSpan(
                          text: "${AppString.membershipPlan.nameCase} ".toLowerCase(), style: textStyleWidget(screenWidth(context) * .04, AppColors.primaryLightColor, FontWeight.w600)),
                      TextSpan(text: AppString.suitsMost, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              if (homeScreenViewModel.membershipPlansModel!.bannerImg.isNotEmpty)
                ImageTile(
                  image: homeScreenViewModel.membershipPlansModel!.bannerImg,
                  height: screenWidth(context) * .5,
                  width: screenWidth(context),
                  fit: BoxFit.fitWidth,
                ),
              const SizedBox(height: 16),
              if (!homeScreenViewModel.isSingleLoading && homeScreenViewModel.membershipPlansModel!.membershipPlans.isEmpty) EmptyWidget(title: AppString.noDataFound),
              if (homeScreenViewModel.isSingleLoading) ListTileShimmer(itemCount: 7),
              if (homeScreenViewModel.membershipPlansModel != null && !homeScreenViewModel.isSingleLoading)
                ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: homeScreenViewModel.membershipPlansModel!.membershipPlans.length,
                  itemBuilder: (context, index) {
                    final model = homeScreenViewModel.membershipPlansModel!.membershipPlans[index];
                    return HalfBorderContainer(
                      onTap: () {
                        navigateToScreen(context, SinglePlanScreen(membershipPlan: model, isPaymentEnabled: homeScreenViewModel.membershipPlansModel!.isPaymentEnabled));
                        /*if (homeScreenViewModel.membershipPlansModel!.isPaymentEnabled == "1") {

                        } else {
                          Utils().toastMessage(message: "Contact your Fitness Center for more info on online payments.", backgroundColor: AppColors.redCherry);
                        }*/
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(model.currencyUnicode, style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w700)),
                              const SizedBox(width: 6),
                              Text(model.planPrice, style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w700)),
                              const Spacer(),
                              //MARK: - Rakesh - Razorpay disabled for ios
                              homeScreenViewModel.membershipPlansModel!.isPaymentEnabled == "1" ?
                              SizedBox(
                                width: screenWidth(context) * .25,
                                child: SquareFilledButton(
                                  onTap: () {
                                    if (homeScreenViewModel.membershipPlansModel!.isPaymentEnabled == "1") {
                                      navigateToScreen(context, SinglePlanScreen(membershipPlan: model, isPaymentEnabled: homeScreenViewModel.membershipPlansModel!.isPaymentEnabled));
                                    } else {
                                      Utils().toastMessage(message: "Contact your Fitness Center for more info on online payments.", backgroundColor: AppColors.redCherry);
                                    }
                                  },
                                  borderRadius: 24,
                                  color: homeScreenViewModel.membershipPlansModel!.isPaymentEnabled == "1" ? AppColors.primaryLightColor : Colors.grey,
                                  padding: EdgeInsets.symmetric(vertical: 6),
                                  title: homeScreenViewModel.membershipPlansModel!.isPaymentEnabled == "1" ? AppString.buyNow : "",
                                ),
                              ) :
                              SizedBox(),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                            decoration: BoxDecoration(color: AppColors.instance.shadowColor.withValues(alpha:.07), borderRadius: BorderRadius.circular(2)),
                            child: Text(
                              "${model.planPeriodUnits} ${model.planPeriodLength} ",
                              style: textStyle(
                                fontSize: screenWidth(context) * 0.02,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(model.planName, style: textStyle(fontSize: screenWidth(context) * .026, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    );
                  },
                )
            ],
          ),
        ),
      ),
    );
  }
}

class MemberShipPlanShimmer extends StatelessWidget {
  const MemberShipPlanShimmer({super.key});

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
              width: screenWidth(context),
              height: screenHeight(context) * .5,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
            ),
          ),
          const SizedBox(height: 16),
          const ListTileShimmer(itemCount: 8),
        ],
      ),
    );
  }
}
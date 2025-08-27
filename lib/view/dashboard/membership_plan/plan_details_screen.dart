import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/title_subtitle_widget.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../../model/dashboard/my_profile/membership_plans_model.dart';
/*import '../../../service/razor_pay_payment_service.dart';*/
import '../../../utils/app_colors.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../new_workout/widgets/empty_widget.dart';
import '../new_workout/widgets/layout_widget.dart';
import 'membership_plan_screen.dart';

class PlanDetailsScreen extends StatefulWidget {
  final MembershipPlan membershipPlan;

  const PlanDetailsScreen({super.key, required this.membershipPlan});

  @override
  State<PlanDetailsScreen> createState() => _PlanDetailsScreenState();
}

class _PlanDetailsScreenState extends State<PlanDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    //RazorPayPaymentService.service.initService();
    homeScreenViewModel.clearCoupon();
    await homeScreenViewModel.subscriptionOrderSummary(membershipPlanId: widget.membershipPlan.membershipPlanId, context: context);
  }

  @override
  void dispose() {
    //RazorPayPaymentService.service.clearService();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          centerTitle: true,
          mainWidget: textWidget(title: AppString.planDetails, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          icon: Icons.arrow_back_ios_rounded,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Builder(builder: (context) {
            if (homeScreenViewModel.singleMembershipPlan == null && !homeScreenViewModel.loading) {
              return EmptyWidget(title: AppString.noDataFound);
            }
            final membershipPlan = homeScreenViewModel.singleMembershipPlan!;
            return Column(
              children: [
                if (homeScreenViewModel.loading) Expanded(child: MemberShipPlanShimmer()),
                if (!homeScreenViewModel.loading)
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.instance.shadowColor),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TitleSubtitle(
                                  title: AppString.planName.toUpperCase(),
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  subTitleFontWeight: FontWeight.w600,
                                  titleColor: Colors.grey,
                                  subTitleSize: .03,
                                  subtitle: membershipPlan.planName,
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    TitleSubtitle(
                                      title: AppString.startDate.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subTitleSize: .03,
                                      subtitle: DateFormat('d MMM y').format(homeScreenViewModel.startDate),
                                    ),
                                    const SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () {
                                        homeScreenViewModel.editStartDate(context);
                                      },
                                      child: Icon(
                                        Icons.edit,
                                        size: 20,
                                        color: AppColors.primaryLightColor,
                                      ),
                                    ),
                                    const Spacer(),
                                    TitleSubtitle(
                                      title: AppString.trainer.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subTitleSize: .03,
                                      subtitle: membershipPlan.trainerName.isNotEmpty ? membershipPlan.trainerName : ' -',
                                    ),
                                    const Spacer(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            AppString.billingDetails,
                            style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.instance.shadowColor),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TitleSubtitle(
                                      title: AppString.planPrice.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subtitle: membershipPlan.planPriceWithUnit,
                                      subTitleSize: .03,
                                    ),
                                    TitleSubtitle(
                                      title: AppString.gstAmount.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subTitleSize: .03,
                                      subtitle: membershipPlan.formattedGSTAmount,
                                    ),
                                    TitleSubtitle(
                                      title: AppString.discount.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subTitleSize: .03,
                                      subTitleColor: Colors.green,
                                      subtitle: membershipPlan.discountWithUnit,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    TitleSubtitle(
                                      title: AppString.billingDate.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subTitleSize: .03,
                                      subtitle: DateFormat('d MMM y').format(DateTime.now()),
                                    ),
                                    const Spacer(),
                                    TitleSubtitle(
                                      title: AppString.totalPayablePrice.toUpperCase(),
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      subTitleFontWeight: FontWeight.w600,
                                      titleColor: Colors.grey,
                                      subTitleSize: .03,
                                      subtitle: membershipPlan.payablePrice,
                                    ),
                                    const Spacer(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (homeScreenViewModel.loading) ShimmerContainer(height: 52, width: double.maxFinite),
                if (homeScreenViewModel.coupleCodeApplied && !homeScreenViewModel.loading)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(border: Border.all(color: AppColors.instance.shadowColor), borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: [
                        SvgPicture.asset(AppString.couponSvg, height: 26),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            membershipPlan.couponText,
                            style: textStyle(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () {
                            homeScreenViewModel.removeCoupon();
                            homeScreenViewModel.subscriptionOrderSummary(membershipPlanId: membershipPlan.membershipPlanId, context: context);
                          },
                          child: Text(
                            'remove',
                            style: textStyle(color: AppColors.redCherry),
                          ),
                        )
                      ],
                    ),
                  ),
                if (membershipPlan.isPaymentEnabled != "0") ...[
                  if (!homeScreenViewModel.coupleCodeApplied && !homeScreenViewModel.loading)
                    Row(
                      children: [
                        Expanded(
                          child: TextfieldWithUnit(
                            controller: homeScreenViewModel.couponController,
                            title: '',
                            keyboardType: TextInputType.text,
                            onlyNumbersAllowed: false,
                            contentPadding: EdgeInsets.symmetric(vertical: 10),
                            padding: EdgeInsets.zero,
                            prefix: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
                              child: SvgPicture.asset(AppString.couponSvg, height: 10),
                            ),
                            showTitle: false,
                            hintText: AppString.enterCouponCode,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 100,
                          child: SquareFilledButton(
                            onTap: () {
                              if (homeScreenViewModel.couponController.text.isNotEmpty) {
                                homeScreenViewModel.setCoupleCodeApplied(true);
                                homeScreenViewModel.subscriptionOrderSummary(membershipPlanId: membershipPlan.membershipPlanId, context: context);
                              } else {
                                Utils().showErrorMessage(context, AppString.warning, AppString.enterCouponCode);
                              }
                            },
                            borderRadius: 24,
                            title: AppString.apply,
                          ),
                        )
                      ],
                    ),
                  const SizedBox(height: 16),
                  SquareFilledButton(
                    onTap: () {
                      homeScreenViewModel.addSubscription(context: context);
                    },
                    borderRadius: 24,
                    title: AppString.makePayment,
                  ),
                ] else ...[
                  SquareFilledButton(
                    onTap: () {
                      Utils().toastMessage(message: "Contact your Fitness Center for more info on online payments.", backgroundColor: AppColors.redCherry);
                    },
                    borderRadius: 24,
                    color: Colors.grey,
                    textColor: Colors.black,
                    title: "Payment Disabled",
                  ),
                ]
              ],
            );
          }),
        ),
      ),
    );
  }
}

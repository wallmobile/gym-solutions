import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';

import '../../../model/dashboard/my_profile/membership_plans_model.dart';
/*import '../../../service/razor_pay_payment_service.dart';*/
import '../../../utils/app_string.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';

class PtPlanDetailsScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  final MembershipPlan membershipPlan;
  const PtPlanDetailsScreen({super.key, required this.customerUserId, required this.trainerId, required this.membershipPlan});

  @override
  State<PtPlanDetailsScreen> createState() => _PtPlanDetailsScreenState();
}

class _PtPlanDetailsScreenState extends State<PtPlanDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    homeScreenViewModel.initIds(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    //RazorPayPaymentService.service.initService();
    await homeScreenViewModel.ptSubscriptionOrderSummary(membershipPlan: widget.membershipPlan, context: context);
  }

  @override
  void dispose() {
    //RazorPayPaymentService.service.clearService();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.watch<HomeScreenViewModel>();
    return Scaffold(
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
      body: homeViewModel.loading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Builder(builder: (context) {
                if (homeViewModel.singleMembershipPlan == null) {
                  return EmptyWidget(title: AppString.noDataFound);
                } else {
                  final plan = homeViewModel.singleMembershipPlan!;
                  return Column(
                    children: [
                      Text(
                        plan.planName,
                        style: textStyle(fontWeight: FontWeight.w500),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                        margin: EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.instance.shadowColor),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.planPrice.toUpperCase(),
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        plan.planPriceWithUnit,
                                        style: textStyle(fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.totalPayablePrice.toUpperCase(),
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        plan.payablePriceWithUnit,
                                        style: textStyle(fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.paidAmount.toUpperCase(),
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        plan.paidAmount,
                                        style: textStyle(fontWeight: FontWeight.w600, color: AppColors.greenColor),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.balanceAmount.toUpperCase(),
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        plan.balanceAmount,
                                        style: textStyle(fontWeight: FontWeight.w600, color: AppColors.orangeColor),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.startDate.toUpperCase(),
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        widget.membershipPlan.startDate,
                                        style: textStyle(fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                                if (widget.membershipPlan.trainerName.isNotEmpty)
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          AppString.trainer.toUpperCase(),
                                          style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            roundCircleProfileWidget(imageUrl: widget.membershipPlan.trainerProfilePic, width: 24, height: 24),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                widget.membershipPlan.trainerName,
                                                style: textStyle(fontWeight: FontWeight.w600),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 16),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppString.installment,
                          style: textStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      ListView.builder(
                        itemCount: plan.installments.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final installment = plan.installments[index];
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                            margin: EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppColors.instance.shadowColor),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "${AppString.installment.toUpperCase()} ${index + 1}",
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "${installment.currencyUnicode} ${installment.installmentPrice}",
                                        style: textStyle(fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                                if (installment.paymentDate.isNotEmpty)
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          AppString.date.toUpperCase(),
                                          style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          installment.paymentDate,
                                          style: textStyle(fontWeight: FontWeight.w600),
                                        ),
                                        const SizedBox(height: 6),
                                      ],
                                    ),
                                  ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.status.toUpperCase(),
                                        style: textStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        installment.status.$1,
                                        style: textStyle(fontWeight: FontWeight.w600, color: installment.status.$2),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  );
                }
              }),
            ), /*
      bottomNavigationBar: !homeViewModel.loading &&
              homeViewModel.singleMembershipPlan != null &&
              homeViewModel.singleMembershipPlan!.installments.isNotEmpty &&
              homeViewModel.singleMembershipPlan!.installments.last.paymentStatus == "PD"
          ? Container(
              height: 48,
              margin: EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: SquareFilledButton(
                onTap: () {
                  homeViewModel.addSubscription(context: context);
                },
                borderRadius: 24,
                title: AppString.makePayment,
              ),
            )
          : SizedBox.shrink(),*/
    );
  }
}

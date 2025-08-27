import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/plan_details_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../model/dashboard/my_profile/membership_plans_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../new_workout/widgets/layout_widget.dart';
import '../new_workout/widgets/push_up_tile.dart';
import 'half_border_container.dart';
import 'membership_plan_screen.dart';

class SinglePlanScreen extends StatefulWidget {
  final MembershipPlan membershipPlan;
  final String isPaymentEnabled;

  const SinglePlanScreen({super.key, required this.membershipPlan, required this.isPaymentEnabled});

  @override
  State<SinglePlanScreen> createState() => _SinglePlanScreenState();
}

class _SinglePlanScreenState extends State<SinglePlanScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint(widget.membershipPlan.isPaymentAllowed.toString());
    debugPrint(widget.isPaymentEnabled.toString());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.singleMembershipInfo(membershipPlanId: widget.membershipPlan.membershipPlanId, context: context);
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
        ),
        body: homeScreenViewModel.isSingleLoading
            ? MemberShipPlanShimmer()
            : Builder(builder: (context) {
                if (homeScreenViewModel.singleMembershipPlan == null) {
                  return EmptyWidget(title: AppString.noDataFound);
                }
                final membershipPlan = homeScreenViewModel.singleMembershipPlan!;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (membershipPlan.planImage.isNotEmpty)
                        ImageTile(
                          image: membershipPlan.planImage,
                          height: screenWidth(context) * .7,
                          width: screenWidth(context),
                          fit: BoxFit.fitHeight,
                        ),
                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          membershipPlan.planName,
                          style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(height: 16),
                      HalfBorderContainer(
                        child: Row(
                          children: [
                            Text(
                              membershipPlan.planPriceWithUnit,
                              style: textStyle(fontSize: screenWidth(context) * .05, fontWeight: FontWeight.w700),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                              decoration: BoxDecoration(color: AppColors.instance.shadowColor.withValues(alpha:.07), borderRadius: BorderRadius.circular(2)),
                              child: Text(
                                membershipPlan.planValidity,
                                style: textStyle(
                                  fontSize: screenWidth(context) * 0.028,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(AppString.description, style: textStyle(fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 10),
                      Html(
                        data: membershipPlan.pLanDescription,
                        shrinkWrap: true,
                        style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.medium, textAlign: TextAlign.start)},
                      ),
                      const SizedBox(height: 16),
                      Text(AppString.termsAndConditions, style: textStyle(fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 10),
                      Html(
                        data: membershipPlan.planTermsConditions.trim(),
                        shrinkWrap: true,
                        style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.medium, textAlign: TextAlign.start)},
                      ),
                    ],
                  ),
                );
              }),
        bottomNavigationBar: homeScreenViewModel.isSingleLoading || widget.isPaymentEnabled == "0"
            ? SizedBox.shrink()
            : Container(
                height: 50,
                margin: EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: SquareFilledButton(
                  onTap: () {
                    navigateToScreen(context, PlanDetailsScreen(membershipPlan: widget.membershipPlan));
                  },
                  borderRadius: 24,
                  title: AppString.buyNow,
                ),
              ),
      ),
    );
  }
}

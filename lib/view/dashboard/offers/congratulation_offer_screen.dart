import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/model/dashboard/assign_coupon.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/offers/offers_screen.dart';
import '../../../main_common.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/offers/offers_view_model.dart';
import '../home/normal_bottom_navigation_bar.dart';
import '../new_workout/widgets/square_filled_button.dart';
import 'offer_details_screen.dart';

class CongratulationOfferScreen extends StatelessWidget {
  final List<AssignedCoupon> assignedCoupons;
  final String customerUserId, trainerId, callCDSApi;
  final void Function()? onCancel;

  const CongratulationOfferScreen(
      {super.key,
      required this.assignedCoupons,
      required this.customerUserId,
      required this.trainerId,
      this.onCancel,
      required this.callCDSApi});

  @override
  Widget build(BuildContext context) {
    // final offersViewModel = context.watch<OffersViewModel>();
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/bg_rays.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0, right: 8.0),
              child: InkWell(
                onTap: () {
                  try {
                    if (onCancel != null) {
                      onCancel!.call();
                    } else {
                      navigateToPushAndRemoveUntilScreen(
                          navigatorKey.currentContext ?? context,
                          NormalBottomNavigationBar(
                              trainerId: trainerId,
                              customerUserId: customerUserId));
                    }
                  } catch (e) {
                    Navigator.of(context).pop();
                  }
                },
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: Colors.black,),
                ),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        body: SizedBox(
          height: double.maxFinite,
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: screenOriginalHeight(context) * .05,
                ),

                Image.asset(
                  'assets/images/tick.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.fill,
                ),
                SizedBox(height: 30,),

                Text(
                  AppString.congratulations,
                  style: textStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.white),
                ),
                SizedBox(height: 16),
                Text(
                  assignedCoupons.length > 1
                      ? "You have won ${assignedCoupons.length} offers"
                      : "You have won 1 exclusive offer",
                  style: textStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
                SizedBox(height: 16),
                assignedCoupons.length == 1 ? ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 16),
                  itemCount: assignedCoupons.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final offer = assignedCoupons[index];
                    return offerCardSingle(context, offer);
                  },
                ) : ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 16),
                  itemCount: assignedCoupons.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final offer = assignedCoupons[index];
                    return offerCardMultiple(context, offer);
                  },
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SizedBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 70,
                child: SquareFilledButton(
                  onTap: () {
                    navigateToScreen(
                        navigatorKey.currentContext ?? context,
                        OffersScreen(
                          hardNavigate: true,
                          callCDSApi: callCDSApi,
                        ));
                  },
                  padding: EdgeInsets.zero,
                  borderRadius: 24,
                  margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  title: "Check My Coupon",
                ),
              ),
              SizedBox(height: 24),

              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget offerCardSingle(BuildContext context, dynamic offer) {
    final offersViewModel = context.watch<OffersViewModel>();
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ImageTile(
              image: offer.offerBrandImage,
              height: 60,
              width: 60),
          SizedBox(height: 8),
          Text(
            offer.offerTitle,
            style: textStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: AppColors.blackColor),
          ),
          SizedBox(height: 6),
          Text(
            // "Expires on ${offer.expiry}",
            "${AppString.expiry}: ${DateFormat.yMMMd().format(offer.expiry)}",
            style: textStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: AppColors.redColor),
          ),
          SizedBox(height: 6),
          Text(
            offer.offerSubTitle,
            style: textStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.blackColor),
          ),
          SizedBox(height: 6),


          ElevatedButton(
            onPressed: () {
              offersViewModel.redeemCoupon(
                  couponCode: offer.couponCode,
                  link: offer.offerLink,
                  programName: offer.programName,
                  achievementName: offer.offerAchievement,
                  planId: offer.planId,
                  assignmentId: offer.offerAssignmentId,
                  context: context,
                  callCDSApi: callCDSApi,
                  source: "milestone_page",
                  channelName: offer.channelName);
            },
            style: ElevatedButton.styleFrom(
              side:
              BorderSide(color: Color(0xFF1238AE).withOpacity(0.5)),
              backgroundColor: Colors.transparent,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: Text(
              AppString.redeem,
              style:
              textStyle(color: Color(0xFF1238AE)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap:  () => Utils.launchUrlINAppBrowser(offer.offerTermsAndConditions ?? ""),
              child: Text(
                "T&C Apply",
                // style: textStyle(color: AppColors.primaryLightColor).copyWith(
                //   decoration: TextDecoration.underline,
                // ),
                style: textStyle(fontSize: 10, color: AppColors.blueProgressColor, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget offerCardMultiple(BuildContext context, dynamic offer) {
    final offersViewModel = context.watch<OffersViewModel>();
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          border: Border.all(color: Colors.white, width: 0.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: ImageTile(
                  image: offer.offerBrandImage,
                  height: 42,
                  width: 42,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text(
                      offer.offerBrandName,
                      style: textStyle(fontSize: 10),
                    ),
                    //SizedBox(height: 2),
                    Text(
                      offer.offerAbout,
                      style: textStyle(fontWeight: FontWeight.w600, fontSize: 12),
                    ),
                    //SizedBox(height: 2),
                    Text(
                      "${AppString.expiry}: ${DateFormat.yMMMd().format(offer.expiry)}",
                      style: textStyle(fontSize: 10, color: AppColors.redAccent),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            offersViewModel.redeemCoupon(couponCode: offer.couponCode, link: offer.offerLink, programName: offer.programName, achievementName: offer.offerAchievement, planId: offer.planId, assignmentId: offer.offerAssignmentId, context: context, callCDSApi: callCDSApi, channelName: offer.channelName, source: "milestone_page",);
                          },
                          style: ElevatedButton.styleFrom(
                            side: BorderSide(color: Color(0xFF1238AE).withOpacity(0.5)),
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: Text(
                            AppString.redeem,
                            style: textStyle(color: Color(0xFF1238AE), fontWeight: FontWeight.w500),
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap:  () => Utils.launchUrlINAppBrowser(offer.offerTermsAndConditions ?? ""),
                          child: Text(
                            "T&C Apply",
                            // style: textStyle(color: AppColors.primaryLightColor).copyWith(
                            //   decoration: TextDecoration.underline,
                            // ),
                            style: textStyle(fontSize: 10, color: AppColors.blueProgressColor, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

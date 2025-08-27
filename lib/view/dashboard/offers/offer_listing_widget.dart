import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:strong_kiddo/model/dashboard/my_coupons.dart';

import '../../../theme/theme_changer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/offers/offers_view_model.dart';
import '../new_workout/widgets/push_up_tile.dart';
import 'offer_details_screen.dart';

class OfferListingWidget extends StatefulWidget {
  final String customerUserId, trainerId, callCDSApi;
  final List<AssignedCoupon> assignedCoupons;
  final EdgeInsets? padding;
  final double? imageHeight;

  const OfferListingWidget({
    super.key,
    required this.assignedCoupons,
    this.padding,
    this.imageHeight,
    required this.customerUserId,
    required this.trainerId,
    required this.callCDSApi,
  });

  @override
  State<OfferListingWidget> createState() => _OfferListingWidgetState();
}

class _OfferListingWidgetState extends State<OfferListingWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final offerViewModel = Provider.of<OffersViewModel>(context, listen: false);
      offerViewModel.initData(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final offersViewModel = context.watch<OffersViewModel>();
    if (widget.assignedCoupons.isEmpty) {
      return SizedBox.shrink();
    }
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: 16),
      itemCount: widget.assignedCoupons.length,
      shrinkWrap: true,
      padding: widget.padding,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final offer = widget.assignedCoupons[index];
        return OfferTile(offer: offer, callCDSAPI: widget.callCDSApi,);
      },
    );
  }
}

class OfferTile extends StatelessWidget {
  final AssignedCoupon offer;
  final String callCDSAPI;

  const OfferTile({super.key, required this.offer, required this.callCDSAPI});

  @override
  Widget build(BuildContext context) {
    final offersViewModel = context.watch<OffersViewModel>();
    final themeChanger = Provider.of<ThemeChanger>(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: GestureDetector(
        onTap: () {
          navigateToScreen(context, OfferDetailsScreen(content: offer, callCDSApi: callCDSAPI));
        },
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: themeChanger.themeMode == ThemeMode.light ? Colors.white : Color(0xFF13161E),
              border: Border.all(color: themeChanger.themeMode == ThemeMode.light ? Colors.white : Color(0xFF13161E), width: 0.5),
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
                    color: themeChanger.themeMode == ThemeMode.light ? Colors.white : Color(0xFF13161E),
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
                              offersViewModel.redeemCoupon(source: "mycoupons_page", couponCode: offer.couponCode, link: offer.offerLink, programName: offer.programName, achievementName: offer.offerAchievement, planId: offer.planId, assignmentId: offer.offerAssignmentId, context: context, callCDSApi: callCDSAPI, channelName: offer.channelName);
                            },
                            style: ElevatedButton.styleFrom(
                              side: BorderSide(color: themeChanger.themeMode == ThemeMode.light ? Color(0xFF1238AE).withOpacity(0.5) : Colors.white.withOpacity(0.5)),
                              backgroundColor: themeChanger.themeMode == ThemeMode.light ? Colors.transparent : Colors.white.withOpacity(0.1),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: Text(
                              AppString.redeem,
                              style: textStyle(color: themeChanger.themeMode == ThemeMode.light ? Color(0xFF1238AE) : Colors.white, fontWeight: FontWeight.w500),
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
      ),
    );
  }
}

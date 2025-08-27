import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/model/dashboard/my_coupons.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/offers/offers_view_model.dart';
import '../new_workout/widgets/layout_widget.dart';

class OfferDetailsScreen extends StatefulWidget {
  final AssignedCoupon content;
  final String callCDSApi;

  const OfferDetailsScreen({super.key, required this.content, required this.callCDSApi});

  @override
  State<OfferDetailsScreen> createState() => _OfferDetailsScreenState();
}

class _OfferDetailsScreenState extends State<OfferDetailsScreen> with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final offerModel = Provider.of<OffersViewModel>(context, listen: false);
      offerModel.refreshFilter();
      offerModel.setSelectedDetails(widget.content.offerAbout);
    });
  }

  @override
  Widget build(BuildContext context) {
    final offersViewModel = context.watch<OffersViewModel>();
    return LayoutWidget(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              leading: Padding(
                padding: const EdgeInsets.only(left: 24.0),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, size: 24),
                ),
              ),
              expandedHeight: platFormHeight(context, .5),
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    ImageTile(
                      image: widget.content.offerImageInside,
                      width: double.infinity,
                      fit: BoxFit.fill,
                      height: platFormHeight(context, .7) * .6,
                    ),
                    /*Container(
                      height: platFormHeight(context, .6) * .7,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.transparent, AppColors.instance.scaffoldBack],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),*/
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.whiteColor,
                            ),
                            child: ImageTile(
                              image: widget.content.offerBrandImage,
                              height: 60,
                              width: 60,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              widget.content.offerTitle,
                              maxLines: 3,
                              overflow: TextOverflow.clip,
                              textAlign: TextAlign.center,
                              style: textStyle(fontWeight: FontWeight.w600, fontSize: screenWidth(context) * .04),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "${AppString.expiry}: ${DateFormat.yMMMd().format(widget.content.expiry)}",
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            textAlign: TextAlign.center,
                            style: textStyle(fontWeight: FontWeight.w400, fontSize: screenWidth(context) * .03, color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /*Text(
                      "Steps to Redeem :",
                      style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                    ),*/

                    /*Text(
                      "Coupon Terms :",
                      style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                    ),
                    Html(
                      data:  widget.content.couponTerms,
                      shrinkWrap: true,
                      style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.large, textAlign: TextAlign.center)},
                    ),*/
                    SizedBox(
                      height: screenOriginalHeight(context) * .02,
                    ),
                    Text(
                      "About this offer :",
                      style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                    ),

                    Html(
                      data:  widget.content.offerAbout,
                      shrinkWrap: true,
                      style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.large, textAlign: TextAlign.center)},
                    ),
                    SizedBox(
                      height: screenOriginalHeight(context) * .02,
                    ),
                    Html(
                      data: widget.content.offerHowToRedeem,
                      shrinkWrap: true,
                      style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.large)},
                    ),

                    SizedBox(
                      height: screenOriginalHeight(context) * .02,
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () {
                        Utils.launchUrlINAppBrowser(widget.content.offerTermsAndConditions);
                      },
                      child: Text(
                        'Terms & Conditions',
                        style: textStyle(color: AppColors.primaryLightColor),
                        // style: textStyle(color: AppColors.primaryLightColor).copyWith(
                        //   decoration: TextDecoration.underline,
                        // ),
                      ),
                    ),
                    SizedBox(
                      height: screenOriginalHeight(context) * .2,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: GestureDetector(
          onTap: () {
            offersViewModel.redeemCoupon(couponCode: widget.content.couponCode, link: widget.content.offerLink, programName: widget.content.programName, achievementName: widget.content.offerAchievement, planId: widget.content.planId, assignmentId: widget.content.offerAssignmentId, context: context, callCDSApi: widget.callCDSApi, channelName: widget.content.channelName, source: "mycoupons_page");
            // offersViewModel.redeemOffer(couponCode: widget.content.couponCode, link: widget.content.offerLink);
          },
          child: Container(
            height: 48,
            width: double.maxFinite,
            margin: EdgeInsets.fromLTRB(24, 0, 24, 10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryLightColor, AppColors.secondaryColor],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "Redeem Now",
              style: textStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
                fontSize: screenWidth(context) * .03,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

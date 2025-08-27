import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/offers/offer_listing_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/offers/offers_view_model.dart';

import '../../../main_common.dart';
import '../../../theme/theme_changer.dart';
import '../../../utils/app_colors.dart';
import '../../widgets/app_search_bar.dart';
import '../home/normal_bottom_navigation_bar.dart';
import '../new_workout/widgets/empty_widget.dart';

class OffersScreen extends StatefulWidget {
  final bool hardNavigate;
  final String callCDSApi;

  const OffersScreen({super.key, this.hardNavigate = false, required this.callCDSApi});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  int currentTabIndex = 0;
  final tabs = [
    Tab(text: AppString.myCoupon),
    Tab(text: AppString.browseCoupons),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final offerViewModel = Provider.of<OffersViewModel>(context, listen: false);
    offerViewModel.getOfferContent(context: context, callCDSApi: widget.callCDSApi);
  }

  @override
  Widget build(BuildContext context) {
    final offersViewModel = context.watch<OffersViewModel>();
    final themeChanger = Provider.of<ThemeChanger>(context);
    return LayoutWidget(
            child: Scaffold(
              backgroundColor: themeChanger.themeMode == ThemeMode.light ? Color(0xFFF2F2F2) : Color(0xff010a1e) ,
              appBar: AppBar(
                // backgroundColor: Color(0xFFF5F5F5),
                title: Text(
                  offersViewModel.isLoading
                      ? "My Offers" : "My Offers (${offersViewModel.offerContent.length})",
                  style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
                ),
                centerTitle: true,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: InkWell(
                    onTap: () {
                      if (widget.hardNavigate) {
                        navigateToPushAndRemoveUntilScreen(navigatorKey.currentContext ?? context, NormalBottomNavigationBar(trainerId: offersViewModel.trainerId, customerUserId: offersViewModel.customerUserId));
                      } else {
                        navigateToPreviousScreen(context);
                      }
                    },
                    child: const Icon(Icons.arrow_back_ios, size: 24),
                  ),
                ),
              ),
              body: offersViewModel.isLoading
                  ? Center(child: CircularProgressIndicator()) : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17.0),
                child: Column(
                  children: [
                    /*AppSearchBar(
                      controller: offersViewModel.searchController,
                      onChanged: (p0) => offersViewModel.localSearchOffer(),
                      hintText: 'Search',
                      borderColor: Colors.grey,
                    ),*/
                    const SizedBox(height: 16),
                    /*if (!offersViewModel.isLoading && offersViewModel.offerContent.isEmpty) const Expanded(child: EmptyWidget(title: "No fitness center available")),
                    if (offersViewModel.isLoading) const Expanded(child: ListTileShimmer()),
                    if (!offersViewModel.isLoading)*/
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(height: 8),
                        itemCount: offersViewModel.offerContent.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          final offer = offersViewModel.offerContent[index];
                          return OfferTile(offer: offer, callCDSAPI: widget.callCDSApi,);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}

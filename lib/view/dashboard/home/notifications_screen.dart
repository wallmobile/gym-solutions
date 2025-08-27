import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/shimmer_widgets/list_tile_shimmer_widget.dart';

class NotificationScreen extends StatefulWidget {
  final String trainerId, customerUserId;
  const NotificationScreen({
    super.key,
    required this.trainerId,
    required this.customerUserId,
  });

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.fetchNotificationDetails(customerUserId: widget.customerUserId,context: context);
  }


  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading:  GestureDetector(
              onTap: (){
                Navigator.pop(context);
              },
              child: const Icon(Icons.arrow_back_ios,)
          ),
          title: textWidget(title: AppString.notifications, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
          centerTitle: true,
        ),
        body:  homeScreenViewModel.loading ? ListTileShimmerWidget(widthRatio: screenWidth(context) * 0.3, heightRatio: 10, scrollDirection: Axis.vertical, isMoreIconVisible: false, isTrailingButtonVisible: false) :
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Column(
              children: [
                homeScreenViewModel.notificationsModel!.notificationList.isEmpty ? Container() :
                ListView.builder(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: homeScreenViewModel.notificationsModel?.notificationList.length ?? 0,
                    itemBuilder: (context, index){
                      final notificationDetails = homeScreenViewModel.notificationsModel?.notificationList[index];
                      return Container(
                        width: screenWidth(context),
                        decoration: BoxDecoration(
                          // color: AppColors.whiteColor,
                          border: Border(
                              bottom: BorderSide(color: AppColors.greyColor.withValues(alpha:0.4))
                          ),
                        ),
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(vertical: 13,horizontal: 4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            textWidget(title: notificationDetails!.createdAt, fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 3),
                            customReadMoreText(
                              text: notificationDetails.notificationDescription,
                              trimCollapsedText: AppString.readMore,
                              trimExpandedText: AppString.readLess,
                              trimLines: 3,
                              fontSize: screenWidth(context) * 0.035,
                              fontWeight: FontWeight.w400,
                              moreStyle:  TextStyle(color: AppColors.primaryLightColor),
                              lessStyle: TextStyle(color: AppColors.primaryLightColor),
                            ),
                          ],
                        ),
                      );
                    })
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_paginator_ns/flutter_paginator.dart';
// import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
// import 'package:strong_kiddo/utils/app_colors.dart';
// import 'package:strong_kiddo/utils/app_string.dart';
// import 'package:strong_kiddo/utils/common_widgets.dart';
// import 'package:strong_kiddo/utils/empty_list_widgets.dart';
// import 'package:strong_kiddo/view/widgets/community/my_timeline_area.dart';
// import 'package:strong_kiddo/view/widgets/shimmer_widgets/community_post_shimmer_widget.dart';
// import 'package:strong_kiddo/view_model/community/my_timeline_view_model.dart';
//
// class MyTimeLineScreen extends StatefulWidget {
//   final String customerUserId,trainerId;
//  const MyTimeLineScreen({
//     super.key,
//     required this.customerUserId,
//     required this.trainerId,
//   });
//
//   @override
//   State<MyTimeLineScreen> createState() => _MyTimeLineScreenState();
// }
//
// class _MyTimeLineScreenState extends State<MyTimeLineScreen> {
//   MyTimeLineViewModel myTimeLineViewModel = MyTimeLineViewModel();
//   GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return LayoutBuilder(
//         builder: (BuildContext ctx, BoxConstraints constraints) {
//           if (constraints.maxWidth >= 600) {
//             return const Scaffold(
//               body: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text("My TimeLine Screen"),
//                     Text("This page is coming soon! For now, please visit this page on a mobile device"),
//                   ],
//                 ),
//               ),
//             );
//           } else {
//             return Scaffold(
//               appBar: appBarWidget(
//                 context: context,
//                 mainWidget: textWidget(title: AppString.myTimeLine, fontSize: screenWidth * 0.04,fontWeight: FontWeight.w600),
//                 elevation: 0,
//                 centerTitle: true,
//                 icon: Icons.arrow_back_ios_new,
//                 onPressed: () {
//                   navigateToPreviousScreen(context);
//                 },
//               ),
//               body: LiquidPullToRefresh(
//                 color: Theme.of(context).primaryColor,
//                 height: 200,
//                 backgroundColor: AppColors.whiteColor,
//                 animSpeedFactor: 5,
//                 showChildOpacityTransition: false,
//                 onRefresh: () => myTimeLineViewModel.onRefreshPage(widget.customerUserId,"",context),
//                 child: Paginator.listView(
//                   key: paginationGlobalKey,
//                   pageLoadFuture: (int page) => myTimeLineViewModel.fetchMyTimeLine(page, widget.customerUserId,"",context),
//                   pageItemsGetter: myTimeLineViewModel.myTimeLineListItemsGetter,
//                   listItemBuilder: listItemBuilder,
//                   loadingWidgetBuilder: () => CommunityPostShimmerWidget(widthRatio: screenWidth * 0.3, heightRatio: 8, scrollDirection: Axis.vertical,),
//                   errorWidgetBuilder: myTimeLineErrorWidgetMaker,
//                   emptyListWidgetBuilder: myTimeLineEmptyListWidgetMaker,
//                   totalItemsGetter: myTimeLineViewModel.myTimeLineTotalPagesGetter,
//                   pageErrorChecker: myTimeLineViewModel.myTimeLinePageErrorChecker,
//                   scrollPhysics: const BouncingScrollPhysics(),
//                 ),
//               ),
//             );
//           }}
//     );
//   }
//
//
//   Widget listItemBuilder(value, int index) {
//     return MyTimeLineArea(
//       index: index,
//       value: value,
//       customerUserId: widget.customerUserId,
//       myTimeLineViewModel: myTimeLineViewModel,
//       paginationGlobalKey: paginationGlobalKey,
//     );
//   }
// }

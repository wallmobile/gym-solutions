// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_paginator_ns/flutter_paginator.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:provider/provider.dart';
// import 'package:strong_kiddo/view/widgets/full_screen_image_view_widget.dart';
// import '../../../utils/app_colors.dart';
// import '../../../utils/app_string.dart';
// import '../../../utils/common_widgets.dart';
// import '../../../utils/empty_list_widgets.dart';
// import '../../../view_model/community/my_timeline_view_model.dart';
// import '../../../view_model/dashboard/coach_profile/coach_profile_view_model.dart';
// import '../../widgets/community/my_timeline_area.dart';
// import '../../widgets/shimmer_widgets/block_shimmer_widget.dart';
// import '../../widgets/shimmer_widgets/community_post_shimmer_widget.dart';
// import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
// import '../../widgets/shimmer_widgets/profile_shimmer_widget.dart';
//
// class CoachProfileScreen extends StatefulWidget {
//   final String trainerId,customerUserId;
//   const CoachProfileScreen({super.key,required this.trainerId,required this.customerUserId});
//
//   @override
//   State<CoachProfileScreen> createState() => _CoachProfileScreenState();
// }
//
// class _CoachProfileScreenState extends State<CoachProfileScreen> with SingleTickerProviderStateMixin{
//   GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();
//   final _tabs = [ Tab(text: AppString.communityFeed), Tab(text: AppString.transformations),];
//   late TabController tabController = TabController(length: 2, vsync: this);
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initCall();
//     });
//   }
//   @override
//   void dispose() {
//     super.dispose();
//     tabController.dispose();
//   }
//
//   Future initCall() async{
//     final coachProfileViewModel = Provider.of<CoachProfileViewModel>(context, listen: false);
//     await coachProfileViewModel.setSelectedTab(0);
//     await coachProfileViewModel.fetchCoachProfileDetails(trainerId: widget.trainerId,context: context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final coachProfileViewModel = context.watch<CoachProfileViewModel>();
//     final myTimeLineViewModel = context.watch<MyTimeLineViewModel>();
//
//     return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
//       if (constraints.maxWidth >= 600) {
//         return const Scaffold(
//           body: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text("Coach Profile Screen"),
//                 Text("This page is coming soon! For now, please visit this page on a mobile device"),
//               ],
//             ),
//           ),
//         );
//       } else {
//         return Scaffold(
//             appBar: appBarWidget(
//               context: context,
//               mainWidget: textWidget(
//                 title: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerName ?? "",
//                 fontSize: screenWidth(context) * 0.04,
//                 fontWeight: FontWeight.w600,
//               ),
//               elevation: 0,
//               icon: Icons.arrow_back_ios_rounded,
//               centerTitle: true,
//               onPressed: () {
//                 navigateToPreviousScreen(context);
//               },
//             ),
//             body: coachProfileViewModel.loading
//                 ? Container(
//                     margin: EdgeInsets.only(top: screenHeight(context) * 0.09),
//                     child: ProfileShimmerWidget(
//                       widthRatio: screenWidth(context),
//                       heightRatio: 45,
//                     ),
//                   )
//                 : SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                       Stack(
//                         clipBehavior: Clip.none,
//                         children: [
//                           CachedNetworkImage(
//                             fit: BoxFit.cover,
//                             width: screenWidth(context),
//                             imageUrl: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerCoverPic ?? "",
//                             placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 240),
//                             errorWidget: (context, url, error) => Image.asset(AppString.blankImg, width: screenWidth(context)),
//                           ),
//                           Positioned(
//                             bottom: -20,
//                             left: 8,
//                             child: GestureDetector(
//                               onTap: () {
//                                 navigateToScreen(
//                                     context,
//                                     FullScreenImageViewWidget(
//                                       imageUrl: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerProfilePic ?? "",
//                                     ));
//                               },
//                               child: SizedBox(
//                                 height: 90,
//                                 width: 95,
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(5),
//                                   child: CachedNetworkImage(
//                                     fit: BoxFit.fill,
//                                     width: screenWidth(context),
//                                     imageUrl: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerProfilePic ?? "",
//                                     placeholder: (context, url) => ContainerDeskTopShimmerWidget(
//                                       widthRatio: screenWidth(context),
//                                       heightRatio: screenHeight(context) * 0.28,
//                                     ),
//                                     errorWidget: (context, url, error) => Image.asset(
//                                       AppString.noImageFound,
//                                       width: 50,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const SizedBox(height: 25),
//                             textWidget(
//                                 title: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerName ?? "",
//                                 fontSize: screenWidth(context) * 0.05,
//                                 fontWeight: FontWeight.w600,
//                                 overflow: TextOverflow.ellipsis),
//                             const SizedBox(height: 5),
//                             customReadMoreText(
//                               text: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerMotivationMsg ?? "",
//                               trimCollapsedText: AppString.readMore,
//                               trimExpandedText: AppString.readLess,
//                               trimLines: 5,
//                               fontSize: screenWidth(context) * 0.037,
//                               fontWeight: FontWeight.normal,
//                               moreStyle: TextStyle(color: AppColors.primaryLightColor),
//                               lessStyle: TextStyle(color: AppColors.primaryLightColor),
//                             ),
//                             const SizedBox(
//                               height: 15,
//                             ),
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: Card(
//                                     elevation: 1,
//                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(5),
//                                       ),
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           RatingBar.builder(
//                                             initialRating: coachProfileViewModel.getTrainerRatingStarts(),
//                                             itemSize: 17,
//                                             minRating: 1,
//                                             glowRadius: 20,
//                                             unratedColor: AppColors.greyColor.withOpacity(0.3),
//                                             direction: Axis.horizontal,
//                                             allowHalfRating: true,
//                                             itemCount: 5,
//                                             itemPadding: const EdgeInsets.symmetric(horizontal: 2),
//                                             itemBuilder: (context, _) => const Icon(
//                                               Icons.star,
//                                               color: Colors.amber,
//                                             ),
//                                             onRatingUpdate: (rating) {},
//                                           ),
//                                           Padding(
//                                             padding: const EdgeInsets.only(left: 5, top: 5),
//                                             child: textWidget(
//                                                 title: "${coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerRatingsCount ?? ""} ${AppString.ratings}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.w500,
//                                                 overflow: TextOverflow.ellipsis),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(
//                                   width: 5,
//                                 ),
//                                 Expanded(
//                                   child: Card(
//                                     elevation: 1,
//                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(5),
//                                       ),
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           textWidget(
//                                             title: "${coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerExperience ?? ""} ${coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerExperienceUnits ?? ""}",
//                                             fontSize: screenWidth(context) * 0.038,
//                                             fontWeight: FontWeight.w600,
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                           Padding(
//                                             padding: const EdgeInsets.only(top: 5),
//                                             child: textWidget(
//                                               title: AppString.totalExperience,
//                                               fontSize: screenWidth(context) * 0.038,
//                                               fontWeight: FontWeight.w500,
//                                               overflow: TextOverflow.ellipsis,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               ],
//                             ),
//                             const SizedBox(height: 20),
//                             GestureDetector(
//                               onTap: () {
//                                 coachProfileViewModel.togglePaymentCard();
//                               },
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                                 decoration: BoxDecoration(
//                                     border: Border.all(color: AppColors.primaryLightColor.withOpacity(0.5)), borderRadius: BorderRadius.circular(5), color: AppColors.primaryLightColor.withOpacity(0.3)
//                                     // color: const Color(0x192ba700)
//                                     ),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment: MainAxisAlignment.start,
//                                       children: [
//                                         Image.asset(
//                                           AppString.membershipImg,
//                                           width: 35,
//                                         ),
//                                         const SizedBox(width: 5),
//                                         textWidget(title: AppString.paymentDetails, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
//                                         Expanded(
//                                           child: Row(
//                                             mainAxisAlignment: MainAxisAlignment.end,
//                                             children: [
//                                               CircleAvatar(
//                                                 backgroundColor: AppColors.primaryLightColor,
//                                                 radius: screenWidth(context) * 0.04,
//                                                 child: const Icon(Icons.arrow_drop_down_sharp, color: AppColors.whiteColor),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Container(
//                                       padding: EdgeInsets.only(top: coachProfileViewModel.isPaymentCardVisible ? 8 : 0),
//                                       child: Visibility(
//                                         visible: coachProfileViewModel.isPaymentCardVisible,
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             textWidget(
//                                                 title: "${AppString.beneficiaryName}${coachProfileViewModel.fitnessCenterTrainerProfileModel?.beneficiaryName ?? ""}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(
//                                                 title: "${AppString.bankName}${coachProfileViewModel.fitnessCenterTrainerProfileModel?.bankName ?? ""}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(
//                                                 title: "${AppString.branchName}${coachProfileViewModel.fitnessCenterTrainerProfileModel?.branchName ?? ""}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(
//                                                 title: "${AppString.accountNumber}${coachProfileViewModel.fitnessCenterTrainerProfileModel?.accountNumber ?? ""}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(
//                                                 title: "${AppString.ifscCode}${coachProfileViewModel.fitnessCenterTrainerProfileModel?.isfc ?? ""}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(
//                                                 title: "${AppString.upiId}${coachProfileViewModel.fitnessCenterTrainerProfileModel?.upiId ?? ""}",
//                                                 fontSize: screenWidth(context) * 0.038,
//                                                 fontWeight: FontWeight.normal),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerCerts.isEmpty ?? true
//                                 ? Container()
//                                 : Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       const SizedBox(height: 15),
//                                       textWidget(title: AppString.certificates, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
//                                       const SizedBox(height: 4),
//                                       Wrap(
//                                         spacing: 5,
//                                         runSpacing: 5,
//                                         children: coachProfileViewModel.fitnessCenterTrainerProfileModel!.trainerCerts.asMap().entries.map((entry) {
//                                           final trainerCertificatesList = entry.value;
//                                           return InkWell(
//                                             onTap: () {
//                                               navigateToScreen(context, FullScreenImageViewWidget(imageUrl: trainerCertificatesList.image ?? ""));
//                                             },
//                                             child: ClipRRect(
//                                               borderRadius: BorderRadius.circular(5),
//                                               child: CachedNetworkImage(
//                                                 fit: BoxFit.cover,
//                                                 width: screenWidth(context) * 0.32,
//                                                 height: screenWidth(context) * 0.32,
//                                                 imageUrl: trainerCertificatesList.image ?? "",
//                                                 placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 60),
//                                                 errorWidget: (context, url, error) => Image.asset(AppString.noImageFound),
//                                               ),
//                                             ),
//                                           );
//                                         }).toList(),
//                                       ),
//                                     ],
//                                   ),
//                             coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerAwards.isEmpty ?? true
//                                 ? Container()
//                                 : Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       const SizedBox(height: 15),
//                                       textWidget(title: AppString.awards, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
//                                       const SizedBox(height: 4),
//                                       Wrap(
//                                         spacing: 5,
//                                         runSpacing: 5,
//                                         children: coachProfileViewModel.fitnessCenterTrainerProfileModel!.trainerAwards.asMap().entries.map((entry) {
//                                           final trainerAwards = entry.value;
//                                           return InkWell(
//                                             onTap: () {
//                                               navigateToScreen(context, FullScreenImageViewWidget(imageUrl: trainerAwards.image ?? ""));
//                                             },
//                                             child: ClipRRect(
//                                               borderRadius: BorderRadius.circular(5),
//                                               child: CachedNetworkImage(
//                                                 fit: BoxFit.cover,
//                                                 width: screenWidth(context) * 0.32,
//                                                 height: screenWidth(context) * 0.32,
//                                                 imageUrl: trainerAwards.image ?? "",
//                                                 placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 60),
//                                                 errorWidget: (context, url, error) => Image.asset(AppString.noImageFound),
//                                               ),
//                                             ),
//                                           );
//                                         }).toList(),
//                                       ),
//                                     ],
//                                   ),
//                             // Community Section Start
//                             const SizedBox(height: 20),
//                             textWidget(title: AppString.discover, fontSize: screenWidth(context) * 0.046, fontWeight: FontWeight.w600),
//                             const SizedBox(height: 4),
//                             Container(
//                               width: screenWidth(context) * 0.9,
//                               height: 40,
//                               decoration: BoxDecoration(
//                                 color: isLightMode(context) ? Colors.grey.shade200 : AppColors.secondaryDarkColor.withOpacity(0.6),
//                                 borderRadius: BorderRadius.circular(50),
//                               ),
//                               child: TabBar(
//                                 controller: tabController,
//                                 indicator: BoxDecoration(borderRadius: BorderRadius.circular(50), color: AppColors.primaryLightColor),
//                                 tabs: _tabs,
//                                 onTap: (index) {
//                                   coachProfileViewModel.setSelectedTab(index);
//                                   switch (index) {
//                                     case 0:
//                                       myTimeLineViewModel.fetchMyTimeLine(1, widget.customerUserId, "Trainer", context);
//                                       break;
//                                     case 1:
//                                       coachProfileViewModel.fetchCoachTransformation(trainerId: widget.trainerId, context: context);
//                                       break;
//                                     default:
//                                       break;
//                                   }
//                                 },
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             coachProfileViewModel.selectedTab == 0
//                                 ? mounted
//                                     ? const SizedBox()
//                                     : Paginator.listView(
//                                         shrinkWrap: false,
//                                         scrollPhysics: const NeverScrollableScrollPhysics(),
//                                         key: paginationGlobalKey,
//                                         pageLoadFuture: (int page) => myTimeLineViewModel.fetchMyTimeLine(page, widget.customerUserId, "Trainer", context),
//                                         pageItemsGetter: myTimeLineViewModel.myTimeLineListItemsGetter,
//                                         listItemBuilder: listItemBuilder,
//                                         loadingWidgetBuilder: () => CommunityPostShimmerWidget(
//                                           widthRatio: screenWidth(context) * 0.3,
//                                           heightRatio: 8,
//                                           scrollDirection: Axis.vertical,
//                                         ),
//                                         errorWidgetBuilder: myTimeLineErrorWidgetMaker,
//                                         emptyListWidgetBuilder: myTimeLineEmptyListWidgetMaker,
//                                         totalItemsGetter: myTimeLineViewModel.myTimeLineTotalPagesGetter,
//                                         pageErrorChecker: myTimeLineViewModel.myTimeLinePageErrorChecker,
//                                       )
//                                 : transformationWidget(),
//                             const SizedBox(height: 50)
//                           ],
//                         ),
//                       ),
//                     ])));
//       }
//     });
//   }
//
//   Widget listItemBuilder(value, int index) {
//     final myTimeLineViewModel = context.watch<MyTimeLineViewModel>();
//     return MyTimeLineArea(
//       index: index,
//       value: value,
//       customerUserId: widget.customerUserId,
//       myTimeLineViewModel: myTimeLineViewModel,
//       paginationGlobalKey: paginationGlobalKey,
//     );
//   }
// }

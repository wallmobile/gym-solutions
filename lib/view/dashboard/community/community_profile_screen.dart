// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_paginator_ns/flutter_paginator.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:strong_kiddo/utils/app_colors.dart';
// import 'package:strong_kiddo/utils/app_string.dart';
// import 'package:strong_kiddo/utils/common_widgets.dart';
// import 'package:strong_kiddo/utils/empty_list_widgets.dart';
// import 'package:strong_kiddo/view/dashboard/my_profile/fitness_form_screen.dart';
// import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
// import 'package:strong_kiddo/view/profile/customer_edit_profile_screen.dart';
// import 'package:strong_kiddo/view/widgets/community/my_timeline_area.dart';
// import 'package:strong_kiddo/view/widgets/full_screen_image_view_widget.dart';
// import 'package:strong_kiddo/view/widgets/shimmer_widgets/community_post_shimmer_widget.dart';
// import 'package:strong_kiddo/view/widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
// import 'package:strong_kiddo/view/widgets/shimmer_widgets/profile_shimmer_widget.dart';
// import 'package:strong_kiddo/view_model/community/community_profile_view_model.dart';
// import 'package:strong_kiddo/view_model/community/my_timeline_view_model.dart';
//
// import '../../../utils/app_helper.dart';
// import '../../../utils/utils.dart';
//
// class CommunityProfileScreen extends StatefulWidget {
//   final String trainerId, customerUserType, customerUserId, trainerUserId, screenType;
//
//   // const CommunityProfileScreen({
//     super.key,
//     required this.trainerId,
//     required this.customerUserType,
//     required this.customerUserId,
//     required this.trainerUserId,
//     required this.screenType,
//   });
//
//   @override
//   State<CommunityProfileScreen> createState() => _CommunityProfileScreenState();
// }
//
// class _CommunityProfileScreenState extends State<CommunityProfileScreen> {
//   MyTimeLineViewModel myTimeLineViewModel = MyTimeLineViewModel();
//   GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initCall();
//     });
//   }
//
//   Future initCall() async {
//     final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
//     await communityProfileViewModel.checkCustomerUserType(customerUserId: widget.customerUserId, customerUserType: widget.customerUserType, context: context, trainerUserId: widget.trainerUserId);
//     await communityProfileViewModel.checkCurrentUser();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//     final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
//
//     return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
//       if (constraints.maxWidth >= 600) {
//         return const Scaffold(
//           body: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text("Community Profile"),
//                 Text("This page is coming soon! For now, please visit this page on a mobile device"),
//               ],
//             ),
//           ),
//         );
//       } else {
//         return Scaffold(
//           body: communityProfileViewModel.loading
//               ? Container(margin: EdgeInsets.only(top: screenHeight * 0.07), child: ProfileShimmerWidget(widthRatio: screenWidth, heightRatio: 45))
//               : SafeArea(
//                   child: SingleChildScrollView(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         widget.customerUserType != "Gym"
//                             ? Container()
//                             : Container(
//                                 margin: const EdgeInsets.only(left: 10, bottom: 10, top: 10),
//                                 child: Row(
//                                   children: [
//                                     IconButton(
//                                         onPressed: () {
//                                           navigateToPreviousScreen(context);
//                                         },
//                                         icon: const Icon(
//                                           Icons.arrow_back_ios_new_outlined,
//                                           size: 20,
//                                         )),
//                                     const SizedBox(
//                                       width: 5,
//                                     ),
//                                     textWidget(title: AppString.profile, fontSize: screenWidth * 0.045, fontWeight: FontWeight.w600),
//                                   ],
//                                 ),
//                               ),
//                         widget.customerUserType == "Gym"
//                             ? Container()
//                             : Column(
//                                 children: [
//                                   SizedBox(
//                                     height: 300,
//                                     width: screenWidth,
//                                     child: Stack(
//                                       children: [
//                                         communityProfileViewModel.selectedCoverPicImageExtension != null
//                                             ? Card(child: Image.memory(communityProfileViewModel.selectedCoverPicImageInBytes!, height: 240, width: screenWidth, fit: BoxFit.cover))
//                                             : GestureDetector(
//                                                 onTap: () {
//                                                   navigateToScreen(context, FullScreenImageViewWidget(imageUrl: communityProfileViewModel.communityProfileModel?.customerUserCoverPic ?? ""));
//                                                 },
//                                                 child: SizedBox(
//                                                   height: 240,
//                                                   child: CachedNetworkImage(
//                                                     fit: BoxFit.cover,
//                                                     width: screenWidth,
//                                                     imageUrl: communityProfileViewModel.communityProfileModel?.customerUserCoverPic ?? "",
//                                                     placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth, heightRatio: screenHeight * 0.28),
//                                                     errorWidget: (context, url, error) => Image.asset(AppString.blankImg, width: screenWidth),
//                                                   ),
//                                                 ),
//                                               ),
//                                         Visibility(
//                                           visible: !AppHelper.shouldShowBackButton(widget.screenType),
//                                           child: Positioned(
//                                             left: 10,
//                                             top: screenHeight * 0.02,
//                                             child: CircleAvatar(
//                                               child: IconButton(
//                                                   onPressed: () {
//                                                     Navigator.pop(context);
//                                                   },
//                                                   icon: const Icon(Icons.arrow_back_ios_rounded, size: 20)),
//                                             ),
//                                           ),
//                                         ),
//                                         Positioned(
//                                           left: screenWidth * 0.43,
//                                           top: screenHeight * 0.03,
//                                           child: Center(child: textWidget(title: AppString.profile, fontSize: screenWidth * 0.045, color: AppColors.whiteColor, fontWeight: FontWeight.w600)),
//                                         ),
//                                         widget.customerUserId == communityProfileViewModel.storedCustomerUserId && widget.customerUserType == "Customer"
//                                             ? Positioned(
//                                                 right: 10,
//                                                 top: screenHeight * 0.01,
//                                                 child: TextButton(
//                                                   style: ButtonStyle(
//                                                     backgroundColor: WidgetStateProperty.resolveWith<Color?>(
//                                                       (Set<WidgetState> states) {
//                                                         return AppColors.secondaryColor;
//                                                       },
//                                                     ),
//                                                   ),
//                                                   onPressed: () {
//                                                     Navigator.push(
//                                                             context,
//                                                             createTransition(CustomerEditProfileScreen(
//                                                                 trainerId: widget.trainerId, customerUserType: widget.customerUserType, customerUserId: widget.customerUserId)))
//                                                         .then(
//                                                       (value) {
//                                                         communityProfileViewModel.checkCustomerUserType(
//                                                             customerUserId: widget.customerUserId, customerUserType: widget.customerUserType, context: context, trainerUserId: widget.trainerUserId);
//                                                       },
//                                                     );
//                                                   },
//                                                   child: textWidget(title: AppString.editProfile, fontSize: screenWidth * 0.03, color: AppColors.whiteColor, fontWeight: FontWeight.normal),
//                                                 ),
//                                               )
//                                             : Container(),
//                                         widget.customerUserId == communityProfileViewModel.storedCustomerUserId && widget.customerUserType == "Customer"
//                                             ? Positioned(
//                                                 right: 10,
//                                                 bottom: 75,
//                                                 child: CircleAvatar(
//                                                   child: IconButton(
//                                                       onPressed: () {
//                                                         cupertinoDialogWidget(
//                                                             title: AppString.uploadCoverPic,
//                                                             description: AppString.uploadPicQuestion,
//                                                             icon: FontAwesomeIcons.photoFilm,
//                                                             screenWidth: screenWidth,
//                                                             onYesTap: () {
//                                                               communityProfileViewModel.selectCoverPicImageFromGalleryOrCamera(
//                                                                   customerUserId: widget.customerUserId, selectedFileOption: AppString.gallery, context: context);
//                                                               navigateToPreviousScreen(context);
//                                                             },
//                                                             onNoTap: () {
//                                                               communityProfileViewModel.selectCoverPicImageFromGalleryOrCamera(
//                                                                   customerUserId: widget.customerUserId, selectedFileOption: AppString.camera, context: context);
//                                                               navigateToPreviousScreen(context);
//                                                             },
//                                                             noTapTitle: AppString.camera,
//                                                             yesTapTitle: AppString.gallery,
//                                                             context: context);
//                                                         // communityProfileViewModel.selectCoverFile(widget.customerUserId,context);
//                                                       },
//                                                       icon: const Icon(Icons.add_a_photo_rounded, size: 20)
//                                                       // icon: Icon(Icons.camera_alt,size: 20)
//                                                       ),
//                                                 ),
//                                               )
//                                             : Container(),
//                                         Positioned(
//                                           bottom: 10,
//                                           left: screenWidth * 0.33,
//                                           child: CircleAvatar(
//                                             radius: 55,
//                                             backgroundColor: AppColors.whiteColor,
//                                             child: SizedBox(
//                                                 height: 110,
//                                                 width: 110,
//                                                 child: Container(
//                                                   child: communityProfileViewModel.selectedImageExtension != null
//                                                       ? Container(
//                                                           clipBehavior: Clip.antiAlias,
//                                                           decoration: const BoxDecoration(
//                                                             shape: BoxShape.circle,
//                                                           ),
//                                                           child: Image.memory(communityProfileViewModel.selectedImageInBytes!, width: screenWidth, fit: BoxFit.cover))
//                                                       : GestureDetector(
//                                                           onTap: () {
//                                                             navigateToScreen(
//                                                                 context, FullScreenImageViewWidget(imageUrl: communityProfileViewModel.communityProfileModel?.customerUserProfilePic ?? ""));
//                                                           },
//                                                           child: roundCircleProfileWidget(
//                                                             imageUrl: communityProfileViewModel.communityProfileModel?.customerUserProfilePic ?? "",
//                                                             width: 40,
//                                                             height: 40,
//                                                           )),
//                                                 )),
//                                           ),
//                                         ),
//                                         widget.customerUserId == communityProfileViewModel.storedCustomerUserId && widget.customerUserType == "Customer"
//                                             ? Positioned(
//                                                 bottom: 10,
//                                                 left: screenWidth * 0.55,
//                                                 child: CircleAvatar(
//                                                   backgroundColor: AppColors.whiteColor,
//                                                   radius: 16,
//                                                   child: IconButton(
//                                                       onPressed: () {
//                                                         cupertinoDialogWidget(
//                                                             title: AppString.uploadPhoto,
//                                                             description: AppString.uploadPhotoQuestion,
//                                                             icon: FontAwesomeIcons.photoFilm,
//                                                             screenWidth: screenWidth,
//                                                             onYesTap: () {
//                                                               communityProfileViewModel.selectImageFromGalleryOrCamera(
//                                                                   customerUserId: widget.customerUserId, trainerId: widget.trainerId, selectedFileOption: AppString.gallery, context: context);
//                                                               navigateToPreviousScreen(context);
//                                                             },
//                                                             onNoTap: () {
//                                                               communityProfileViewModel.selectImageFromGalleryOrCamera(
//                                                                   customerUserId: widget.customerUserId, trainerId: widget.trainerId, selectedFileOption: AppString.camera, context: context);
//                                                               navigateToPreviousScreen(context);
//                                                             },
//                                                             noTapTitle: AppString.camera,
//                                                             yesTapTitle: AppString.gallery,
//                                                             context: context);
//                                                         // communityProfileViewModel.selectProfileFile(widget.customerUserId,widget.trainerId,context);
//                                                       },
//                                                       icon: Icon(
//                                                         Icons.add_a_photo_outlined,
//                                                         size: 18,
//                                                         color: AppColors.secondaryColor,
//                                                       )),
//                                                 ),
//                                               )
//                                             : Container()
//                                       ],
//                                     ),
//                                   ),
//                                   Center(child: textWidget(title: communityProfileViewModel.communityProfileModel?.customerUserName ?? "", fontSize: screenWidth * 0.042, fontWeight: FontWeight.w600)),
//                                   Center(
//                                       child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment: CrossAxisAlignment.center,
//                                     children: [
//                                       textWidget(
//                                           title: "${AppString.referenceCode} ${communityProfileViewModel.communityProfileModel?.customerMemberId ?? ""}",
//                                           fontSize: screenWidth * 0.035,
//                                           color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
//                                           fontWeight: FontWeight.normal),
//                                       const SizedBox(
//                                         width: 5,
//                                       ),
//                                       GestureDetector(
//                                           onTap: () {
//                                             Utils().copyToClipboard(text: communityProfileViewModel.communityProfileModel?.customerMemberId ?? "", context: context);
//                                           },
//                                           child: Icon(
//                                             Icons.copy,
//                                             size: screenWidth * 0.04,
//                                             color: AppColors.secondaryColor,
//                                           ))
//                                     ],
//                                   )),
//                                   Center(
//                                       child: textWidget(
//                                           title: communityProfileViewModel.communityProfileModel?.customerGoal ?? "",
//                                           fontSize: screenWidth * 0.035,
//                                           color: AppColors.greyColor,
//                                           fontWeight: FontWeight.normal)),
//                                   const SizedBox(height: 15),
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         child: Column(
//                                           children: [
//                                             textWidget(
//                                                 title: AppString.gender,
//                                                 fontSize: screenWidth * 0.033,
//                                                 color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(title: communityProfileViewModel.communityProfileModel?.customerUserGender ?? "", fontSize: screenWidth * 0.033, fontWeight: FontWeight.w600),
//                                           ],
//                                         ),
//                                       ),
//                                       Expanded(
//                                         child: Column(
//                                           children: [
//                                             textWidget(
//                                                 title: AppString.birthday,
//                                                 fontSize: screenWidth * 0.033,
//                                                 color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
//                                                 fontWeight: FontWeight.normal),
//                                             textWidget(title: communityProfileViewModel.communityProfileModel?.customerUserDOB ?? "", fontSize: screenWidth * 0.033, fontWeight: FontWeight.w600),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(width: screenWidth * 0.9, child: const Divider()),
//                                   widget.customerUserId == communityProfileViewModel.storedCustomerUserId
//                                       ? Column(
//                                           children: [
//                                             Container(
//                                               margin: const EdgeInsets.symmetric(horizontal: 10),
//                                               padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
//                                               decoration: BoxDecoration(
//                                                 borderRadius: BorderRadius.circular(5),
//                                                 color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
//                                                 border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.primaryDarkColor),
//                                               ),
//                                               child: Row(
//                                                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                                 children: [
//                                                   Column(
//                                                     children: [
//                                                       textWidget(title: AppString.emailId, fontSize: screenWidth * 0.033, fontWeight: FontWeight.w600),
//                                                       textWidget(
//                                                         title: communityProfileViewModel.communityProfileModel?.customerEmailId.toLowerCase() ?? "",
//                                                         fontSize: screenWidth * 0.033,
//                                                         color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
//                                                         fontWeight: FontWeight.normal,
//                                                         overflow: TextOverflow.ellipsis,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   Column(
//                                                     children: [
//                                                       textWidget(title: AppString.phoneNumber, fontSize: screenWidth * 0.033, fontWeight: FontWeight.w600),
//                                                       textWidget(
//                                                           title: communityProfileViewModel.communityProfileModel?.customerPhoneNo ?? "",
//                                                           fontSize: screenWidth * 0.033,
//                                                           color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
//                                                           fontWeight: FontWeight.normal,
//                                                           overflow: TextOverflow.ellipsis),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ],
//                                         )
//                                       : Container(),
//                                   const SizedBox(height: 24),
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                                     child: ShadowContainer(
//                                       blurRadius: 10,
//                                       spreadRadius: 1,
//                                       child: ListTile(
//                                         onTap: () {
//                                           Navigator.push(context, createTransition(FitnessFormScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId, taskId: '', challengeId: '')))
//                                               .then(
//                                             (value) async {
//                                               if (value != null && value.toString() == 'stored') {
//                                                 await communityProfileViewModel.checkCustomerUserType(
//                                                     customerUserId: widget.customerUserId, customerUserType: widget.customerUserType, context: context, trainerUserId: widget.trainerUserId);
//                                               }
//                                             },
//                                           );
//                                         },
//                                         title: Text(AppString.viewFitnessForm, style: textStyle(fontSize: screenWidth * .03, fontWeight: FontWeight.w600)),
//                                         trailing: Icon(Icons.arrow_forward_ios_outlined, size: screenWidth * .04, color: AppColors.instance.antiScaffoldColor),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                         const SizedBox(height: 12),
//                         const Divider(),
//                         const SizedBox(height: 12),
//                         Paginator.listView(
//                           shrinkWrap: true,
//                           scrollPhysics: const NeverScrollableScrollPhysics(),
//                           key: paginationGlobalKey,
//                           pageLoadFuture: (int page) => myTimeLineViewModel.fetchMyTimeLine(page, widget.customerUserId, widget.customerUserType, context),
//                           pageItemsGetter: myTimeLineViewModel.myTimeLineListItemsGetter,
//                           listItemBuilder: listItemBuilder,
//                           loadingWidgetBuilder: () => CommunityPostShimmerWidget(
//                             widthRatio: screenWidth * 0.3,
//                             heightRatio: 8,
//                             scrollDirection: Axis.vertical,
//                           ),
//                           errorWidgetBuilder: myTimeLineErrorWidgetMaker,
//                           emptyListWidgetBuilder: myTimeLineEmptyListWidgetMaker,
//                           totalItemsGetter: myTimeLineViewModel.myTimeLineTotalPagesGetter,
//                           pageErrorChecker: myTimeLineViewModel.myTimeLinePageErrorChecker,
//                         ),
//                         const SizedBox(height: 20)
//                       ],
//                     ),
//                   ),
//                 ),
//         );
//       }
//     });
//   }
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

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_paginator_ns/flutter_paginator.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:strong_kiddo/utils/app_colors.dart';
// import 'package:strong_kiddo/utils/app_string.dart';
// import 'package:strong_kiddo/utils/common_widgets.dart';
// import 'package:strong_kiddo/view/dashboard/community/comments_screen.dart';
// import 'package:strong_kiddo/view/dashboard/community/community_post_like_screen.dart';
// import 'package:strong_kiddo/view/widgets/full_screen_video_player_widget.dart';
// import 'package:strong_kiddo/view/widgets/shimmer_widgets/container_shimmer_widget.dart';
// import 'package:strong_kiddo/view_model/community/my_timeline_view_model.dart';
//
// import '../../../view_model/community/community_profile_view_model.dart';
//
// class MyTimeLineArea extends StatefulWidget {
//   final int index;
//   final value;
//   final String customerUserId;
//   final MyTimeLineViewModel myTimeLineViewModel;
//   final GlobalKey<PaginatorState> paginationGlobalKey;
//
//   const MyTimeLineArea({
//     super.key,
//     required this.index,
//     required this.value,
//     required this.customerUserId,
//     required this.myTimeLineViewModel,
//     required this.paginationGlobalKey,
//   });
//
//   @override
//   State<MyTimeLineArea> createState() => _MyTimeLineAreaState();
// }
//
// class _MyTimeLineAreaState extends State<MyTimeLineArea>  with SingleTickerProviderStateMixin{
//   bool isLiked = false;
//   int likeCount = 0;
//   late TransformationController controller;
//   late AnimationController animationController;
//   Animation<Matrix4>? animation;
//
//   @override
//   void initState() {
//     super.initState();
//     initCall();
//     isLiked = widget.value.likesCount == "0" ? false : true;
//     controller = TransformationController();
//     animationController = AnimationController(
//         vsync: this,
//         duration: const Duration(milliseconds: 200)
//     )..addListener(
//             () => controller.value = animation!.value
//     );
//   }
//     Future initCall() async{
//       final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
//       await communityProfileViewModel.checkCurrentUser();
//   }
//
//   @override
//   void dispose() {
//     controller.dispose();
//     animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double screenHeight = MediaQuery.of(context).size.height;
//     double screenWidth = MediaQuery.of(context).size.width;
//     String postText = widget.myTimeLineViewModel.cleanHtmlText(widget.value.postText);
//     String videoText = widget.value.videoURL;
//     final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
//
//     return screenWidth >= 500 ? const SizedBox(
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Text("My TimeLine Screen"),
//             Text("This page is coming soon! For now, please visit this page on a mobile device"),
//           ],
//         ),
//       ),
//     ): SizedBox(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 8),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.start ,
//               children: [
//                 roundCircleProfileWidget(imageUrl: widget.value.customerUserProfilePic,width: 40,height: 40),
//                 const SizedBox(width: 10,),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     textWidget(title: widget.value.customerUserName, fontSize: screenWidth * 0.038,fontWeight: FontWeight.w600),
//                     const SizedBox(height: 2),
//                     labelWidget(
//                       title: widget.value.customerUserType == "Trainer" ? "Coach" : widget.value.customerUserType,
//                       width: 70, padding: const EdgeInsets.symmetric(vertical: 1), decoration: BoxDecoration(color: AppColors.greenColor),
//                       fontSize: 10, color: AppColors.whiteColor, fontWeight: FontWeight.w600,
//                     ),
//                   ],
//                 ),
//                 widget.customerUserId == communityProfileViewModel.storedCustomerUserId && widget.value.customerUserType ==  "Customer" ?
//                 Expanded(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       IconButton(onPressed: (){
//                         widget.myTimeLineViewModel.deletePost(widget.value.postId!,widget.customerUserId,widget.paginationGlobalKey,context);
//                       }, icon: FaIcon(FontAwesomeIcons.trashCan,color: AppColors.redColor,size: 20,))
//                     ],
//                   ),
//                 ): Container(),
//               ],
//             ),
//           ),
//           const SizedBox(
//             height: 10,
//           ),
//
//           videoText.isNotEmpty ?
//           GestureDetector(
//             onTap: (){
//               navigateToScreen(context, FullScreenVideoPlayerWidget(videoUrl: videoText));
//             },
//             child: Stack(
//               children: [
//                 InteractiveViewer(
//                   transformationController: controller,
//                   clipBehavior: Clip.none,
//                   onInteractionEnd: (details){
//                     resetAnimation();
//                   },
//                   child: CachedNetworkImage(
//                       imageUrl: widget.value.post,
//                       height: screenHeight * 0.6,
//                       width: MediaQuery.of(context).size.width,
//                       progressIndicatorBuilder: (context, url, downloadProgress) {
//                         return Padding(
//                           padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
//                           child: ContainerShimmerWidget(widthRatio: screenWidth , heightRatio: screenWidth * 0.45),
//                         );
//                       },
//                       errorWidget: (context, url, error) => const Icon(Icons.error_outline)
//                   ),
//                 ),
//                 Positioned(
//                   top: screenHeight * 0.25,
//                   left: screenWidth * 0.4,
//                   child: const Icon(Icons.play_circle_outline_outlined,size: 60,color: AppColors.whiteColor,),
//                 )
//               ],
//             ),
//           ) :
//           InteractiveViewer(
//             transformationController: controller,
//             clipBehavior: Clip.none,
//             onInteractionEnd: (details){
//               resetAnimation();
//             },
//             child: CachedNetworkImage(
//                 imageUrl: widget.value.post,
//                 width: MediaQuery.of(context).size.width,
//                 progressIndicatorBuilder: (context, url, downloadProgress) {
//                   return Padding(
//                     padding:  EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
//                     child: ContainerShimmerWidget(widthRatio: screenWidth , heightRatio: screenWidth * 0.45),
//                   );
//                 },
//                 errorWidget: (context, url, error) => const Icon(Icons.error_outline)
//             ),
//           ),
//           const SizedBox(
//               height: 10
//           ),
//           if(widget.value.postText!.isNotEmpty)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               child: customReadMoreText(
//                 text: postText,
//                 trimCollapsedText: AppString.readMore,
//                 trimExpandedText: AppString.readLess,
//                 trimLines: 3,
//                 fontSize: screenWidth * 0.033,
//                 fontWeight: FontWeight.w400,
//                 moreStyle: textStyle(color: AppColors.primaryLightColor),
//                 lessStyle: textStyle(color: AppColors.primaryLightColor),
//               ),
//             ),
//           const Divider(),
//           const SizedBox(height: 5),
//           Padding(
//             padding:  const EdgeInsets.only(left: 10,right: 10),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       isLiked = !isLiked;
//                       likeCount += isLiked ? 1 : -1;
//                       widget.value.likesCount = (int.parse(widget.value.likesCount) + (isLiked ? 1 : -1)).toString();
//                     });
//                     widget.myTimeLineViewModel.likeUnlikePost(widget.customerUserId, widget.value.postId!, widget.value.customerUserType!, widget.value.customerUserId!, widget.value,widget.paginationGlobalKey,context);
//                   },
//                   child: Row(
//                     children: [
//                       Icon(
//                         isLiked ? Icons.favorite_rounded : Icons.favorite_outline,
//                         color: isLiked ? AppColors.redColor : null,
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 GestureDetector(
//                     onTap: (){
//                       Navigator.of(context).push(MaterialPageRoute(builder: (context) => CommentsScreen(postId: widget.value.postId, customerUserId: widget.value.customerUserId))).then((value) => widget.paginationGlobalKey.currentState!.changeState(
//                         pageLoadFuture: (int page) => widget.myTimeLineViewModel.fetchMyTimeLine(page, widget.customerUserId, "", context),
//                         resetState: true,
//                       ));
//                     },
//                     child: const Icon(Icons.comment_outlined,size: 23)
//                 ),
//                 const SizedBox(width: 10),
//                 GestureDetector(
//                     onTap: () async{
//                       await Share.share('${AppString.postLink}: ${widget.value.post} \n ${AppString.description} : ${widget.value.postText!}');
//                     },
//                     child: const FaIcon(FontAwesomeIcons.shareFromSquare,size: 18)
//                 ),
//                 Expanded(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       textWidget(title: widget.value.postCreatedAt, fontSize: screenWidth * 0.03, color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor, fontWeight: FontWeight.normal),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           Padding(
//             padding: const EdgeInsets.only(left: 10,top: 5),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 GestureDetector(
//                     onTap: (){
//                       navigateToScreen(context, CommunityPostLikeScreen(customerUserId:widget.value.customerUserId,postId: widget.value.postId,trainerUserId: widget.customerUserId,));
//                     },
//                     child: textWidget(title: "${widget.value.likesCount} ${widget.myTimeLineViewModel.getActionText(widget.value.likesCount,AppString.like)}", fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600)),
//                 textWidget(title: "${widget.value.commentsCount} ${widget.myTimeLineViewModel.getActionText(widget.value.commentsCount, AppString.comment)}", fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
//               ],
//             ),
//           ),
//           const SizedBox(
//               height: 10
//           ),
//           widget.value.recentComment == null
//               ? Container()
//               :
//           ListView.builder(
//               shrinkWrap: true,
//               physics: const ClampingScrollPhysics(),
//               itemCount: widget.value.recentComment.length,
//               itemBuilder: ( context, index){
//                 final commentsDetails = widget.value.recentComment![index];
//                 return Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 15),
//                       child: Row(
//                         children: [
//                           CircleAvatar(
//                             radius: 13.5,
//                             child: CircleAvatar(
//                               radius: 13,
//                               backgroundColor: AppColors.primaryLightColor,
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(50),
//                                 child: Image.network(
//                                   commentsDetails.customerUserProfilePic,
//                                   width: 55,
//                                   fit: BoxFit.fill,
//                                   errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
//                                     return Image.asset(AppString.noProfileImg,);
//                                   },
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 5,
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               textWidget(title: commentsDetails.customerUserName, fontSize: screenWidth * 0.035,fontWeight: FontWeight.w600),
//                               SizedBox(
//                                 width:  screenWidth * 0.6,
//                                 child: customReadMoreText(
//                                   text: commentsDetails.comment,
//                                   trimCollapsedText: AppString.readMore,
//                                   trimExpandedText: AppString.readLess,
//                                   trimLines: 2,
//                                   fontSize: screenWidth * 0.028 ,
//                                   fontWeight: FontWeight.w400,
//                                   moreStyle: textStyle(color: AppColors.primaryLightColor),
//                                   lessStyle: textStyle(color: AppColors.primaryLightColor),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     //recent sub comments
//                     // commentsDetails.subComments == null
//                     //     ? Container()
//                     //     :
//                     // ListView.builder(
//                     //     shrinkWrap: true,
//                     //     physics: ClampingScrollPhysics(),
//                     //     itemCount: commentsDetails.subComments.length,
//                     //     itemBuilder: ( context, index){
//                     //       final subCommentsDetails = commentsDetails.subComments![index];
//                     //       return Container(
//                     //         padding: EdgeInsets.only(top: 5,left: 24),
//                     //         child: Row(
//                     //           children: [
//                     //             Transform.rotate(
//                     //               angle: 3.2,
//                     //               child: FaIcon(FontAwesomeIcons.replyAll,size: 15, color: Color(0xff9b9b9b)),
//                     //             ),
//                     //             SizedBox(width: 3),
//                     //             CircleAvatar(
//                     //               radius: 13.5,
//                     //               child: CircleAvatar(
//                     //                 radius: 13,
//                     //                 backgroundColor: AppColors.primaryLightColor,
//                     //                 child: ClipRRect(
//                     //                   borderRadius: BorderRadius.circular(50),
//                     //                   child: Image.network(
//                     //                     subCommentsDetails.customerUserProfilePic,
//                     //                     width: 55,
//                     //                     fit: BoxFit.fill,
//                     //                     errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
//                     //                       return Image.asset(AppString.noProfileImg,);
//                     //                     },
//                     //                   ),
//                     //                 ),
//                     //               ),
//                     //             ),
//                     //             const SizedBox(
//                     //               width: 5,
//                     //             ),
//                     //             Column(
//                     //               crossAxisAlignment: CrossAxisAlignment.start,
//                     //               children: [
//                     //                 textWidget(subCommentsDetails.customerUserName, screenWidth * 0.032, null, FontWeight.w600),
//                     //                 SizedBox(
//                     //                   width:  screenWidth * 0.6,
//                     //                   child: customReadMoreText(
//                     //                     subCommentsDetails.comment,
//                     //                     AppString.readMore,
//                     //                     AppString.readLess,
//                     //                     2,
//                     //                     screenWidth * 0.026 ,
//                     //                     FontWeight.w400,
//                     //                     null,
//                     //                     textStyle(color: AppColors.primaryLightColor),
//                     //                     textStyle(color: AppColors.primaryLightColor),
//                     //                   ),
//                     //                 ),
//                     //               ],
//                     //             ),
//                     //           ],
//                     //         ),
//                     //       );
//                     //     })
//                   ],
//                 );
//               }),
//           const SizedBox(height: 10),
//           Container(
//             width: screenWidth,
//             height: 5,
//             decoration: BoxDecoration(
//               color: isLightMode(context) ?  AppColors.dividerColor : AppColors.secondaryDarkColor,
//             ),
//           ),
//           const SizedBox(height: 10),
//         ],
//       ),
//     );
//   }
//
//
//   void resetAnimation() {
//     animation = Matrix4Tween(
//       begin: controller.value,
//       end: Matrix4.identity(),
//     ).animate(
//         CurvedAnimation(
//             parent: animationController, curve: Curves.linear
//         )
//     );
//     animationController.forward(from: 0);
//   }
// }

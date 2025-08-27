// import 'package:flutter/material.dart';
// import 'package:flutter_paginator_ns/flutter_paginator.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:strong_kiddo/utils/app_colors.dart';
// import 'package:strong_kiddo/utils/app_string.dart';
// import 'package:strong_kiddo/utils/common_widgets.dart';
// import 'package:strong_kiddo/utils/empty_list_widgets.dart';
// import 'package:strong_kiddo/view_model/community/community_view_model.dart';
//
// import '../../../../../model/community/comments_model.dart';
//
// class CommentsScreen extends StatefulWidget {
//   final String postId, customerUserId;
//   const CommentsScreen({
//     super.key,
//     required this.postId,
//     required this.customerUserId,
//   });
//
//   @override
//   State<CommentsScreen> createState() => _CommentsScreenState();
// }
//
// class _CommentsScreenState extends State<CommentsScreen> {
//   final formKey = GlobalKey<FormState>();
//   final replyFormKey = GlobalKey<FormState>();
//   CommunityViewModel communityViewModel = CommunityViewModel();
//   GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     final communityViewModel = context.watch<CommunityViewModel>();
//     return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
//       if (constraints.maxWidth >= 600) {
//         return const Scaffold(
//           body: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text("Community Comments Screen"),
//                 Text("This page is coming soon! For now, please visit this page on a mobile device"),
//               ],
//             ),
//           ),
//         );
//       } else {
//         return Scaffold(
//           appBar: appBarWidget(
//             context: context,
//             mainWidget: textWidget(title: AppString.comments, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
//             elevation: 0,
//             centerTitle: true,
//             icon: Icons.arrow_back_ios_new_outlined,
//             onPressed: () {
//               navigateToPreviousScreen(context);
//             },
//           ),
//           body: Column(
//             children: [
//               Expanded(
//                 child: Paginator.listView(
//                   key: paginationGlobalKey,
//                   pageLoadFuture: (int page) => communityViewModel.fetchCommunityCommentsDetails(page, widget.postId, widget.customerUserId, context),
//                   pageItemsGetter: communityViewModel.commentListItemsGetter,
//                   listItemBuilder: listItemBuilder,
//                   loadingWidgetBuilder: () => loadingWidgetMaker(height: 80),
//                   errorWidgetBuilder: commentsErrorWidgetMaker,
//                   emptyListWidgetBuilder: commentsEmptyListWidgetMaker,
//                   totalItemsGetter: communityViewModel.commentsTotalPagesGetter,
//                   pageErrorChecker: communityViewModel.commentsPageErrorChecker,
//                   scrollPhysics: const BouncingScrollPhysics(),
//                 ),
//               ),
//               Container(
//                 margin: const EdgeInsets.only(left: 13, right: 13, bottom: 10),
//                 child: Form(
//                   key: formKey,
//                   child: TextFormField(
//                     controller: communityViewModel.messageController,
//                     textInputAction: TextInputAction.done,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return AppString.pleaseTypeComment;
//                       } else {
//                         return null;
//                       }
//                     },
//                     autocorrect: false,
//                     enableSuggestions: true,
//                     style: const TextStyle(fontSize: 15),
//                     cursorColor: AppColors.primaryLightColor,
//                     decoration: InputDecoration(
//                         hintText: AppString.typeComment,
//                         hintStyle: const TextStyle(fontSize: 16),
//                         border: UnderlineInputBorder(
//                           borderSide: BorderSide(
//                             color: AppColors.subtitleHintLabelColor,
//                           ),
//                         ),
//                         enabledBorder: UnderlineInputBorder(
//                           borderSide: BorderSide(
//                             color: AppColors.subtitleHintLabelColor,
//                           ),
//                         ),
//                         focusedBorder: UnderlineInputBorder(
//                           borderSide: BorderSide(
//                             color: AppColors.subtitleHintLabelColor,
//                           ),
//                         ),
//                         suffixIcon: InkWell(
//                           onTap: () {
//                             final isValid = formKey.currentState!.validate();
//                             if (isValid) {
//                               // Send Comment
//                               communityViewModel.sendComment(widget.postId, widget.customerUserId, communityViewModel.messageController.text, paginationGlobalKey, context);
//                               communityViewModel.messageController.clear();
//                             }
//                           },
//                           child: Icon(Icons.send, color: AppColors.primaryLightColor),
//                         )),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }
//     });
//   }
//
//   Widget listItemBuilder(value, int index) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     List<SubComments>? subComments = value.subComments;
//
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
//       child: Column(
//         children: [
//           Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 5),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     roundCircleProfileWidget(imageUrl: value.customerUserProfilePic, width: 40, height: 40),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         textWidget(title: value.customerUserName, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600),
//                         SizedBox(
//                           width: screenWidth * 0.6,
//                           child: customReadMoreText(
//                             text: value.comment,
//                             trimCollapsedText: AppString.readMore,
//                             trimExpandedText: AppString.readLess,
//                             trimLines: 2,
//                             fontSize: screenWidth * 0.03,
//                             fontWeight: FontWeight.w400,
//                             moreStyle: TextStyle(color: AppColors.primaryLightColor),
//                             lessStyle: TextStyle(color: AppColors.primaryLightColor),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Expanded(
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           PopupMenuButton<int>(
//                             itemBuilder: (context) => [
//                               PopupMenuItem(
//                                 value: 1,
//                                 child: Row(
//                                   children: [
//                                     const FaIcon(
//                                       FontAwesomeIcons.reply,
//                                       size: 20,
//                                     ),
//                                     const SizedBox(width: 5),
//                                     textWidget(title: AppString.reply, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w300),
//                                   ],
//                                 ),
//                               ),
//                               PopupMenuItem(
//                                 value: 2,
//                                 child: Row(
//                                   children: [
//                                     const FaIcon(
//                                       FontAwesomeIcons.trash,
//                                       size: 20,
//                                     ),
//                                     const SizedBox(width: 5),
//                                     textWidget(title: AppString.delete, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w300),
//                                   ],
//                                 ),
//                               ),
//                               PopupMenuItem(
//                                 value: 3,
//                                 child: Row(
//                                   children: [
//                                     const FaIcon(
//                                       FontAwesomeIcons.ban,
//                                       size: 20,
//                                     ),
//                                     const SizedBox(width: 5),
//                                     textWidget(title: AppString.block, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w300),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                             offset: const Offset(70, 40),
//                             elevation: 2,
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
//                             surfaceTintColor: AppColors.primaryLightColor,
//                             onSelected: (v) {
//                               if (v == 1) {
//                                 showModalBottomSheet(
//                                     shape: const RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//                                       side: BorderSide(
//                                         color: Color(0xffe5eefd),
//                                       ),
//                                     ),
//                                     context: context,
//                                     isScrollControlled: true,
//                                     builder: (BuildContext context) {
//                                       return customBottomSheetWidget(
//                                           title: AppString.typeComment,
//                                           hintText: AppString.typeComment,
//                                           prefixIcon: Icons.comment,
//                                           prefixIconColor: AppColors.primaryLightColor,
//                                           keyboardType: TextInputType.text,
//                                           inputFormatters: [],
//                                           suffixText: '',
//                                           targetController: communityViewModel.replyMessageController,
//                                           onSubmit: () {
//                                             // Reply
//                                             communityViewModel.replyOnComment(
//                                                 widget.postId, widget.customerUserId, value.commentId, communityViewModel.replyMessageController.text, paginationGlobalKey, context);
//                                             communityViewModel.replyMessageController.clear();
//                                           });
//                                     });
//                               } else if (v == 2) {
//                                 communityViewModel.deleteComment(value.commentId, widget.postId, widget.customerUserId, paginationGlobalKey, context);
//                               } else if (v == 3) {
//                                 // communityViewModel.blockUser(widget.postId, widget.customerUserId,paginationGlobalKey,context);
//                               }
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // SubComments
//
//               ListView.builder(
//                   shrinkWrap: true,
//                   physics: const ClampingScrollPhysics(),
//                   itemCount: subComments?.length,
//                   itemBuilder: (context, index) {
//                     final subCommentsDetails = subComments![index];
//                     return Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Container(
//                           margin: const EdgeInsets.only(left: 30),
//                           child: Transform(
//                             transform: Matrix4.rotationX(3.14159)..rotateY(3.14159),
//                             child: const FaIcon(
//                               FontAwesomeIcons.replyAll,
//                               size: 15,
//                               color: Color(0xff9b9b9b),
//                             ),
//                           ),
//                         ),
//                         roundCircleProfileWidget(imageUrl: subCommentsDetails.customerUserProfilePic ?? "", width: 35, height: 35),
//                         const SizedBox(
//                           width: 5,
//                         ),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             textWidget(title: subCommentsDetails.customerUserName!, fontSize: screenWidth * 0.032, fontWeight: FontWeight.w600),
//                             SizedBox(
//                               width: screenWidth * 0.5,
//                               child: customReadMoreText(
//                                 text: subCommentsDetails.comment!,
//                                 trimCollapsedText: AppString.readMore,
//                                 trimExpandedText: AppString.readLess,
//                                 trimLines: 2,
//                                 fontSize: screenWidth * 0.028,
//                                 fontWeight: FontWeight.w400,
//                                 moreStyle: TextStyle(color: AppColors.primaryLightColor),
//                                 lessStyle: TextStyle(color: AppColors.primaryLightColor),
//                               ),
//                             ),
//                           ],
//                         ),
//                         Expanded(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               PopupMenuButton<int>(
//                                 itemBuilder: (context) => [
//                                   PopupMenuItem(
//                                     value: 1,
//                                     child: Row(
//                                       children: [
//                                         const FaIcon(
//                                           FontAwesomeIcons.trash,
//                                           size: 20,
//                                         ),
//                                         const SizedBox(
//                                           width: 10,
//                                         ),
//                                         textWidget(title: AppString.delete, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w300),
//                                       ],
//                                     ),
//                                   ),
//                                   PopupMenuItem(
//                                     value: 2,
//                                     child: Row(
//                                       children: [
//                                         const FaIcon(
//                                           FontAwesomeIcons.ban,
//                                           size: 20,
//                                         ),
//                                         const SizedBox(
//                                           width: 10,
//                                         ),
//                                         textWidget(title: AppString.block, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w300),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                                 offset: const Offset(70, 40),
//                                 elevation: 2,
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
//                                 surfaceTintColor: AppColors.primaryLightColor,
//                                 onSelected: (v) {
//                                   if (v == 1) {
//                                     // Sub Comments
//                                     communityViewModel.deleteComment(subCommentsDetails.commentId!, widget.postId, widget.customerUserId, paginationGlobalKey, context);
//                                   } else if (v == 2) {
//                                     communityViewModel.blockUser(widget.postId, widget.customerUserId, paginationGlobalKey, context);
//                                   }
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   }),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

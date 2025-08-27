
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/widgets/full_screen_image_view_widget.dart';

import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/empty_list_widgets.dart';
import '../../../view_model/dashboard/homework/challenge_post_view_model.dart';
import '../../profile/customer_my_profile_screen.dart';
import '../../widgets/full_screen_video_player_widget.dart';
import '../../widgets/shimmer_widgets/community_post_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/container_shimmer_widget.dart';

class ChallengePostsScreen extends StatefulWidget {
  final String challengeId, customerUserId,trainerId;
  const ChallengePostsScreen({super.key, required this.challengeId,required this.customerUserId,required this.trainerId});


  @override
  State<ChallengePostsScreen> createState() => _ChallengePostsScreenState();
}

class _ChallengePostsScreenState extends State<ChallengePostsScreen> with SingleTickerProviderStateMixin{
  final _tabs = [ Tab(text: AppString.post),  Tab(text: AppString.myTimeLine),];
  late TabController tabController = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final challengePostViewModel = context.watch<ChallengePostViewModel>();

    return LayoutBuilder(
        builder: (BuildContext ctx, BoxConstraints constraints) {
          if (constraints.maxWidth >= 600) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Lottie.asset(AppString.comingSoonAnimation,width: 100),
                    const Text("Post Board and My TimeLine Screen"),
                    const Text("This page is coming soon! For now, please visit this page on a mobile device"),
                  ],
                ),
              ),
            );
          }else{
            return Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                leading:  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back_ios,)
                ),
                title: textWidget(title: AppString.posts, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
                centerTitle: true,
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: screenWidth(context) * 0.9,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isLightMode(context) ? Colors.grey.shade200 : AppColors.secondaryDarkColor.withValues(alpha:0.6),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: TabBar(
                        controller: tabController,
                        indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColors.primaryLightColor
                        ),
                        tabs: _tabs,
                        onTap: (index) {
                          challengePostViewModel.setSelectedTab(index);
                          switch (index) {
                            case 0:
                              paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => challengePostViewModel.fetchChallengesBoardDetails(pageNo: page, customerUserId: widget.customerUserId,challengeId: widget.challengeId, isSelf: "0",context: context), resetState: true);
                              break;
                            case 1:
                              paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => challengePostViewModel.fetchChallengesBoardDetails(pageNo: page, customerUserId: widget.customerUserId,challengeId: widget.challengeId, isSelf: "1",context: context), resetState: true,);
                              break;
                            default:
                              break;
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    const SizedBox(height: 10,),
                    // challengePostViewModel.selectedTab == 0 ?
                    Paginator.listView(
                      shrinkWrap: true,
                      scrollPhysics: const NeverScrollableScrollPhysics(),
                      key: paginationGlobalKey,
                      pageLoadFuture: (int page) => challengePostViewModel.fetchChallengesBoardDetails(pageNo: page,customerUserId: widget.customerUserId, challengeId: widget.challengeId,isSelf: challengePostViewModel.selectedTab == 0 ? 0.toString() : 1.toString(),context: context),
                      pageItemsGetter: challengePostViewModel.listItemsGetter,
                      listItemBuilder: challengePostsBuilder,
                      loadingWidgetBuilder: () => CommunityPostShimmerWidget(widthRatio: screenWidth(context) * 0.3, heightRatio: 8, scrollDirection: Axis.vertical,),
                      errorWidgetBuilder: challengePostErrorWidgetMaker,
                      emptyListWidgetBuilder: challengeEmptyListWidgetMaker,
                      totalItemsGetter: challengePostViewModel.totalPagesGetter,
                      pageErrorChecker: challengePostViewModel.pageErrorChecker,
                    )
                    // :  Paginator.listView(
                    //     shrinkWrap: true,
                    //     scrollPhysics: const NeverScrollableScrollPhysics(),
                    //     key: paginationGlobalKey,
                    //     pageLoadFuture: (int page) => challengePostViewModel.fetchChallengesBoardDetails(pageNo: page,customerUserId: widget.customerUserId, challengeId: widget.challengeId,isSelf: "1"),
                    //     pageItemsGetter: challengePostViewModel.listItemsGetter,
                    //     listItemBuilder: challengePostsBuilder,
                    //     loadingWidgetBuilder: () => CommunityPostShimmerWidget(widthRatio: screenWidth(context) * 0.3, heightRatio: 8, scrollDirection: Axis.vertical,),
                    //     errorWidgetBuilder: challengePostErrorWidgetMaker,
                    //     emptyListWidgetBuilder: challengeEmptyListWidgetMaker,
                    //     totalItemsGetter: challengePostViewModel.totalPagesGetter,
                    //     pageErrorChecker: challengePostViewModel.pageErrorChecker,
                    //   )
                  ],
                ),
              ),
            );
          }}
    );
  }

  Widget challengePostsBuilder(value, index) {
    ChallengePostViewModel challengePostViewModel = Provider.of<ChallengePostViewModel>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start ,
            children: [
              GestureDetector(
                onTap: (){
                  navigateToScreen(context,CustomerMyProfileScreen(
                    trainerUserId: value.userId, trainerId: widget.trainerId,customerUserType: value.userType,
                    customerUserId : value.userId,screenType: "navigateToOtherProfile",));
                },
                child: roundCircleProfileWidget(imageUrl: value.userProfilePic,width: 42,height: 42),
              ),
              const SizedBox(width: 10,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                          onTap: (){
                            navigateToScreen(context,CustomerMyProfileScreen(trainerUserId: widget.customerUserId, trainerId: widget.trainerId,customerUserType: value.userType,customerUserId : widget.customerUserId,screenType: "navigateToOtherProfile",));
                          },
                          child: textWidget(title: value.userName, fontSize: screenWidth(context) * 0.037,fontWeight: FontWeight.w600)
                      ),
                      const SizedBox(width: 5),
                      challengePostViewModel.isSelf == "1" ?
                      labelWidget(
                        title: value.status,
                        width: 50, padding: const EdgeInsets.symmetric(vertical: 1), decoration: BoxDecoration(color: AppColors.greenColor,borderRadius: BorderRadius.circular(2)),
                        fontSize: 10, color: AppColors.whiteColor, fontWeight: FontWeight.w600,
                      ) : Container()
                    ],
                  ),
                  const SizedBox(height: 2),
                  textWidget(title:"${ AppString.uploadedOn} ${value.date} ${value.time}", fontSize: screenWidth(context) * 0.033,color: AppColors.greyColor,fontWeight: FontWeight.normal),
                ],
              ),
              challengePostViewModel.isSelf != "1" ? Container() :
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                        onTap: (){
                          cupertinoDialogWidget(
                              title: AppString.areYouSure,
                              description: AppString.areYouSureToDeletePost,
                              icon: FontAwesomeIcons.trashCan,
                              screenWidth: screenWidth(context),
                              onYesTap: (){
                                challengePostViewModel.deletePost(customerUserId:value.userId,postID: value.postId, challengeId: widget.challengeId, context: context, paginationGlobalKey: paginationGlobalKey);
                                navigateToPreviousScreen(context);
                              },
                              onNoTap: (){navigateToPreviousScreen(context);},
                              noTapTitle: AppString.no, yesTapTitle: AppString.yes,
                              context: context
                          );
                        },
                        child: Container(
                            padding: const EdgeInsets.only(right: 10),
                            child: FaIcon(FontAwesomeIcons.trashCan,color: AppColors.redColor,size: 20,)
                        )
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        if(value.taskName.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: customReadMoreText(
              text: "Task: ${value.taskName}",
              trimLines: 3,
              fontSize: screenWidth(context) * 0.033,
              fontWeight: FontWeight.w400,
            ),
          ),
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: customReadMoreText(
            text: value.description,
            trimCollapsedText: AppString.readMore,
            trimExpandedText: AppString.readLess,
            trimLines: 3,
            fontSize: screenWidth(context) * 0.033,
            fontWeight: FontWeight.w400,
            moreStyle: TextStyle(color: AppColors.primaryLightColor),
            lessStyle: TextStyle(color: AppColors.primaryLightColor),
          ),
        ),
        const SizedBox(height: 10),
        value.video.isNotEmpty ?
        GestureDetector(
          onTap: (){
            navigateToScreen(context, FullScreenVideoPlayerWidget(videoUrl: value.video));
          },
          child:
          const AspectRatio(
              aspectRatio: 9/9,
              child: Icon(Icons.play_circle_outline_outlined,size: 60)
          ),
        ) :
        GestureDetector(
          onTap: (){
            navigateToScreen(context, FullScreenImageViewWidget(imageUrl: value.image));
            mujjafarLog("ImageLink::: ${value.image}");
          },
          child: CachedNetworkImage(
              imageUrl: value.image ,
              width: MediaQuery.of(context).size.width,
              progressIndicatorBuilder: (context, url, downloadProgress) {
                return Padding(
                  padding:  EdgeInsets.symmetric(horizontal: screenWidth(context) * 0.02),
                  child: ContainerShimmerWidget(widthRatio: screenWidth(context) , heightRatio: screenWidth(context) * 0.45),
                );
              },
              errorWidget: (context, url, error) => const Icon(Icons.error_outline)
          ),
        ),
        const SizedBox(height: 10),

        const Divider(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap:(){
                  setState(() {
                    challengePostViewModel.incrementClapValue(value);
                  });
                  challengePostViewModel.likeDislikePost(customerUserId: widget.customerUserId, postID: value.postId,context: context);
                },
                child: value.clap.isEmpty ? const FaIcon(FontAwesomeIcons.heart,size: 20) : FaIcon(FontAwesomeIcons.solidHeart,color: AppColors.redColor,size: 20,),
              ),

              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const SizedBox(width: 5,),
                    textWidget(title:"${value.clap} ${challengePostViewModel.getActionText(value.clap,AppString.like)}", fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
// void resetAnimation() {
//   animation = Matrix4Tween(
//     begin: controller.value,
//     end: Matrix4.identity(),
//   ).animate(
//       CurvedAnimation(
//           parent: animationController, curve: Curves.linear
//       )
//   );
//   animationController.forward(from: 0);
// }
}






import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/homework/challenge_posts_screen.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/homework/leader_board_screen.dart';
import 'package:strong_kiddo/view/widgets/full_screen_video_player_widget.dart';
import 'package:strong_kiddo/view/widgets/full_screen_youtube_video_player.dart';
import 'package:strong_kiddo/view_model/dashboard/homework/homework_view_model.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/homework/challenge_post_view_model.dart';
import '../../widgets/full_screen_image_view_widget.dart';
import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';

class HomeWorkScreen extends StatefulWidget {
  final String challengeId, customerUserId,trainerId;
  const HomeWorkScreen({super.key, required this.challengeId,required this.customerUserId,required this.trainerId});

  @override
  State<HomeWorkScreen> createState() => _HomeWorkScreenState();
}

class _HomeWorkScreenState extends State<HomeWorkScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeworkViewModel = Provider.of<HomeWorkViewModel>(context, listen: false);
    homeworkViewModel.context = context;
    await homeworkViewModel.fetchChallengeTaskDetails(customerUserId: widget.customerUserId,challengeId: widget.challengeId);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final homeWorkViewModel = context.watch<HomeWorkViewModel>();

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
                const Text("Homework Screen"),
                const Text("This page is coming soon! For now, please visit this page on a mobile device"),
              ],
            ),
          ),
        );
      }else{
        return Scaffold(
          body:  homeWorkViewModel.loading ? const ChallengeDescriptionWidget() :
          SafeArea(
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      CachedNetworkImage(
                        imageUrl: homeWorkViewModel.challengeTasksModel?.image ?? "",
                        fit: BoxFit.fill,
                        width: screenWidth(context),
                        placeholder: (context, url) =>  ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 300),
                        errorWidget: (context, url, error) => Image.asset(AppString.noChallengeImg,fit: BoxFit.fill),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            textWidget(title: homeWorkViewModel.challengeTasksModel?.challengeName ?? "", fontSize: width * 0.045,fontWeight: FontWeight.w600),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    elevation: 1,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(AppString.rankImg,width: 25),
                                          const SizedBox(width: 15),
                                          Column(
                                            children: [
                                              textWidget(title: homeWorkViewModel.challengeTasksModel?.rank ?? "", fontSize: width * 0.04,fontWeight: FontWeight.w600),
                                              textWidget(title: AppString.rank, fontSize: width * 0.038,fontWeight: FontWeight.normal),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Card(
                                    elevation: 1,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
                                      // decoration: BoxDecoration(
                                      //   border: Border.all(color: AppColors.borderColor),
                                      // ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(AppString.clapsImg,width: 35),
                                          const SizedBox(width: 15),
                                          Column(
                                            children: [
                                              textWidget(title: homeWorkViewModel.challengeTasksModel?.totalClap == "" ? "--" : homeWorkViewModel.challengeTasksModel?.totalClap ?? "", fontSize: width * 0.04,fontWeight: FontWeight.w600),
                                              textWidget(title: AppString.points, fontSize: width * 0.038,fontWeight: FontWeight.normal),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: (){
                                      navigateToScreen(context, LeaderBoardScreen(challengeId: widget.challengeId, customerUserId: widget.customerUserId, trainerId: widget.trainerId,taskName: homeWorkViewModel.challengeTasksModel?.challengeName ?? ""));
                                    },
                                    child: Card(
                                      elevation: 1,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 6),
                                        child: Column(
                                          children: [
                                            Image.asset(AppString.leaderBoardImg,width: 25),
                                            const SizedBox(height: 5),
                                            textWidget(title: AppString.leaderboard, fontSize: width * 0.038,fontWeight: FontWeight.w600),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => ChallengePostsScreen(challengeId: widget.challengeId, customerUserId: widget.customerUserId, trainerId: widget.trainerId))).then((value) {
                                        homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: widget.customerUserId,challengeId: widget.challengeId);
                                        final challengePostViewModel = Provider.of<ChallengePostViewModel>(context, listen: false);
                                        challengePostViewModel.setSelectedTab(0);
                                      });
                                      // navigateToScreen(context, ChallengePostsScreen(challengeId: widget.challengeId, customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                                    },
                                    child: Card(
                                      elevation: 1,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 6),
                                        child: Column(
                                          children: [
                                            Image.asset(AppString.postImg,width: 25),
                                            const SizedBox(height: 5),
                                            textWidget(title: AppString.posts, fontSize: width * 0.038,fontWeight: FontWeight.w600),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          homeWorkViewModel.challengeTasksModel != null && homeWorkViewModel.challengeTasksModel!.challengeTasks.isEmpty ? Container() :
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 10),
                                    textWidget(title: "Tasks (${homeWorkViewModel.challengeTasksModel?.challengeTasks.length.toString() ?? "0"})", fontSize: width * 0.038,fontWeight: FontWeight.w600),
                                    const SizedBox(height: 10),
                                    ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: homeWorkViewModel.challengeTasksModel?.challengeTasks.length ?? 0,
                                      itemBuilder: (context, index) {
                                        final taskDetails = homeWorkViewModel.challengeTasksModel?.challengeTasks[index];
                                        return GestureDetector(
                                          onTap: () {
                                            taskDetails.isCompleted == "1" ?
                                            Utils().showSuccessMessage(context,
                                              AppString.message,
                                              AppString.taskIsAlreadyCompleted,
                                            ):
                                            homeWorkViewModel.performTask(taskIndex: index, customerUserId: widget.customerUserId,trainerId: widget.trainerId,maxTaskLimit: taskDetails.maxLimit,taskCompleted: taskDetails.isCompleted, link: taskDetails.link,taskId: taskDetails.taskId, linkId: taskDetails.linkId,linkSubId: taskDetails.linkSubId,customerUserType: taskDetails.customerUserType,programId: taskDetails.programId ,taskStartTime: taskDetails.taskStartTime, taskEndTime: taskDetails.taskEndTime,challengeId: widget.challengeId,context: context, );
                                          },
                                          child: Card(
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: isLightMode(context) ? AppColors.borderColor.withValues(alpha:0.5): Theme.of(context).primaryColor.withValues(alpha:0.5)),
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              padding: const EdgeInsets.symmetric(vertical: 11,horizontal: 5),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      SizedBox(
                                                          width: screenWidth(context) * 0.69,
                                                          child: textWidget(title: taskDetails?.taskName ?? "", fontSize: width * 0.038,fontWeight: FontWeight.w600,overflow: TextOverflow.fade)
                                                      ),
                                                      const SizedBox(height: 7),
                                                      taskDetails?.taskStartTime == "" ? Container() :
                                                      Row(
                                                        children: [
                                                          Icon(Icons.access_time,color: AppColors.primaryLightColor,size: 18,),
                                                          const SizedBox(width: 4),
                                                          textWidget(title: "${taskDetails?.taskStartTime} - ${taskDetails?.taskEndTime}", fontSize: width * 0.033,fontWeight: FontWeight.normal),
                                                        ],
                                                      ),
                                                      taskDetails?.viewDescription == "" ? Container() :
                                                      Container(
                                                          width: screenWidth(context) * 0.75,
                                                          padding: const EdgeInsets.only(left: 4,top: 4),
                                                          child: textWidget(title: taskDetails?.viewDescription ?? "", fontSize: width * 0.034,fontWeight: FontWeight.normal,overflow: TextOverflow.fade)
                                                      ),
                                                      const SizedBox(height: 5),
                                                      taskDetails?.viewImage == "" ? Container() :
                                                          taskDetails!.viewImage.contains(".mp4") ?
                                                          GestureDetector(
                                                              onTap: (){
                                                                navigateToScreen(context, FullScreenVideoPlayerWidget(videoUrl: taskDetails.viewVideo));
                                                              },
                                                              child: textWidget(title: AppString.viewVideo, fontSize: width * 0.033,color: AppColors.secondaryColor,fontWeight: FontWeight.normal)
                                                          ) :
                                                      GestureDetector(
                                                          onTap: (){
                                                            navigateToScreen(context, FullScreenImageViewWidget(imageUrl: taskDetails.viewImage));
                                                          },
                                                          child: textWidget(title: AppString.viewImage, fontSize: width * 0.033,color: AppColors.secondaryColor,fontWeight: FontWeight.normal)
                                                      ),
                                                      taskDetails?.viewVideo == "" ? Container() :
                                                      GestureDetector(
                                                          onTap: () {
                                                            navigateToScreen(context, FullScreenYouTubeVideoPlayer(youTubeLink: taskDetails?.viewVideo ?? ""));
                                                            // navigateToScreen(context, FullScreenVideoPlayerWidget(videoUrl: taskDetails?.viewVideo ?? ""));
                                                          },
                                                          child: textWidget(title: AppString.viewVideo, fontSize: width * 0.033,color: AppColors.secondaryColor,fontWeight: FontWeight.normal)
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: [
                                                      taskDetails?.isCompleted == "0" ?
                                                      CircleAvatar(
                                                        radius: 12,
                                                        backgroundColor: AppColors.greyColor.withValues(alpha:0.2),
                                                        child: Icon(Icons.check,size: 16,color: AppColors.greyColor.withValues(alpha:0.4),),
                                                      ) :
                                                      CircleAvatar(
                                                        radius: 12,
                                                        backgroundColor: AppColors.primaryLightColor.withValues(alpha:0.99),
                                                        child: const Icon(Icons.check,size: 16,color: AppColors.whiteColor,),
                                                      ),
                                                      textWidget(title: "+${int.parse(taskDetails!.maxLimit) * int.parse(taskDetails.taskPoint)} points", fontSize: width * 0.033,color: AppColors.greenColor,fontWeight: FontWeight.normal),
                                                      // textWidget(title: "+${taskDetails?.taskPoint} points", fontSize: width * 0.033,color: AppColors.greenColor,fontWeight: FontWeight.normal),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 50),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 5,
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: IconButton(
                            onPressed: (){
                              navigateToPreviousScreen(context);
                            },
                            icon: const Icon(Icons.arrow_back_ios_rounded,size: 20)
                        ),
                      ),
                      // CircleAvatar(
                      //   child: IconButton(
                      //       onPressed: (){
                      //         navigateToScreen(context, HomeWorkDetailsScreen(challengeId: widget.challengeId,customerUserId: widget.customerUserId,trainerId: widget.trainerId,));
                      //       },
                      //       icon: const Icon(Icons.description_outlined,size: 20)
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }}
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/empty_list_widgets.dart';
import '../../../view_model/dashboard/homework/homework_view_model.dart';
import '../../widgets/shimmer_widgets/community_post_shimmer_widget.dart';


class LeaderBoardScreen extends StatefulWidget {
  final String challengeId, customerUserId,trainerId, taskName;
  const LeaderBoardScreen({super.key, required this.challengeId,required this.customerUserId,required this.trainerId,required this.taskName});

  @override
  State<LeaderBoardScreen> createState() => _LeaderBoardScreenState();
}

class _LeaderBoardScreenState extends State<LeaderBoardScreen> {
  GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final challengeLeaderBoardViewModel = context.watch<HomeWorkViewModel>();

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
                const Text("Leader Board Screen"),
                const Text("This page is coming soon! For now, please visit this page on a mobile device"),
              ],
            ),
          ),
        );
      }else{
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back_ios,)
            ),
            title: textWidget(title: AppString.leaderboard, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
            centerTitle: true,
          ),
          body:  SingleChildScrollView(
            child: Column(
              children: [
                challengeLeaderBoardViewModel.loading ? const ChallengeDescriptionWidget():
                Column(
                  children: [
                    Center(
                        child: textWidget(title: widget.taskName, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600)
                    ),
                    const SizedBox(height: 10),
                    challengeLeaderBoardViewModel.challengeLeaderBoardModel?.challengeTeamName == "" ? Container() :
                    Container(
                        width: screenWidth(context),
                        margin: const EdgeInsets.only(bottom: 5),
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 5),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                            colors: [
                              AppColors.greenShadowColor,
                              Theme.of(context).primaryColor,
                            ],
                          )
                      ),
                      child: Center(
                          child: textWidget(title: challengeLeaderBoardViewModel.challengeLeaderBoardModel?.challengeTeamName ?? "",color: AppColors.whiteColor, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600)
                      )
                    ),
                    ((challengeLeaderBoardViewModel.challengeLeaderBoardModel?.playerOfTheDay?.memberName ==  null)) ? Container() :
                    Card(
                      elevation: 1,
                      child: Container(
                        width: screenWidth(context),
                        padding: const EdgeInsets.symmetric(vertical: 11,horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 3,horizontal: 7),
                                  margin: const EdgeInsets.only(bottom: 3),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      gradient: LinearGradient(
                                        begin: Alignment.topRight,
                                        end: Alignment.bottomLeft,
                                        colors: [
                                          AppColors.greenShadowColor,
                                          Theme.of(context).primaryColor,
                                        ],
                                      )
                                  ),
                                  child: textWidget(title: AppString.playerOfTheDay,color: AppColors.whiteColor, fontSize: screenWidth(context) * 0.028, fontWeight: FontWeight.w600),
                                ),
                                textWidget(title: challengeLeaderBoardViewModel.challengeLeaderBoardModel?.playerOfTheDay!.memberName ?? "", fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(1),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Theme.of(context).primaryColor,
                                    AppColors.greenShadowColor,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: roundCircleProfileWidget(imageUrl:  challengeLeaderBoardViewModel.challengeLeaderBoardModel?.playerOfTheDay!.memberProfilePic ?? "", width: 40, height: 40),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Paginator.gridView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollPhysics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: screenWidth(context) >= 400 ? 2 : 3, crossAxisSpacing: 5, mainAxisSpacing: 10, childAspectRatio: (13/17),),
                  key: paginationGlobalKey,
                  pageLoadFuture: (int page) => challengeLeaderBoardViewModel.fetchChallengeLeaderBoardDetails(pageNo: page,customerUserId: widget.customerUserId, challengeId: widget.challengeId),
                  pageItemsGetter: challengeLeaderBoardViewModel.listItemsGetter,
                  listItemBuilder: challengeLeaderBoardBuilder,
                  loadingWidgetBuilder: () => CommunityPostShimmerWidget(widthRatio: screenWidth(context) * 0.3, heightRatio: 8, scrollDirection: Axis.vertical,),
                  errorWidgetBuilder: challengeLeaderBoardErrorWidgetMaker,
                  emptyListWidgetBuilder: challengeLeaderBoardEmptyListWidgetMaker,
                  totalItemsGetter: challengeLeaderBoardViewModel.totalPagesGetter,
                  pageErrorChecker: challengeLeaderBoardViewModel.pageErrorChecker,
                ),
              ],
            ),
          )
        );
      }}
    );
  }

  Widget challengeLeaderBoardBuilder(value, index) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  children: [
                    textWidget(title: value.memberRank, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
                    const SizedBox(height: 5),
                    svgWidget(context: context, svgImagePath: AppString.dropdownSvg),
                    const SizedBox(height: 5),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.greyColor.withValues(alpha:0.4)
                            ),
                            child: roundCircleProfileWidget(imageUrl: value.memberProfilePic, width: 50, height: 50)
                        ),
                        index == 0 ?
                        Positioned(
                            right: -23,
                            top: -23,
                            child: Transform.rotate(
                                angle: 0.15,
                                alignment: Alignment.topRight,
                                child: Image.asset(AppString.crownImg,width: 50)
                            )
                        ) : Container()
                      ],
                    ),
                    const SizedBox(height: 7),
                    SizedBox(width: screenWidth(context) * 0.3, child: Center(child: textWidget(title: value.memberName, fontSize: screenWidth(context) * 0.034, fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis,textAlign: TextAlign.center))),
                    textWidget(title: "${value.memberPoint} points",color: AppColors.greyColor, fontSize: screenWidth(context) * 0.028, fontWeight: FontWeight.w600),
                  ],
                ),
              ],
            )
          ],
        )
      ],
    );
  }


}

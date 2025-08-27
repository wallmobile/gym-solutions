import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/empty_list_widgets.dart';
import 'package:strong_kiddo/view/widgets/community/community_post_like_area.dart';
import 'package:strong_kiddo/view/widgets/shimmer_widgets/list_tile_shimmer_widget.dart';
import 'package:strong_kiddo/view_model/community/community_post_likes_view_model.dart';

class CommunityPostLikeScreen extends StatefulWidget {
  final String customerUserId,postId,trainerUserId;
  const CommunityPostLikeScreen({
    super.key,
    required this.customerUserId,
    required this.postId,
    required this.trainerUserId,
  });

  @override
  State<CommunityPostLikeScreen> createState() => _CommunityPostLikeScreenState();
}

class _CommunityPostLikeScreenState extends State<CommunityPostLikeScreen> {
  GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();
  CommunityPostLikesViewModel communityPostLikesViewModel = CommunityPostLikesViewModel();


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return LayoutBuilder(
        builder: (BuildContext ctx, BoxConstraints constraints) {
          if (constraints.maxWidth >= 600) {
            return const Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Like Screen"),
                    Text("This page is coming soon! For now, please visit this page on a mobile device"),
                  ],
                ),
              ),
            );
          } else {
            return Scaffold(
              appBar: appBarWidget(
                context: context,
                mainWidget: textWidget(title: AppString.likes, fontSize: screenWidth * 0.04,fontWeight: FontWeight.w600),
                elevation: 0,
                centerTitle: true,
                icon: Icons.arrow_back_ios_rounded,
                onPressed: () {
                  navigateToPreviousScreen(context);
                },
              ),
              body: Paginator.listView(
                key: paginationGlobalKey,
                pageLoadFuture: (int page) => communityPostLikesViewModel.fetchCommunityPostLikeDetails(page, widget.customerUserId,widget.postId, context),
                pageItemsGetter: communityPostLikesViewModel.listItemsGetter,
                listItemBuilder: listItemBuilder,
                loadingWidgetBuilder: () => ListTileShimmerWidget(widthRatio: screenWidth * 0.3, heightRatio: 10, scrollDirection: Axis.vertical, isMoreIconVisible: true, isTrailingButtonVisible: false,),
                errorWidgetBuilder: communityPostLikeErrorWidgetMaker,
                emptyListWidgetBuilder: communityPostLikeEmptyListWidgetMaker,
                totalItemsGetter: communityPostLikesViewModel.totalPagesGetter,
                pageErrorChecker: communityPostLikesViewModel.pageErrorChecker,
                scrollPhysics: const BouncingScrollPhysics(),
              ),
            );
          }}
    );
  }
  Widget listItemBuilder(value, int index) {
    return CommunityPostLikeArea(
      index: index,
      value: value,
      communityPostLikesViewModel: communityPostLikesViewModel,
      paginationGlobalKey: paginationGlobalKey,
    );
  }
}

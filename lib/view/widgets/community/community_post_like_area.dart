import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';

import '../../../utils/common_widgets.dart';
import '../../../view_model/community/community_post_likes_view_model.dart';
import '../../profile/customer_my_profile_screen.dart';

class CommunityPostLikeArea extends StatefulWidget {
  final int index;
  final value;
  final CommunityPostLikesViewModel communityPostLikesViewModel;
  final GlobalKey<PaginatorState> paginationGlobalKey;

  const CommunityPostLikeArea({
    super.key,
    required this.index,
    required this.value,
    required this.communityPostLikesViewModel,
    required this.paginationGlobalKey,
  });

  @override
  State<CommunityPostLikeArea> createState() => _CommunityPostLikeAreaState();
}

class _CommunityPostLikeAreaState extends State<CommunityPostLikeArea> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth >= 500 ?
    const SizedBox(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Like Screen"),
            Text("This page is coming soon! For now, please visit this page on a mobile device"),
          ],
        ),
      ),
    ): SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
            child: GestureDetector(
              onTap: (){
                navigateToScreen(context, CustomerMyProfileScreen(
                  trainerId: "",
                  trainerUserId: widget.value.memberUserId,
                  customerUserType: widget.value.memberType,
                  customerUserId: widget.value.memberUserId,
                    screenType: "navigateToOtherProfile",
                ));
                // navigateToScreen(context, CommunityProfileScreen(
                //   trainerId: "",
                //   customerUserType: widget.value.memberType,
                //   customerUserId: widget.value.memberUserId,
                // ));
              },
              child: Row(
                children: [
                  roundCircleProfileWidget(imageUrl: widget.value.memberProfilePic,width: 40,height: 40),
                  const SizedBox(width: 5),
                  textWidget(title: widget.value.memberName, fontSize: screenWidth * 0.038, fontWeight: FontWeight.w600),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}

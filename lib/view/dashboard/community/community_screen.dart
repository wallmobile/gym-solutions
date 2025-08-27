import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/community/add_new_post_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/widgets/shimmer_widgets/community_post_shimmer_widget.dart';
import 'package:strong_kiddo/view_model/community/community_view_model.dart';

import '../../../view_model/community/community_profile_view_model.dart';
import '../../profile/widgets/timeline_tile.dart';
import '../new_workout/widgets/empty_widget.dart';

class CommunityScreen extends StatefulWidget {
  final String customerUserId, trainerId;

  const CommunityScreen({
    super.key,
    required this.customerUserId,
    required this.trainerId,
  });

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final communityViewModel = Provider.of<CommunityViewModel>(context, listen: false);
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
    communityProfileViewModel.initData(customerUserId: widget.customerUserId, customerUserType: "Customer", trainerId: widget.trainerId);
    communityViewModel.apiCall(customerUserId: widget.customerUserId, context: context);
  }

  @override
  Widget build(BuildContext context) {
    final communityViewModel = Provider.of<CommunityViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.community, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          elevation: 0,
          centerTitle: true,
          onPressed: () {},
        ),
        body: RefreshIndicator(
          color: Theme.of(context).primaryColor,
          backgroundColor: AppColors.whiteColor,
          onRefresh: () => communityViewModel.onRefreshPage(widget.customerUserId, context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (communityViewModel.myTimeLineModel != null && communityViewModel.allPost.isNotEmpty)
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) => const SizedBox(height: 14),
                    itemCount: communityViewModel.allPost.length,
                    shrinkWrap: true,
                    controller: communityViewModel.controller,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final allPost = communityViewModel.allPost[index];
                      return TimelineTile(
                        trailingPopupMenu: PopupMenuButton(
                          position: PopupMenuPosition.under,
                          onSelected: (value) {
                            if (value == 'report') {
                              showDeletePopUp(
                                context: context,
                                onConfirm: () {
                                  Navigator.pop(context);
                                  communityViewModel.reportPost(allPost.postId, widget.customerUserId, context);
                                },
                                onCancel: () {
                                  Navigator.pop(context);
                                },
                                icon: Icons.report_problem,
                                title: AppString.report,
                                subTitle: AppString.reportPostMsg,
                              );
                            }
                            if (value == 'block') {
                              showDeletePopUp(
                                context: context,
                                onConfirm: () {
                                  Navigator.pop(context);
                                  communityViewModel.blockUser(allPost.postId, allPost.customerUserId, widget.customerUserId, context);
                                },
                                onCancel: () {
                                  Navigator.pop(context);
                                },
                                title: AppString.block,
                                icon: Icons.block,
                                subTitle: AppString.areYouSureBlockingUser.capitalizeFirst,
                              );
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'report',
                              child: Text(AppString.report, style: textStyle(color: Colors.redAccent)),
                            ),
                            PopupMenuItem(
                              value: 'block',
                              child: Text(AppString.block, style: textStyle(color: Colors.redAccent)),
                            ),
                          ],
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          icon: Icon(Icons.more_horiz_outlined, color: AppColors.instance.antiScaffoldColor, size: 24),
                        ),
                        allPost: allPost,
                        customerUserId: widget.customerUserId,
                      );
                    },
                  ),
                ),
              if (communityViewModel.myTimeLineModel == null || communityViewModel.allPost.isEmpty && communityViewModel.postLoading)
                Expanded(child: CommunityPostShimmerWidget(widthRatio: screenWidth(context) * 0.3, heightRatio: 8, scrollDirection: Axis.vertical)),
              if (communityViewModel.myTimeLineModel != null && communityViewModel.allPost.isEmpty && !communityViewModel.postLoading)
                EmptyWidget(title: AppString.noPost, imageSvg: AppString.postImg),
              if (communityViewModel.myTimeLineModel != null && communityViewModel.allPost.isNotEmpty && communityViewModel.isLoadingMore && communityViewModel.postLoading)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.grey,
                    ),
                  ),
                ),
              const SizedBox(height: 24),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          onPressed: () {
            Navigator.push(
              context,
              createTransition(
                AddNewPostScreen(
                  customerUserId: widget.customerUserId,
                  taskId: "",
                  challengeId: "",
                ),
              ),
            ).then((value) {
              communityViewModel.fetchCommunityHomePage(customerUserId: widget.customerUserId, context: context);
            });
          },
          backgroundColor: AppColors.primaryLightColor,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

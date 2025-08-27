import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/title_subtitle_widget.dart';
import 'package:strong_kiddo/view/profile/customer_edit_profile_screen.dart';
import 'package:strong_kiddo/view/widgets/copy_button.dart';
import 'package:strong_kiddo/view/widgets/shadow_container.dart';

import '../../view_model/community/community_profile_view_model.dart';
import '../dashboard/my_profile/fitness_form_screen.dart';
import '../widgets/shimmer_widgets/profile_shimmer_widget.dart';
import 'widgets/timeline_tile.dart';

class CustomerMyProfileScreen extends StatefulWidget {
  final String trainerId, customerUserType, customerUserId, trainerUserId, screenType;

  const CustomerMyProfileScreen({
    super.key,
    required this.trainerId,
    required this.customerUserType,
    required this.screenType,
    required this.customerUserId,
    required this.trainerUserId,
  });

  @override
  State<CustomerMyProfileScreen> createState() => _CustomerMyProfileScreenState();
}

class _CustomerMyProfileScreenState extends State<CustomerMyProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
    communityProfileViewModel.initData(customerUserId: widget.customerUserId, customerUserType: widget.customerUserType, trainerId: widget.trainerId);
    communityProfileViewModel.parallelApiCall(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Text(
            AppString.myProfile,
            style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          ),
          leading: Visibility(
            visible: widget.screenType != "nav_bar",
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new_outlined),
            ),
          ),
        ),
        body: SingleChildScrollView(
          controller: communityProfileViewModel.controller,
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: communityProfileViewModel.loading
              ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          roundCircleProfileWidget(imageUrl: communityProfileViewModel.communityProfileModel?.customerUserProfilePic ?? '', width: 70, height: 70),
                          const SizedBox(width: 10),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(communityProfileViewModel.communityProfileModel?.fullName ?? '-', style: textStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 4),
                              Text(communityProfileViewModel.communityProfileModel?.emailId ?? '-', style: textStyle(fontSize: 12, fontWeight: FontWeight.w400)),
                              const SizedBox(height: 4),
                              if (communityProfileViewModel.communityProfileModel != null && communityProfileViewModel.communityProfileModel!.customerGoal.isNotEmpty)
                                ShadowContainer(title: communityProfileViewModel.communityProfileModel?.customerGoal.nameCase ?? '-')
                            ],
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              navigateToScreen(context, CustomerEditProfileScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId, customerUserType: widget.customerUserType));
                            },
                            child: Icon(Icons.edit, color: AppColors.primaryLightColor, size: 24),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(border: Border.all(color: AppColors.instance.shadowColor), borderRadius: BorderRadius.circular(6)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              TitleSubtitle(
                                title: AppString.gender,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                titleFontWeight: FontWeight.w500,
                                subTitleFontWeight: FontWeight.w600,
                                subtitle: communityProfileViewModel.communityProfileModel?.customerUserGender.capitalizeFirst ?? '-',
                              ),
                              TitleSubtitle(
                                title: AppString.birthday,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                titleFontWeight: FontWeight.w500,
                                subTitleFontWeight: FontWeight.w600,
                                subtitle: communityProfileViewModel.communityProfileModel?.customerDob.capitalizeFirst ?? '',
                              ),
                              TitleSubtitle(
                                title: AppString.level,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                titleFontWeight: FontWeight.w500,
                                subTitleFontWeight: FontWeight.w600,
                                subtitle: communityProfileViewModel.communityProfileModel?.customerLevel.capitalizeFirst ?? '',
                              ),
                            ],
                          ),
                          Divider(color: AppColors.instance.shadowColor, height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              TitleSubtitle(
                                title: AppString.phoneNumber,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                titleFontWeight: FontWeight.w500,
                                subTitleFontWeight: FontWeight.w600,
                                subtitle: communityProfileViewModel.communityProfileModel?.customerPhoneNo.nameCase ?? '-',
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    AppString.referenceCode,
                                    style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w500),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(communityProfileViewModel.communityProfileModel?.customerMemberId ?? '-',
                                          style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w600)),
                                      const SizedBox(width: 6),
                                      CopyButton(text: communityProfileViewModel.communityProfileModel?.customerMemberId ?? '-'),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(border: Border.all(color: AppColors.instance.shadowColor), borderRadius: BorderRadius.circular(6)),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        onTap: () {
                          Navigator.push(context, createTransition(FitnessFormScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId, taskId: '', challengeId: ''))).then(
                            (value) async {
                              if (value != null && value.toString() == 'stored') {
                                await communityProfileViewModel.checkCustomerUserType(
                                  customerUserId: widget.customerUserId,
                                  customerUserType: widget.customerUserType,
                                  context: context,
                                  trainerUserId: widget.trainerUserId,
                                );
                              }
                            },
                          );
                        },
                        title: Text(AppString.viewFitnessForm, style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600)),
                        trailing: Icon(Icons.arrow_forward_ios_outlined, size: screenWidth(context) * .04, color: AppColors.instance.antiScaffoldColor),
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (communityProfileViewModel.myTimeLineModel != null && communityProfileViewModel.allPost.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(AppString.myTimeLine, style: textStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: LinearProgressIndicator(
                          color: AppColors.primaryLightColor,
                          backgroundColor: AppColors.instance.shadowColor,
                          value: .4,
                          minHeight: 2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ListView.separated(
                        separatorBuilder: (context, index) => const SizedBox(height: 14),
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: communityProfileViewModel.allPost.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          final allPost = communityProfileViewModel.allPost[index];
                          return TimelineTile(
                            trailingPopupMenu: PopupMenuButton(
                              position: PopupMenuPosition.under,
                              onSelected: (value) {
                                if (value == 'delete') {
                                  showDeletePopUp(
                                      context: context,
                                      onConfirm: () {
                                        Navigator.pop(context);
                                        communityProfileViewModel.deletePost(context: context, postId: allPost.postId);
                                      },
                                      onCancel: () {
                                        Navigator.pop(context);
                                      },
                                      title: AppString.deletePost,
                                      subTitle: AppString.areYouSureToDeletePost);
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text(
                                    AppString.deletePost,
                                    style: textStyle(color: Colors.redAccent),
                                  ),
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
                    ],
                    if (communityProfileViewModel.myTimeLineModel != null && communityProfileViewModel.allPost.isEmpty && !communityProfileViewModel.postLoading)
                      EmptyWidget(title: AppString.noPost, imageSvg: AppString.postImg),
                    if (communityProfileViewModel.isLoadingMore || communityProfileViewModel.postLoading)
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
      ),
    );
  }
}

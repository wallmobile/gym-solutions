import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipes_listing_screen.dart';
import 'package:strong_kiddo/view/profile/widgets/circular_avatar.dart';
import 'package:strong_kiddo/view/profile/widgets/timeline_tile.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/dashboard/coach_profile/coach_profile_view_model.dart';
import '../dashboard/new_workout/widgets/empty_widget.dart';
import '../dashboard/new_workout/widgets/layout_widget.dart';
import '../dashboard/new_workout/widgets/title_subtitle_widget.dart';
import '../widgets/full_screen_image_view_widget.dart';
import '../widgets/shimmer_widgets/block_shimmer_widget.dart';
import '../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../widgets/shimmer_widgets/profile_shimmer_widget.dart';

class CustomerMyCoachScreen extends StatefulWidget {
  final String trainerId, customerUserId;
  final String? trainerUserId;

  const CustomerMyCoachScreen({super.key, required this.trainerId, required this.customerUserId, this.trainerUserId});

  @override
  State<CustomerMyCoachScreen> createState() => _CustomerMyCoachScreenState();
}

class _CustomerMyCoachScreenState extends State<CustomerMyCoachScreen> with SingleTickerProviderStateMixin {
  final _tabs = [
    Tab(text: AppString.communityFeed),
    Tab(text: AppString.transformations),
  ];
  late TabController tabController = TabController(length: 2, vsync: this);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
  }

  Future initCall() async {
    final coachProfileViewModel = Provider.of<CoachProfileViewModel>(context, listen: false);
    if (CommonApiHelper.instance.trainerUserId.isEmpty) await CommonApiHelper.instance.customerTrainerUser(context: context, customerUserId: widget.customerUserId);
    Future.wait([
      coachProfileViewModel.fetchCoachProfileDetails(trainerId: widget.trainerId, context: context),
      coachProfileViewModel.myTimeLineApi(customerUserId: widget.trainerUserId ?? CommonApiHelper.instance.trainerUserId, customerUserType: "Trainer", context: context),
      coachProfileViewModel.fetchCoachTransformation(trainerId: widget.trainerId, context: context)
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final coachProfileViewModel = context.watch<CoachProfileViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Text(
            coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerName ?? "",
            style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          ),
          leading: Visibility(
            visible: true,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new_outlined),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: coachProfileViewModel.loading
              ? ProfileShimmerWidget(widthRatio: screenWidth(context), heightRatio: 45)
              : CustomScrollView(
            controller: coachProfileViewModel.controller,
            slivers: [
              SliverAppBar(
                expandedHeight: platFormHeight(context, .4) * .77,
                automaticallyImplyLeading: false,
                flexibleSpace: SingleChildScrollView(
                  child: Column(
                    children: [
                      Center(
                        child: CircularAvatarWidget(
                          radius: screenWidth(context) * .1,
                          height: screenWidth(context) * .2,
                          imageUrl: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerProfilePic ?? '',
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerName ?? '',
                        style: textStyle(fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 14),
                      TagWidget(
                        title: coachProfileViewModel.fitnessCenterTrainerProfileModel?.refernceCode ?? '-',
                        backgroundColor: AppColors.primaryLightColor.withValues(alpha:.1),
                        textColor: AppColors.primaryLightColor,
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerMotivationMsg ?? '-',
                        style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(border: Border.all(color: AppColors.instance.shadowColor), borderRadius: BorderRadius.circular(6)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  AppString.ratings,
                                  style: textStyle(fontSize: screenWidth(context) * .025, fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(height: 4),
                                AbsorbPointer(
                                  absorbing: true,
                                  child: RatingBar.builder(
                                    initialRating: coachProfileViewModel.fitnessCenterTrainerProfileModel?.trainerRating ?? 0.0,
                                    itemSize: 18,
                                    minRating: 0,
                                    glowRadius: 20,
                                    unratedColor: AppColors.greyColor.withValues(alpha:0.3),
                                    direction: Axis.horizontal,
                                    allowHalfRating: true,
                                    itemCount: 5,
                                    itemPadding: const EdgeInsets.symmetric(horizontal: 2),
                                    itemBuilder: (context, _) => const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    onRatingUpdate: (rating) {},
                                  ),
                                )
                              ],
                            ),
                            TitleSubtitle(
                              title: AppString.totalExperience,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              titleFontWeight: FontWeight.w500,
                              subTitleFontWeight: FontWeight.w600,
                              subTitleSize: 0.03,
                              subtitle: coachProfileViewModel.fitnessCenterTrainerProfileModel?.experience ?? "-",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: PersistentHeader(
                  height: 40,
                  child: Container(
                    width: screenWidth(context) * 0.9,
                    decoration: BoxDecoration(
                      color: isLightMode(context) ? Colors.grey.shade200 : AppColors.secondaryDarkColor.withValues(alpha:0.6),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: TabBar(
                      controller: tabController,
                      labelStyle: textStyle(fontSize: screenWidth(context) * .03, color: Colors.white, fontWeight: FontWeight.w600),
                      unselectedLabelStyle: textStyle(fontSize: screenWidth(context) * .03),
                      indicator: BoxDecoration(borderRadius: BorderRadius.circular(50), color: AppColors.primaryLightColor),
                      tabs: _tabs,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: platFormHeight(context, .57) * 1.5,
                  child: TabBarView(
                    controller: tabController,
                    clipBehavior: Clip.hardEdge,
                    children: [
                      Column(
                        children: [
                          if (coachProfileViewModel.myTimeLineModel != null && coachProfileViewModel.allPost.isEmpty && !coachProfileViewModel.postLoading) ...[
                            const SizedBox(height: 60),
                            EmptyWidget(title: AppString.noPost, imageSvg: AppString.postImg),
                          ],
                          if (coachProfileViewModel.allPost.isNotEmpty)
                            Expanded(
                              child: ListView.separated(
                                separatorBuilder: (context, index) => const SizedBox(height: 14),
                                itemCount: coachProfileViewModel.allPost.length,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, index) {
                                  final allPost = coachProfileViewModel.allPost[index];
                                  return TimelineTile(
                                    allPost: allPost,
                                    customerUserId: widget.customerUserId,
                                    trailingPopupMenu: SizedBox.shrink(),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                      transformationWidget(),
                    ],
                  ),
                ),
              ),
              if (coachProfileViewModel.postLoading)
                SliverToBoxAdapter(
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.grey,
                    ),
                  ),
                ),
              SliverToBoxAdapter(
                child: const SizedBox(height: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget transformationWidget() {
    final coachProfileViewModel = Provider.of<CoachProfileViewModel>(context);

    return coachProfileViewModel.isTransformationVisible
        ? Center(child: BlockShimmerWidget(widthRatio: screenWidth(context)))
        : coachProfileViewModel.customerTestimonialModel == null || coachProfileViewModel.customerTestimonialModel!.clientTestimonial!.isEmpty
        ? Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 60),
        EmptyWidget(title: AppString.noTransformations, imageSvg: AppString.postImg),
      ],
    )
        : Column(
      children: [
        const SizedBox(height: 80),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: coachProfileViewModel.customerTestimonialModel?.clientTestimonial!.length ?? 0,
          itemBuilder: (context, index) {
            final trainerTestimonialList = coachProfileViewModel.customerTestimonialModel?.clientTestimonial![index];
            return Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
                  border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor)),
              margin: const EdgeInsets.only(bottom: 8, right: 10, left: 10),
              child: Column(
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: GestureDetector(
                          onTap: () {
                            navigateToScreen(context, FullScreenImageViewWidget(imageUrl: trainerTestimonialList?.image ?? ""));
                          },
                          child: CachedNetworkImage(
                            fit: BoxFit.fill,
                            width: screenWidth(context),
                            imageUrl: trainerTestimonialList?.image ?? "",
                            placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context) * 0.9, heightRatio: 200),
                            errorWidget: (context, url, error) => Image.asset(AppString.noImageFound),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: -12,
                        child: Container(
                            width: screenWidth(context),
                            color: AppColors.blackColor.withValues(alpha:0.5),
                            child: Center(
                                child: Container(
                                    margin: const EdgeInsets.only(right: 16),
                                    child: textWidget(
                                        title: trainerTestimonialList?.clientName ?? "", fontSize: screenWidth(context) * 0.045, color: AppColors.whiteColor, fontWeight: FontWeight.w600)))),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Column(
                    children: [
                      Column(
                        children: [
                          textWidget(title: trainerTestimonialList?.subTitle ?? "", fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w600, textAlign: TextAlign.center),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Divider(),
                          ),
                          textWidget(
                              title: trainerTestimonialList?.title ?? "",
                              fontSize: screenWidth(context) * 0.038,
                              color: AppColors.secondaryColor,
                              fontWeight: FontWeight.w600,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
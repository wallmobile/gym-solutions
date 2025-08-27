import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/diet/diet_plans_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/progress_analysis_screen.dart';
import 'package:strong_kiddo/view/dashboard/homework/homework_screen.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/half_border_container.dart';
import 'package:strong_kiddo/view/dashboard/my_profile/transformation_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/dashboard/offers/offers_screen.dart';
import 'package:strong_kiddo/view/dashboard/trackers/water_target_screen.dart';
import 'package:strong_kiddo/view/dashboard/workout/workout_plans_screen.dart';
import 'package:strong_kiddo/view/profile/customer_my_coach_screen.dart';
import 'package:strong_kiddo/view/widgets/calorie_circular_progress_bar.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/offers/offers_view_model.dart';

import '../../../utils/utils.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import '../../glucose_tracker/glucose_tracker_screen.dart';
import '../../habit_tracker/habit_tracker_screen.dart';
import '../../set_goal/set_goal_screen.dart';
import '../../widgets/error_widget.dart';
import '../../widgets/full_screen_image_view_widget.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/home_screen_shimmer_widget.dart';
import '../../widgets/video_player_widget.dart';
import '../articles/articles_screen.dart';
import '../homework/homework_listing_screen.dart';
import '../measurement/client_measurement_screen.dart';
import '../new_workout/my_workout_plan_screen.dart';
import '../new_workout/widgets/home_workout_timer.dart';
import '../new_workout/workout_tracker_screen.dart';
import '../recipes/recipe_detail_screen.dart';
import '../recipes/recipes_listing_screen.dart';
import '../trackers/weight_target_screen.dart';
import 'my_drawer.dart';

class HomeScreen extends StatefulWidget {
  final String customerUserId, trainerId;

  const HomeScreen(
      {super.key, required this.customerUserId, required this.trainerId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  String myApiKey = "";

  bool isBetrFit() {
    //return appConfig!.apiKey == AppString.offerBetrFitApiKey || myApiKey == AppString.offerBetrFitApiKey;
    return false;
  }

  Future initCall() async {
    final prefs = await SharedPreferences.getInstance();
    final homeScreenViewModel =
        Provider.of<HomeScreenViewModel>(context, listen: false);
    final offerViewModel = Provider.of<OffersViewModel>(context, listen: false);
    final workoutViewModel =
        Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    workoutViewModel.customerUserId = widget.customerUserId;
    homeScreenViewModel.initIds(
        customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    offerViewModel.initData(
        customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    await homeScreenViewModel.featuresCheckApiCall(
        customerUserId: widget.customerUserId, context: context);

    myApiKey = (prefs.getString("FITNESS_CENTER_PAYLOAD") == null ||
            prefs.getString("FITNESS_CENTER_PAYLOAD")!.isEmpty)
        ? appConfig!.apiKey!
        : prefs.getString("FITNESS_CENTER_PAYLOAD") ?? "";
    AppHelper.isCustomerBlocked
        ? Container()
        : nextScreenReplace(context, ErrorWidgetScreen());
    Future.wait([
      homeScreenViewModel.getCurrentUserDetails(),
      homeScreenViewModel.sendTokenToServer(
          customerUserId: widget.customerUserId, context: context),
      workoutViewModel.customerSetGoalRecord(context: context),
      homeScreenViewModel
          .fetchHomeScreenDetails(
              customerUserId: widget.customerUserId, context: context)
          .then((value) {
        workoutViewModel.initData(context: context);
        homeScreenViewModel.couponHomepage(
            context: context,
            callCDSAPi: homeScreenViewModel.homeScreenModel!.callCDSApi);
      }),
    ]);
  }

  @override
  void dispose() {
    final homeScreenViewModel =
        Provider.of<HomeScreenViewModel>(context, listen: false);
    homeScreenViewModel.videoController.dispose();
    super.dispose();
  }

  var scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.of(context).size.width;
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    final offerViewModel = context.watch<OffersViewModel>();
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        key: scaffoldKey,
        drawer: MyDrawer(
            trainerId: homeScreenViewModel.homeScreenModel == null
                ? ""
                : homeScreenViewModel.homeScreenModel!.trainerId,
            customerUserId: widget.customerUserId,
            name:
                "${homeScreenViewModel.customerFirstName} ${homeScreenViewModel.customerLastName}",
            emailId: homeScreenViewModel.customerEmailId,
            profilePic: homeScreenViewModel.customerProfilePic),
        backgroundColor: /*appConfig!.appName == AppString.strongKiddo ||
                appConfig!.appName == AppString.fitForLife
            ? AppColors.scaffoldColor
            :*/ null,
        extendBodyBehindAppBar:
            (homeScreenViewModel.homeScreenModel?.sponsored != null &&
                    homeScreenViewModel.homeScreenModel!.sponsored.isEmpty)
                ? false
                : true,
        appBar: AppBar(
          title: textWidget(
              title: AppHelper.appBarTitle,
              fontSize: screenWidth(context) * 0.042,
              fontWeight: FontWeight.w600),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () {
              scaffoldKey.currentState?.openDrawer();
            },
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: SvgPicture.asset(
                AppString.menuAltSvg,
                colorFilter: ColorFilter.mode(
                    AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
              ),
            ),
          ),
        ),
        body: RefreshIndicator(
          color: Theme.of(context).primaryColor,
          backgroundColor: AppColors.whiteColor,
          onRefresh: () => initCall(),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (homeScreenViewModel.contentLoaded) ...[
                  Builder(builder: (context) {
                    return Stack(
                      children: [
                        if ((isBetrFit() ||
                                homeScreenViewModel
                                        .homeScreenModel!.callCDSApi ==
                                    "1") &&
                            homeScreenViewModel.selectedContent != null)
                          /*GestureDetector(
                            onTap: () {
                              Utils.launchUrlINAppBrowser(homeScreenViewModel.selectedContent?.offerLink ?? "");
                            },
                            child: HomePageVideoPlayer(),
                          )
                        else*/
                          GestureDetector(
                            onTap: () {
                              Utils.launchUrlINAppBrowser(homeScreenViewModel
                                      .couponHomePage!
                                      .carouselContent
                                      .first
                                      .offerLink ??
                                  "");
                            },
                            child: ImageTile(
                              image: homeScreenViewModel.couponHomePage!
                                      .carouselContent.first.offerImage ??
                                  '',
                              height: screenOriginalHeight(context) * .55,
                              width: double.maxFinite,
                              fit: BoxFit.fill,
                            ),
                          ),
                        GestureDetector(
                          onTap: () {
                            Utils.launchUrlINAppBrowser(homeScreenViewModel
                                    .couponHomePage!
                                    .carouselContent
                                    .first
                                    .offerLink ??
                                "");
                          },
                          child: Container(
                            height: screenOriginalHeight(context) * .55,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.transparent,
                                  Colors.transparent,
                                  Colors.transparent,
                                  AppColors.instance.scaffoldBack
                                      .withValues(alpha: .1),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (homeScreenViewModel.couponHomePage != null &&
                            homeScreenViewModel
                                    .couponHomePage!.carouselContent.length >
                                1)
                          Positioned(
                            bottom: 6,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: CarouselSlider.builder(
                                itemCount: homeScreenViewModel
                                    .couponHomePage!.carouselContent.length,
                                itemBuilder: (context, index, realIndex) {
                                  return SizedBox.shrink();
                                },
                                options: CarouselOptions(
                                  autoPlay: true,
                                  aspectRatio: 5,
                                  enableInfiniteScroll: true,
                                  animateToClosest: true,
                                  viewportFraction:
                                      PlatformUtils.isMobile ? 0.3 : 0.26,
                                  initialPage: homeScreenViewModel
                                              .couponHomePage!
                                              .carouselContent
                                              .length >
                                          1
                                      ? 1
                                      : 0,
                                  autoPlayAnimationDuration: Duration(
                                      seconds: homeScreenViewModel
                                              .videoController
                                              .value
                                              .duration
                                              .inSeconds +
                                          10),
                                  onPageChanged: (index, reason) {
                                    homeScreenViewModel
                                        .onCarouselPageChanged(index);
                                  },
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  }),
                  const SizedBox(height: 15),
                  (homeScreenViewModel.couponHomePage != null &&
                          homeScreenViewModel
                                  .couponHomePage!.carouselContent.length >
                              1)
                      ? Center(
                          child: SizedBox(
                            height: 6,
                            child: ListView.builder(
                              itemCount: homeScreenViewModel
                                  .couponHomePage!.carouselContent.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final selected =
                                    homeScreenViewModel.selectedIndex;
                                bool isSelected = selected == index;
                                return GestureDetector(
                                  onTap: () {
                                    homeScreenViewModel
                                        .onCarouselPageChanged(index);
                                  },
                                  child: Container(
                                    width: isSelected ? 12 : 6,
                                    margin: EdgeInsets.symmetric(horizontal: 2),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primaryLightColor
                                          : Colors.grey,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        )
                      : Container(),
                ] else ...[
                  SizedBox(height: 36)
                ],
                if (homeScreenViewModel.loading)
                  const HomeScreenShimmerWidget(),
                if (!homeScreenViewModel.loading) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppHelper.isCurrentLevelBlockVisible == 0
                            ? Container()
                            : Container(
                                width: screenWidth(context),
                                margin:
                                    const EdgeInsets.only(bottom: 8, top: 4),
                                child: SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 7, horizontal: 5),
                                        decoration: BoxDecoration(
                                          color: AppColors.whiteColor,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    textWidget(
                                                        title: AppString
                                                            .currentLevel,
                                                        fontSize: screenWidth(
                                                                context) *
                                                            0.045,
                                                        color: AppColors
                                                            .blackColor,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                    const SizedBox(height: 5),
                                                    SizedBox(
                                                      width:
                                                          screenWidth(context) *
                                                              0.75,
                                                      child:
                                                          LinearPercentIndicator(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        animation: true,
                                                        animationDuration: 1000,
                                                        progressColor:
                                                            Theme.of(context)
                                                                .primaryColor,
                                                        backgroundColor:
                                                            Theme.of(context)
                                                                .primaryColor
                                                                .withValues(
                                                                    alpha: 0.2),
                                                        lineHeight: 8,
                                                        percent: homeScreenViewModel
                                                            .getCurrentChallengeLevelValue(),
                                                        barRadius: const Radius
                                                            .circular(5),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 5),
                                                    textWidget(
                                                        title: homeScreenViewModel
                                                            .customerChallengeLevel,
                                                        fontSize: screenWidth(
                                                                context) *
                                                            0.035,
                                                        color:
                                                            AppColors.greyColor,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                  ],
                                                ),
                                                const SizedBox(height: 3),
                                                Image.asset(
                                                    homeScreenViewModel
                                                        .getCurrentChallengeLevelImage(),
                                                    width: 50),
                                              ],
                                            ),
                                            const SizedBox(height: 3),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    textWidget(
                                                        title:
                                                            AppString.nextLevel,
                                                        fontSize: screenWidth(
                                                                context) *
                                                            0.04,
                                                        color: AppColors
                                                            .blackColor,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                    textWidget(
                                                      title: homeScreenViewModel
                                                          .getNextChallengeLevelDescription(),
                                                      fontSize:
                                                          screenWidth(context) *
                                                              0.035,
                                                      color:
                                                          AppColors.greyColor,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ],
                                                ),
                                                Expanded(
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      Image.asset(
                                                          homeScreenViewModel
                                                              .getNextChallengeLevelImage(),
                                                          width: 50),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                        AppHelper.isClassesBlockVisible == 0
                            ? Container()
                            : const SizedBox(height: 10),
                        AppHelper.isClassesBlockVisible == 0
                            ? Container()
                            : Container(
                                width: screenWidth(context),
                                margin: const EdgeInsets.only(bottom: 8),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: isLightMode(context)
                                          ? AppColors.whiteColor
                                          : AppColors.secondaryDarkColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: isLightMode(context)
                                              ? AppColors.borderColor
                                                  .withValues(alpha: 0.7)
                                              : AppColors.secondaryDarkColor,
                                          blurRadius: 12,
                                          spreadRadius: 2,
                                          offset: const Offset(0, 4),
                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(10)),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      textWidget(
                                          title: AppString.classes,
                                          fontSize:
                                              screenWidth(context) * 0.045,
                                          fontWeight: FontWeight.w600),
                                      const SizedBox(height: 4),
                                      textWidget(
                                          title:
                                              "${AppString.totalClassesCompleted} - ${AppHelper.totalClasses}",
                                          fontSize:
                                              screenWidth(context) * 0.035,
                                          fontWeight: FontWeight.normal),
                                    ],
                                  ),
                                ),
                              )
                      ],
                    ),
                  ),
                  homeScreenViewModel.homeScreenModel?.sponsored != null &&
                          homeScreenViewModel.homeScreenModel!.sponsored.isEmpty
                      ? Container(height: 24)
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: CarouselSlider(
                            options: CarouselOptions(
                              autoPlay: homeScreenViewModel
                                          .homeScreenModel?.sponsored.length ==
                                      1
                                  ? false
                                  : true,
                              autoPlayAnimationDuration:
                                  const Duration(milliseconds: 800),
                              enlargeCenterPage: true,
                              height: MediaQuery.of(context).size.height * 0.42,
                              enableInfiniteScroll: true,
                              viewportFraction: 0.99999,
                              enlargeStrategy: CenterPageEnlargeStrategy.scale,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  homeScreenViewModel.topBannerIndex = index;
                                });
                              },
                            ),
                            items: homeScreenViewModel
                                    .homeScreenModel?.sponsored
                                    .map((blog) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return GestureDetector(
                                          onTap: () {
                                            homeScreenViewModel
                                                .navigateToDifferentScreen(
                                              link: blog.type,
                                              linkId: blog.blogId,
                                              customerUserId:
                                                  widget.customerUserId,
                                              trainerId: homeScreenViewModel
                                                  .homeScreenModel!.trainerId,
                                              context: context,
                                            );
                                          },
                                          child: cachedNetworkImageWidget(
                                              imageUrl: blog.blogImage,
                                              context: context));
                                    },
                                  );
                                }).toList() ??
                                [],
                          ),
                        ),
                  homeScreenViewModel.homeScreenModel?.sponsored != null &&
                          homeScreenViewModel.homeScreenModel!.sponsored.isEmpty
                      ? Container(height: 20)
                      : homeScreenViewModel.homeScreenModel?.sponsored.length ==
                              1
                          ? Container()
                          : Center(
                              child: Container(
                                margin: const EdgeInsets.only(top: 5),
                                child: AnimatedSmoothIndicator(
                                  activeIndex:
                                      homeScreenViewModel.topBannerIndex,
                                  count: homeScreenViewModel
                                          .homeScreenModel?.sponsored.length ??
                                      0,
                                  effect: ExpandingDotsEffect(
                                      activeDotColor:
                                          AppColors.primaryLightColor,
                                      dotHeight: 3,
                                      dotWidth: 15,
                                      radius: 50),
                                ),
                              ),
                            ),
                  //  ------------------------- Quick Actions Section Start --------------------------------------
                  AppHelper.isActionItemsVisible == 0
                      ? Container()
                      : homeScreenViewModel.homeScreenModel?.actionItems !=
                                  null &&
                              homeScreenViewModel
                                  .homeScreenModel!.actionItems.isEmpty
                          ? Container()
                          : Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              margin: const EdgeInsets.only(top: 15),
                              height: 50,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemCount: homeScreenViewModel
                                        .homeScreenModel?.actionItems.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final actionItems = homeScreenViewModel
                                      .homeScreenModel?.actionItems[index];
                                  return GestureDetector(
                                    onTap: () {
                                      homeScreenViewModel
                                          .navigateToDifferentScreen(
                                              link: actionItems.link,
                                              linkId: actionItems.linkId,
                                              customerUserId:
                                                  widget.customerUserId,
                                              trainerId: homeScreenViewModel
                                                  .homeScreenModel!.trainerId,
                                              context: context);
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(left: 12),
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                right: 8, top: 5, bottom: 5),
                                            child: Card(
                                              elevation: 5,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5)),
                                              child: SizedBox(
                                                child: SizedBox(
                                                  height: 38,
                                                  child: Center(
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 45,
                                                              top: 5,
                                                              bottom: 5,
                                                              right: 15),
                                                      child: textWidget(
                                                          title:
                                                              actionItems!.text,
                                                          fontSize: screenWidth(
                                                                  context) *
                                                              0.035,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: -10,
                                            top: 2,
                                            child: CircleAvatar(
                                              backgroundColor:
                                                  AppColors.primaryLightColor,
                                              radius: 23,
                                              child: roundCircleProfileWidget(
                                                imageUrl: actionItems.icon,
                                                width: 20,
                                                navigate: false,
                                                height: 20,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                  //  ------------------------- Quick Actions Section End ---------------------------------------
                  //  ------------------------- Offers Section Start ---------------------------------------
                  (/*isBetrFit() ||*/homeScreenViewModel.homeScreenModel !=null &&
                          homeScreenViewModel.homeScreenModel?.callCDSApi ==
                              "1")
                      ? GestureDetector(
                          onTap: () {
                            navigateToScreen(
                                context,
                                OffersScreen(
                                  callCDSApi: homeScreenViewModel
                                      .homeScreenModel!.callCDSApi,
                                ));
                          },
                          child: Container(
                            margin: const EdgeInsets.only(
                                top: 20, right: 16, left: 16),
                            padding: EdgeInsets.symmetric(vertical: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.offerCardLightBlueColor,
                                  AppColors.offerCardLightBlueColor,
                                  AppColors.offerCardGradientBlueColor,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Builder(builder: (context) {
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      textWidget(
                                        title: AppString.offersAndCoupons,
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      SizedBox(height: 10),
                                      ElevatedButton(
                                        onPressed: () {
                                          navigateToScreen(
                                              context,
                                              OffersScreen(
                                                callCDSApi: homeScreenViewModel
                                                    .homeScreenModel!
                                                    .callCDSApi,
                                              ));
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                        ),
                                        child: Text(
                                          AppString.checkYourOffers,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      )
                                    ],
                                  ),
                                  Image.asset(
                                    AppString.giftImg,
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.fill,
                                  )
                                ],
                              );
                            }),
                          ),
                        )
                      : Container(),

                  //  ------------------------- Offers Section End ---------------------------------------

                  //  ------------------------- Live Session Section Start --------------------------------------
                  AppHelper.isLiveSessionsVisible == 0
                      ? Container()
                      : homeScreenViewModel.homeScreenModel?.liveSessions !=
                                  null &&
                              homeScreenViewModel
                                  .homeScreenModel!.liveSessions.isEmpty
                          ? Container()
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              child: ListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: homeScreenViewModel
                                        .homeScreenModel?.liveSessions.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final liveSessionsDetails =
                                      homeScreenViewModel
                                          .homeScreenModel?.liveSessions[index];
                                  return liveSessionsDetails == null
                                      ? SizedBox.shrink()
                                      : Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(height: 16),
                                            textWidget(
                                                title: AppString.liveSession,
                                                fontSize: screenWidth(context) *
                                                    0.043,
                                                fontWeight: FontWeight.w600),
                                            ShadowContainer(
                                              margin: EdgeInsets.symmetric(
                                                  vertical: 16),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 10),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .primaryLightColor,
                                                      ),
                                                    ),
                                                    child: ListTile(
                                                      leading: Image.asset(
                                                          AppString.liveImg,
                                                          width: 40),
                                                      contentPadding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 2),
                                                      title: textWidget(
                                                        title:
                                                            liveSessionsDetails
                                                                .sessionName,
                                                        fontSize: screenWidth(
                                                                context) *
                                                            0.035,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                      trailing: SizedBox(
                                                        width: screenWidth(
                                                                context) *
                                                            .25,
                                                        height: 48,
                                                        child:
                                                            SquareFilledButton(
                                                          title:
                                                              AppString.joinNow,
                                                          padding:
                                                              EdgeInsets.zero,
                                                          onTap: () {
                                                            Utils.launchUrlUtils(
                                                                liveSessionsDetails
                                                                    .externalLink);
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      textWidget(
                                                        title: AppString
                                                            .scheduleBy,
                                                        fontSize: screenWidth(
                                                                context) *
                                                            0.035,
                                                        color:
                                                            AppColors.greyColor,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                      GestureDetector(
                                                        onTap: () {},
                                                        child: textWidget(
                                                          title: homeScreenViewModel
                                                              .getSessionMonthAndDay(
                                                                  liveSessionsDetails
                                                                      .sessionStartTime),
                                                          fontSize: screenWidth(
                                                                  context) *
                                                              0.035,
                                                          color: AppColors
                                                              .primaryLightColor,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      roundCircleProfileWidget(
                                                          imageUrl:
                                                              liveSessionsDetails
                                                                  .trainerProfilePic,
                                                          width: 30,
                                                          height: 30),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      textWidget(
                                                        title:
                                                            "${liveSessionsDetails.trainerFirstName} ${liveSessionsDetails.trainerLastName}",
                                                        fontSize: screenWidth(
                                                                context) *
                                                            0.035,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                      Expanded(
                                                          child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          textWidget(
                                                            title: homeScreenViewModel
                                                                .getSessionTimeAndPeriod(
                                                                    liveSessionsDetails
                                                                        .sessionStartTime),
                                                            fontSize: screenWidth(
                                                                    context) *
                                                                0.035,
                                                            color: AppColors
                                                                .primaryLightColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ],
                                                      )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        );
                                },
                              ),
                            ),
                  homeScreenViewModel.homeScreenModel?.challenges != null &&
                          homeScreenViewModel
                              .homeScreenModel!.challenges.isEmpty
                      ? Container()
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  textWidget(
                                      title: homeScreenViewModel
                                          .challengesTitleName,
                                      fontSize: screenWidth(context) * 0.043,
                                      fontWeight: FontWeight.w600),
                                  GestureDetector(
                                      onTap: () {
                                        navigateToScreen(
                                            context,
                                            HomeWorkListingScreen(
                                              customerUserId:
                                                  widget.customerUserId,
                                              trainerId: homeScreenViewModel
                                                  .homeScreenModel!.trainerId,
                                            ));
                                      },
                                      child: textWidget(
                                          title: AppString.seeAll,
                                          fontSize:
                                              screenWidth(context) * 0.039,
                                          color: AppColors.primaryLightColor,
                                          fontWeight: FontWeight.normal)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                height: 180,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: homeScreenViewModel
                                          .homeScreenModel?.challenges.length ??
                                      0,
                                  itemBuilder: (context, index) {
                                    final challengesDetails =
                                        homeScreenViewModel
                                            .homeScreenModel?.challenges[index];
                                    return SizedBox(
                                      width: homeScreenViewModel.homeScreenModel
                                                  ?.challenges.length ==
                                              1
                                          ? screenWidth(context) * 0.983
                                          : screenWidth(context) * 0.85,
                                      child: Card(
                                        child: GestureDetector(
                                          onTap: () {
                                            navigateToScreen(
                                                context,
                                                HomeWorkScreen(
                                                    challengeId:
                                                        challengesDetails.id,
                                                    customerUserId:
                                                        widget.customerUserId,
                                                    trainerId:
                                                        homeScreenViewModel
                                                            .homeScreenModel!
                                                            .trainerId));
                                          },
                                          child: cachedNetworkImageWidget(
                                              imageUrl:
                                                  challengesDetails!.image,
                                              context: context),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                  const SizedBox(height: 5),
                  AppHelper.isFundamentalAspectVisible == 0
                      ? Container()
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Card(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        AppString.aspect1Img,
                                        width: 60,
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Image.asset(
                                        AppString.aspect2Img,
                                        width: 60,
                                      ),
                                      const SizedBox(width: 15),
                                      Image.asset(
                                        AppString.aspect3Img,
                                        width: 60,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  textWidget(
                                    title: AppString.ourFundamentalAspects,
                                    fontSize: screenWidth(context) * 0.043,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                  //  ------------------------- Coach Section Start --------------------------------------
                  if (AppHelper.isOtherHomePageSectionVisible == 0)
                    Container()
                  else
                    SizedBox(
                      child: Column(
                        children: [
                          (homeScreenViewModel.homeScreenModel?.trainerId ==
                                      "" &&
                                  AppHelper.hideCoachCard)
                              ? Container()
                              : Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      textWidget(
                                          title: AppString.myCoach,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                      GestureDetector(
                                        onTap: () {
                                          navigateToScreen(
                                              context,
                                              CustomerMyCoachScreen(
                                                  trainerId: homeScreenViewModel
                                                      .homeScreenModel!
                                                      .trainerId,
                                                  customerUserId:
                                                      widget.customerUserId));
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.only(top: 5),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: isLightMode(context)
                                                    ? AppColors.greyColor
                                                        .withValues(alpha: 0.3)
                                                    : AppColors
                                                        .primaryLightColor),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Container(
                                                  width: 50,
                                                  margin: const EdgeInsets.only(
                                                      right: 10),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    child: CachedNetworkImage(
                                                      imageUrl: homeScreenViewModel
                                                              .homeScreenModel
                                                              ?.trainerProfilePic ??
                                                          "",
                                                      fit: BoxFit.fill,
                                                      width:
                                                          screenWidth(context),
                                                      placeholder: (context,
                                                              url) =>
                                                          ContainerDeskTopShimmerWidget(
                                                              widthRatio:
                                                                  screenWidth(
                                                                      context),
                                                              heightRatio: 50),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          Image.asset(
                                                              AppString
                                                                  .noProfileImg,
                                                              fit: BoxFit.fill),
                                                    ),
                                                  )),
                                              textWidget(
                                                  title: homeScreenViewModel
                                                          .homeScreenModel
                                                          ?.trainerName ??
                                                      "",
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                              Expanded(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    CircleAvatar(
                                                        backgroundColor: AppColors
                                                            .primaryLightColor,
                                                        radius: 18,
                                                        child: IconButton(
                                                            onPressed: () {
                                                              navigateToScreen(
                                                                  context,
                                                                  CustomerMyCoachScreen(
                                                                      trainerId: homeScreenViewModel
                                                                          .homeScreenModel!
                                                                          .trainerId,
                                                                      customerUserId:
                                                                          widget
                                                                              .customerUserId));
                                                            },
                                                            icon: const Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                size: 18,
                                                                color: AppColors
                                                                    .whiteColor)))
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                          //  ------------------------- Coach Section End --------------------------------------

                          //  ------------------------- Tracker Section Start ------------------------------------
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            child: Column(
                              children: [
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    textWidget(
                                        title: AppString.trackYourGoal,
                                        fontSize: screenWidth(context) * .04,
                                        fontWeight: FontWeight.w600),
                                    const Spacer(),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                ShadowContainer(
                                  padding: EdgeInsets.symmetric(vertical: 8),
                                  spreadRadius: .5,
                                  blurRadius: 4,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          CalorieCircularProgressBar(
                                            chartData: [
                                              ChartData(
                                                  x: AppString.caloriesBurnt,
                                                  y: homeScreenViewModel
                                                      .workoutPercentage,
                                                  color: AppColors
                                                      .blueProgressColor),
                                              ChartData(
                                                  x: AppString.caloriesConsumed,
                                                  y: homeScreenViewModel
                                                      .dietPercentage,
                                                  color: AppColors
                                                      .greenProgressColor),
                                            ],
                                            maxValue: homeScreenViewModel
                                                .greaterCalorie,
                                          ),
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                navigateToScreen(
                                                    context,
                                                    DietPlansScreen(
                                                        customerUserId: widget
                                                            .customerUserId,
                                                        trainerId:
                                                            homeScreenViewModel
                                                                .homeScreenModel!
                                                                .trainerId));
                                              },
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  _buildCalorieInfo(
                                                    onTap: () =>
                                                        navigateToScreen(
                                                            context,
                                                            DietPlansScreen(
                                                              customerUserId: widget
                                                                  .customerUserId,
                                                              trainerId:
                                                                  homeScreenViewModel
                                                                      .homeScreenModel!
                                                                      .trainerId,
                                                            )),
                                                    icon: AppString
                                                        .nutritionLogoSvg,
                                                    endIcon: AppString
                                                        .workoutArrowSvg,
                                                    endIconColor: AppColors
                                                        .primaryLightColor,
                                                    label: AppString
                                                        .caloriesConsumed,
                                                    value:
                                                        "${homeScreenViewModel.homeScreenModel?.targetConsumptionCal} ${AppString.kcal}",
                                                    count: homeScreenViewModel
                                                        .dietConsumed
                                                        .toStringAsFixed(0),
                                                    percent: homeScreenViewModel
                                                        .dietPercentage,
                                                  ),
                                                  const SizedBox(height: 16),
                                                  _buildCalorieInfo(
                                                    onTap: () =>
                                                        navigateToScreen(
                                                            context,
                                                            WorkoutTrackerScreen(
                                                              customerUserId: widget
                                                                  .customerUserId,
                                                              trainerId:
                                                                  homeScreenViewModel
                                                                      .homeScreenModel!
                                                                      .trainerId,
                                                              trackerDate:
                                                                  DateTime
                                                                      .now(),
                                                            )),
                                                    icon: AppString
                                                        .workoutLogoSvg,
                                                    endIcon: AppString
                                                        .workoutArrowSvg,
                                                    endIconColor: AppColors
                                                        .secondaryColor,
                                                    label:
                                                        AppString.caloriesBurnt,
                                                    value:
                                                        "${homeScreenViewModel.homeScreenModel?.targetBurnCal} ${AppString.kcal}",
                                                    count: homeScreenViewModel
                                                        .workoutTotal
                                                        .toStringAsFixed(0),
                                                    percent: homeScreenViewModel
                                                        .workoutPercentage,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (homeScreenViewModel.dietTotal < 1 ||
                                          homeScreenViewModel.workoutConsumed <
                                              1 ||
                                          CommonApiHelper
                                              .instance.goalEnded) ...[
                                        Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: SquareFilledButton(
                                            onTap: () {
                                              navigateToScreen(
                                                  context,
                                                  const SetGoalScreen(
                                                    isSignUpFlow: false,
                                                    isCouponAssigned: false,
                                                  ));
                                            },
                                            color: AppColors.primaryLightColor,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 6),
                                            borderRadius: 25,
                                            textColor: Colors.white,
                                            title: AppString.startFitnessGoal,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                if (workoutViewModel.startWorkoutLoading &&
                                    workoutViewModel.checkoutTime.isEmpty) ...[
                                  const SizedBox(height: 16),
                                  ShimmerContainer(
                                    height: 300,
                                    width: double.maxFinite,
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                if (workoutViewModel.checkoutTime.isNotEmpty &&
                                    !workoutViewModel.startWorkoutLoading) ...[
                                  SizedBox(height: screenWidth(context) * .06),
                                  HomeWorkoutTimer(
                                    workoutTrackerViewModel: workoutViewModel,
                                    padding: EdgeInsets.zero,
                                    comingFromHome: true,
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                SizedBox(height: screenWidth(context) * .04),
                                if (homeScreenViewModel.workoutConsumed > 1 &&
                                    !CommonApiHelper.instance.goalEnded &&
                                    workoutViewModel.setGoalData != null)
                                  GestureDetector(
                                    onTap: () {
                                      navigateToScreen(
                                        context,
                                        ProgressAnalysisScreen(
                                          customerUserId: widget.customerUserId,
                                          trainerId: homeScreenViewModel
                                              .homeScreenModel!.trainerId,
                                          isGoalSet: true,
                                        ),
                                      );
                                    },
                                    child: Stack(
                                      children: [
                                        Column(
                                          children: [
                                            SizedBox(
                                                height: screenWidth(context) *
                                                    .044),
                                            HalfBorderContainer(
                                              padding: EdgeInsets.all(14),
                                              backgroundColor: Theme.of(context)
                                                  .scaffoldBackgroundColor,
                                              child: Column(
                                                children: [
                                                  Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: TagWidget(
                                                      title:
                                                          '${workoutViewModel.setGoalData?.completePercentage}%',
                                                      borderRadius: 20,
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 4),
                                                      backgroundColor: AppColors
                                                          .primaryLightColor,
                                                      textColor:
                                                          AppColors.whiteColor,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  LinearProgressIndicator(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    color: AppColors
                                                        .primaryLightColor,
                                                    minHeight: 6,
                                                    backgroundColor: AppColors
                                                        .primaryLightColor
                                                        .withValues(alpha: .1),
                                                    value: workoutViewModel
                                                            .setGoalData
                                                            ?.completeValue ??
                                                        0.0,
                                                  ),
                                                  const SizedBox(height: 18),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child:
                                                            _buildCalorieInfo(
                                                          icon: AppString
                                                              .doubleArrowSvg,
                                                          label: AppString
                                                              .workoutSessions,
                                                          iconSize: screenWidth(
                                                                  context) *
                                                              .1,
                                                          count: workoutViewModel
                                                                  .setGoalData
                                                                  ?.workoutCompletedDaysCount ??
                                                              '-',
                                                          value: workoutViewModel
                                                                  .setGoalData
                                                                  ?.minWorkoutSessions ??
                                                              '-',
                                                          color: AppColors
                                                              .secondaryColor,
                                                          percent: 0,
                                                          onTap: () {},
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child:
                                                            _buildCalorieInfo(
                                                          icon: AppString
                                                              .doubleArrowSvg,
                                                          label: AppString
                                                              .totalDays,
                                                          iconSize: screenWidth(
                                                                  context) *
                                                              .1,
                                                          value: '',
                                                          count: workoutViewModel
                                                                  .setGoalData
                                                                  ?.goalAchieveDays ??
                                                              '-',
                                                          color: AppColors
                                                              .primaryLightColor,
                                                          percent: 0,
                                                          onTap: () {},
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                      height:
                                                          screenWidth(context) *
                                                              .08),
                                                  Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: SquareIconButton(
                                                      onTap: () {
                                                        navigateToScreen(
                                                          context,
                                                          ProgressAnalysisScreen(
                                                            customerUserId: widget
                                                                .customerUserId,
                                                            trainerId:
                                                                homeScreenViewModel
                                                                    .homeScreenModel!
                                                                    .trainerId,
                                                            isGoalSet: true,
                                                          ),
                                                        );
                                                      },
                                                      prefix: false,
                                                      iconSize: 18,
                                                      gap: 2,
                                                      icon:
                                                          Icons.arrow_right_alt,
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical: 6),
                                                      color: AppColors
                                                          .blueProgressColor
                                                          .withValues(
                                                              alpha: .1),
                                                      borderRadius: 20,
                                                      title: AppString
                                                          .viewAnalysis,
                                                      iconColor: AppColors
                                                          .instance.buttonColor,
                                                      textColor: AppColors
                                                          .instance.buttonColor,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        Align(
                                          alignment: Alignment.topCenter,
                                          child: ShaderMask(
                                            blendMode: BlendMode.srcIn,
                                            shaderCallback: (bounds) {
                                              return LinearGradient(
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                                colors: [
                                                  AppColors.primaryLightColor,
                                                  AppColors.secondaryColor,
                                                ],
                                              ).createShader(bounds);
                                            },
                                            child: SvgPicture.asset(
                                              AppString.homeDecorSvg,
                                              width: screenWidth(context) * .5,
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.topCenter,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                                0, 8, 0, 0),
                                            child: Text(
                                              AppString.myFitnessGoal,
                                              style: textStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize:
                                                      screenWidth(context) *
                                                          .03,
                                                  color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                          if (homeScreenViewModel.homeScreenModel != null &&
                              homeScreenViewModel.homeScreenModel!
                                  .customScreenImg.isNotEmpty &&
                              homeScreenViewModel
                                      .homeScreenModel!.customScreenImg.length >
                                  5)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Image.network(
                                    homeScreenViewModel
                                        .homeScreenModel!.customScreenImg,
                                    height: MediaQuery.of(context).size.height *
                                        0.4,
                                    fit: BoxFit.fill,
                                    width: screenWidth(context),
                                  )),
                            ),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 14),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      navigateToScreen(
                                          context,
                                          WaterTargetScreen(
                                            trainerId: homeScreenViewModel
                                                .homeScreenModel!.trainerId,
                                            customerUserId:
                                                widget.customerUserId,
                                            challengeId: "",
                                            taskId: "",
                                          ));
                                    },
                                    child: ShadowContainer(
                                      padding: EdgeInsets.all(10),
                                      spreadRadius: .5,
                                      blurRadius: 2,
                                      borderRadius: 5,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              textWidget(
                                                  title: AppString.water,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500),
                                              Image.asset(AppString.glassImg,
                                                  width: 18),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          textWidget(
                                            title: homeScreenViewModel
                                                        .homeScreenModel
                                                        ?.waterConsumedToday
                                                        .contains("L") ??
                                                    false
                                                ? homeScreenViewModel
                                                    .homeScreenModel!
                                                    .waterConsumedToday
                                                : "${homeScreenViewModel.homeScreenModel?.waterConsumedToday ?? ''} L",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5,
                                                        horizontal: 7),
                                                decoration: BoxDecoration(
                                                    color: AppColors
                                                        .secondaryColor
                                                        .withValues(alpha: 0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                child: textWidget(
                                                    title: AppString.addWater,
                                                    fontSize:
                                                        screenWidth(context) *
                                                            0.027,
                                                    color: AppColors
                                                        .secondaryColor,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              CircleAvatar(
                                                radius: 15,
                                                backgroundColor:
                                                    AppColors.secondaryColor,
                                                child: SvgPicture.asset(
                                                  AppString.graphSvg,
                                                  colorFilter:
                                                      const ColorFilter.mode(
                                                          AppColors.whiteColor,
                                                          BlendMode.srcIn),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: ShadowContainer(
                                    padding: EdgeInsets.all(10),
                                    spreadRadius: .5,
                                    blurRadius: 2,
                                    borderRadius: 5,
                                    child: GestureDetector(
                                      onTap: () {
                                        navigateToScreen(
                                            context,
                                            WeightTargetScreen(
                                              trainerId: homeScreenViewModel
                                                  .homeScreenModel!.trainerId,
                                              customerUserId:
                                                  widget.customerUserId,
                                              currentWeight: homeScreenViewModel
                                                  .homeScreenModel!
                                                  .currentWeightInKg,
                                            ));
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              textWidget(
                                                  title: AppString.weight,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500),
                                              Image.asset(AppString.weightImg,
                                                  width: 28),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            children: [
                                              textWidget(
                                                title:
                                                    "${homeScreenViewModel.currentWeightInKg} kg",
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5,
                                                        horizontal: 7),
                                                decoration: BoxDecoration(
                                                    color: AppColors
                                                        .secondaryColor
                                                        .withValues(alpha: 0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                child: textWidget(
                                                    title:
                                                        AppString.updateWeight,
                                                    fontSize:
                                                        screenWidth(context) *
                                                            0.027,
                                                    color: AppColors
                                                        .secondaryColor,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              CircleAvatar(
                                                radius: 15,
                                                backgroundColor:
                                                    AppColors.secondaryColor,
                                                child: SvgPicture.asset(
                                                  AppString.graphSvg,
                                                  colorFilter:
                                                      const ColorFilter.mode(
                                                          AppColors.whiteColor,
                                                          BlendMode.srcIn),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //  ------------------------- Tracker Section End --------------------------------------
                          //  ------------------------- Workout Section Start -------------------------------------
                          AppHelper.isWorkoutPlanVisible == 0
                              ? Container()
                              : quickActionCard(
                                  imagePath: AppString.workoutImg,
                                  title: AppString.trackYourWorkout,
                                  context: context,
                                  onTap: () {
                                    navigateToScreen(
                                        context,
                                        WorkoutPlansScreen(
                                            customerUserId:
                                                widget.customerUserId));
                                  },
                                  onIconTap: () {
                                    navigateToScreen(
                                        context,
                                        WorkoutPlansScreen(
                                            customerUserId:
                                                widget.customerUserId));
                                  }),
                          //  ------------------------- Workout Section End --------------------------------------
                          AppHelper.isWorkoutPlanVisible == 0
                              ? Container()
                              : const SizedBox(height: 14),

                          //  ------------------------- Trackers Section Start --------------------------------------
                          AppHelper.habitTracker == 0
                              ? Container()
                              : quickActionCard(
                                  imagePath: AppString.diaryImg,
                                  title: AppString.habitTracker,
                                  context: context,
                                  onTap: () {
                                    navigateToScreen(
                                        context,
                                        HabitTrackerScreen(
                                            customerUserId:
                                                widget.customerUserId,
                                            trainerId: homeScreenViewModel
                                                .homeScreenModel!.trainerId));
                                  },
                                  onIconTap: () {
                                    navigateToScreen(
                                        context,
                                        HabitTrackerScreen(
                                            customerUserId:
                                                widget.customerUserId,
                                            trainerId: homeScreenViewModel
                                                .homeScreenModel!.trainerId));
                                  }),
                          const SizedBox(height: 10),
                          quickActionCard(
                              imagePath: AppString.glucose,
                              title: AppString.glucoseTracker,
                              context: context,
                              onTap: () {
                                navigateToScreen(
                                    context,
                                    GlucoseTrackerScreen(
                                        customerUserId: widget.customerUserId,
                                        trainerId: homeScreenViewModel
                                            .homeScreenModel!.trainerId));
                              },
                              onIconTap: () {
                                navigateToScreen(
                                    context,
                                    GlucoseTrackerScreen(
                                        customerUserId: widget.customerUserId,
                                        trainerId: homeScreenViewModel
                                            .homeScreenModel!.trainerId));
                              }),
                          const SizedBox(height: 10),
                          AppHelper.isMeasurementVisible == 0
                              ? Container()
                              : quickActionCard(
                                  imagePath: AppString.measurementsImg,
                                  title: AppString.myMeasurement,
                                  context: context,
                                  onTap: () {
                                    navigateToScreen(
                                        context,
                                        ClientMeasurementScreen(
                                          customerUserId: widget.customerUserId,
                                          trainerId: homeScreenViewModel
                                              .homeScreenModel!.trainerId,
                                        ));
                                  },
                                  onIconTap: () {
                                    navigateToScreen(
                                        context,
                                        ClientMeasurementScreen(
                                          customerUserId: widget.customerUserId,
                                          trainerId: homeScreenViewModel
                                              .homeScreenModel!.trainerId,
                                        ));
                                  }),
                          //  ------------------------- Trackers Section End ---------------------------------
                          //  ------------------------- Articles Section End ---------------------------------
                          quickActionCard(
                              imagePath: AppString.articlesImg,
                              title: AppString.articles,
                              context: context,
                              onTap: () {
                                navigateToScreen(
                                    context,
                                    ArticlesScreen(
                                        customerUserId: widget.customerUserId,
                                        trainerId: homeScreenViewModel
                                            .homeScreenModel!.trainerId));
                              },
                              onIconTap: () {
                                navigateToScreen(
                                    context,
                                    ArticlesScreen(
                                        customerUserId: widget.customerUserId,
                                        trainerId: homeScreenViewModel
                                            .homeScreenModel!.trainerId));
                              }),
                          //  ------------------------- Articles Section End ---------------------------------

                          //  ------------------------- Offers Section Start ---------------------------------
                          // /* AppHelper.isOfferVisible == false
                          //      ? Container()
                          //      : */(!offerViewModel.offersLoaded)
                          //          ? Container()
                          //          : Container(
                          //              margin: EdgeInsets.symmetric(vertical: 14),
                          //              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          //              child: Column(
                          //                mainAxisSize: MainAxisSize.min,
                          //                crossAxisAlignment: CrossAxisAlignment.start,
                          //                children: [
                          //                  Row(
                          //                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                    children: [
                          //                      textWidget(title: AppString.offers, fontSize: 16, fontWeight: FontWeight.w600),
                          //                      GestureDetector(
                          //                        onTap: () {
                          //                          navigateToScreen(context, OffersScreen());
                          //                        },
                          //                        child: textWidget(title: AppString.seeAll, fontSize: 14, color: AppColors.primaryLightColor, fontWeight: FontWeight.normal),
                          //                      ),
                          //                    ],
                          //                  ),
                          //                  const SizedBox(height: 18),
                          //                  CarouselSlider.builder(
                          //                    itemCount: offerViewModel.offerContent.length,
                          //                    itemBuilder: (context, index, realIndex) {
                          //                      final model = offerViewModel.offerContent[index];
                          //                      return GestureDetector(
                          //                        onTap: () {
                          //                          navigateToScreen(context, OfferDetailsScreen(content: model));
                          //                        },
                          //                        child: Padding(
                          //                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          //                          child: ClipRRect(
                          //                            borderRadius: BorderRadius.circular(10),
                          //                            child: ImageTile(
                          //                              image: model.offerImage,
                          //                              fit: BoxFit.fill,
                          //                              width: double.maxFinite,
                          //                            ),
                          //                          ),
                          //                        ),
                          //                      );
                          //                    },
                          //                    options: CarouselOptions(
                          //                      autoPlay: true,
                          //                      aspectRatio: 2,
                          //                      viewportFraction: .8,
                          //                      clipBehavior: Clip.none,
                          //                      enableInfiniteScroll: true,
                          //                      initialPage: offerViewModel.offerContent.length > 1 ? 1 : 0,
                          //                    ),
                          //                  ),
                          //                ],
                          //              ),
                          //            ),
                          //  //  ------------------------- Offres Section End ---------------------------------

                          //  ------------------------- Recipes Section Start ---------------------------------
                          AppHelper.isRecipesVisible == 0
                              ? Container()
                              : homeScreenViewModel
                                              .homeScreenModel?.recipesList !=
                                          null &&
                                      homeScreenViewModel
                                          .homeScreenModel!.recipesList.isEmpty
                                  ? Container()
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 8),
                                      child: Column(
                                        children: [
                                          const SizedBox(height: 14),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              textWidget(
                                                  title: AppString.recipes,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600),
                                              GestureDetector(
                                                onTap: () {
                                                  navigateToScreen(
                                                      context,
                                                      RecipesListingScreen(
                                                        customerUserId: widget
                                                            .customerUserId,
                                                        trainerId:
                                                            homeScreenViewModel
                                                                .homeScreenModel!
                                                                .trainerId,
                                                      ));
                                                },
                                                child: textWidget(
                                                    title: AppString.seeAll,
                                                    fontSize: 14,
                                                    color: AppColors
                                                        .primaryLightColor,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          SizedBox(
                                            height: 202,
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  const BouncingScrollPhysics(),
                                              scrollDirection: Axis.horizontal,
                                              itemCount: homeScreenViewModel
                                                      .homeScreenModel
                                                      ?.recipesList
                                                      .length ??
                                                  0,
                                              itemBuilder: (context, index) {
                                                final recipesListDetails =
                                                    homeScreenViewModel
                                                        .homeScreenModel
                                                        ?.recipesList[index];
                                                return GestureDetector(
                                                  onTap: () {
                                                    navigateToScreen(
                                                        context,
                                                        RecipeDetailScreen(
                                                            masterItemId:
                                                                recipesListDetails
                                                                    .masterItemId,
                                                            showFavorite:
                                                                false));
                                                  },
                                                  child: SizedBox(
                                                    width:
                                                        screenWidth(context) *
                                                            0.55,
                                                    child: Card(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Center(
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          4),
                                                              child:
                                                                  CachedNetworkImage(
                                                                imageUrl:
                                                                    recipesListDetails!
                                                                        .image,
                                                                fit: BoxFit
                                                                    .cover,
                                                                height: 127,
                                                                width:
                                                                    screenWidth(
                                                                        context),
                                                                placeholder: (context,
                                                                        url) =>
                                                                    ContainerDeskTopShimmerWidget(
                                                                        widthRatio:
                                                                            screenWidth(
                                                                                context),
                                                                        heightRatio:
                                                                            120),
                                                                errorWidget: (context,
                                                                        url,
                                                                        error) =>
                                                                    Image.asset(
                                                                        AppString
                                                                            .noImageFound,
                                                                        height:
                                                                            125),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 10,
                                                                    left: 5,
                                                                    right: 8),
                                                            child: Column(
                                                              children: [
                                                                recipesListDetails
                                                                        .itemName
                                                                        .isEmpty
                                                                    ? Container()
                                                                    : Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.start,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.center,
                                                                        children: [
                                                                          Image
                                                                              .asset(
                                                                            recipesListDetails.isVeg == "1"
                                                                                ? AppString.vegImg
                                                                                : AppString.nonVegImg,
                                                                            width:
                                                                                15,
                                                                          ),
                                                                          const SizedBox(
                                                                              width: 5),
                                                                          SizedBox(
                                                                            width:
                                                                                screenWidth(context) * 0.4,
                                                                            child:
                                                                                textWidget(
                                                                              title: recipesListDetails.itemName,
                                                                              fontSize: 16,
                                                                              fontWeight: FontWeight.w500,
                                                                              overflow: TextOverflow.ellipsis,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                const SizedBox(
                                                                    height: 7),
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    recipesListDetails.calories ==
                                                                            "0"
                                                                        ? Container()
                                                                        : Image.asset(
                                                                            AppString
                                                                                .kcalImg,
                                                                            width:
                                                                                14),
                                                                    const SizedBox(
                                                                        width:
                                                                            5),
                                                                    recipesListDetails.calories ==
                                                                            "0"
                                                                        ? Container()
                                                                        : textWidget(
                                                                            title:
                                                                                "${recipesListDetails.calories} ${AppString.kcal}",
                                                                            fontSize:
                                                                                12,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                          ),
                                                                    recipesListDetails
                                                                            .prepTime
                                                                            .isEmpty
                                                                        ? Container()
                                                                        : Expanded(
                                                                            child:
                                                                                Row(
                                                                              mainAxisAlignment: MainAxisAlignment.end,
                                                                              children: [
                                                                                Image.asset(
                                                                                  AppString.timeImg,
                                                                                  width: 12,
                                                                                ),
                                                                                const SizedBox(width: 5),
                                                                                textWidget(
                                                                                  title: "${recipesListDetails.prepTime} ${AppString.min}",
                                                                                  fontSize: 14,
                                                                                  fontWeight: FontWeight.w500,
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                          //  ------------------------- Recipes Section End ---------------------------------

                          //  ------------------------- Secondary Banner Section Start -------------------
                          homeScreenViewModel
                                          .homeScreenModel?.secondaryBanners !=
                                      null &&
                                  homeScreenViewModel
                                      .homeScreenModel!.secondaryBanners.isEmpty
                              ? Container()
                              : Container(
                                  height: 200,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 8),
                                  margin: const EdgeInsets.only(top: 18),
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    physics: const BouncingScrollPhysics(),
                                    padding: EdgeInsets.zero,
                                    scrollDirection: Axis.horizontal,
                                    itemCount: homeScreenViewModel
                                            .homeScreenModel
                                            ?.secondaryBanners
                                            .length ??
                                        0,
                                    itemBuilder: (context, index) {
                                      final secondaryBanners =
                                          homeScreenViewModel.homeScreenModel
                                              ?.secondaryBanners[index];
                                      return GestureDetector(
                                        onTap: () {
                                          homeScreenViewModel
                                              .navigateFromSecondaryBanner(
                                                  type: secondaryBanners.type,
                                                  customerUserId:
                                                      widget.customerUserId,
                                                  trainerId: homeScreenViewModel
                                                      .homeScreenModel!
                                                      .trainerId,
                                                  context: context,
                                                  linkId:
                                                      secondaryBanners.blogId);
                                        },
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(right: 10),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            child: CachedNetworkImage(
                                              imageUrl:
                                                  secondaryBanners!.blogImage,
                                              fit: BoxFit.fill,
                                              placeholder: (context, url) =>
                                                  ContainerDeskTopShimmerWidget(
                                                      widthRatio:
                                                          screenWidth(context),
                                                      heightRatio: 300),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Container(),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                          const SizedBox(height: 24),
                          //  ------------------------- Secondary Banner Section End --------------------------------------
                          //  ------------------------- Transformation Section Start -----------------------------------
                          homeScreenViewModel.homeScreenModel?.transformation !=
                                      null &&
                                  homeScreenViewModel
                                      .homeScreenModel!.transformation.isEmpty
                              ? Container()
                              : Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          textWidget(
                                              title: AppString.transformations,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600),
                                          GestureDetector(
                                              onTap: () {
                                                navigateToScreen(
                                                    context,
                                                    TransformationScreen(
                                                        customerUserId: widget
                                                            .customerUserId,
                                                        trainerId:
                                                            widget.trainerId));
                                              },
                                              child: textWidget(
                                                  title: AppString.seeAll,
                                                  fontSize: 14,
                                                  color: AppColors
                                                      .primaryLightColor,
                                                  fontWeight:
                                                      FontWeight.normal)),
                                        ],
                                      ),
                                      ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const BouncingScrollPhysics(),
                                          padding: EdgeInsets.zero,
                                          itemCount: homeScreenViewModel
                                                  .homeScreenModel
                                                  ?.transformation
                                                  .length ??
                                              0,
                                          itemBuilder: (context, index) {
                                            final transformationDetails =
                                                homeScreenViewModel
                                                    .homeScreenModel
                                                    ?.transformation[index];
                                            return Container(
                                              margin: const EdgeInsets.only(
                                                  top: 10),
                                              child: Card(
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                elevation: 2,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          navigateToScreen(
                                                              context,
                                                              FullScreenImageViewWidget(
                                                                imageUrl:
                                                                    transformationDetails
                                                                        .image,
                                                              ));
                                                        },
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(4),
                                                          child:
                                                              CachedNetworkImage(
                                                            imageUrl:
                                                                transformationDetails!
                                                                    .image,
                                                            fit: BoxFit.fill,
                                                            width: screenWidth(
                                                                context),
                                                            placeholder: (context,
                                                                    url) =>
                                                                ContainerDeskTopShimmerWidget(
                                                                    widthRatio:
                                                                        screenWidth(
                                                                            context),
                                                                    heightRatio:
                                                                        200),
                                                            errorWidget: (context,
                                                                    url,
                                                                    error) =>
                                                                Image.asset(
                                                                    AppString
                                                                        .noImageFound,
                                                                    fit: BoxFit
                                                                        .fill),
                                                          ),
                                                        ),
                                                      ),
                                                      ListTile(
                                                        dense: true,
                                                        contentPadding:
                                                            EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        10),
                                                        title: textWidget(
                                                            title:
                                                                transformationDetails
                                                                    .title,
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        subtitle: Text(
                                                          transformationDetails
                                                              .subTitle,
                                                          style: textStyle(
                                                              fontSize: 13,
                                                              color: AppColors
                                                                  .primaryLightColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                        ),
                                                        trailing: roundCircleProfileWidget(
                                                            imageUrl:
                                                                transformationDetails
                                                                    .trainerImage,
                                                            width: 40,
                                                            height: 40),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                    ],
                                  ),
                                ),
                          //  ------------------------- Transformation Section End --------------------------------
                          //  ------------------------- Refer Section Start ---------------------------------------
                          homeScreenViewModel.homeScreenModel?.referMsg == ""
                              ? Container()
                              : Center(
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 10,
                                        left: 10,
                                        top: 40,
                                        bottom: 15),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14),
                                    width: screenWidth(context) * 0.8,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.primaryLightColor
                                                .withValues(alpha: 0.7))),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Positioned(
                                            top: -12,
                                            left: 70,
                                            child: Container(
                                                color: isLightMode(context)
                                                    ? AppColors.whiteColor
                                                    : AppColors
                                                        .primaryDarkColor,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                child: textWidget(
                                                    title: homeScreenViewModel
                                                            .homeScreenModel
                                                            ?.referTitle ??
                                                        "",
                                                    fontSize:
                                                        screenWidth(context) *
                                                            0.05,
                                                    fontWeight:
                                                        FontWeight.w600))),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 15, bottom: 5),
                                          child: Center(
                                              child: Column(
                                            children: [
                                              textWidget(
                                                  title: homeScreenViewModel
                                                          .homeScreenModel
                                                          ?.referDesc ??
                                                      "",
                                                  fontSize:
                                                      screenWidth(context) *
                                                          0.038,
                                                  fontWeight: FontWeight.normal,
                                                  textAlign: TextAlign.center),
                                              Container(
                                                  height: 33,
                                                  margin: const EdgeInsets.only(
                                                      top: 5, bottom: 5),
                                                  child:
                                                      customElevatedButtonIcon(
                                                          label:
                                                              AppString.share,
                                                          icon: FontAwesomeIcons
                                                              .telegram,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          context: context,
                                                          onPressed: () {
                                                            Utils().shareToSocial(
                                                                message: homeScreenViewModel
                                                                        .homeScreenModel
                                                                        ?.referMsg ??
                                                                    "");
                                                          })),
                                            ],
                                          )),
                                        ),
                                        Positioned(
                                            top: -42,
                                            left: -40,
                                            child: Image.asset(
                                                AppString.referImg,
                                                width: 90)),
                                        Positioned(
                                            bottom: -20,
                                            right: -27,
                                            child: Image.asset(
                                                AppString.thumbImg,
                                                width: 50)),
                                      ],
                                    ),
                                  ),
                                ),
                          //  ------------------------- Refer Section End ---------------------------------------
                          //  ------------------------- Quote Section Start ------------------------------------
                          const SizedBox(height: 14),
                          Center(
                            child: SvgPicture.asset(
                              AppString.quoteSvg,
                              colorFilter: ColorFilter.mode(
                                isLightMode(context)
                                    ? AppColors.primaryLightColor
                                    : AppColors.whiteColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Column(
                              children: [
                                SizedBox(
                                  width: screenWidth(context) * 0.53,
                                  child: textWidget(
                                    title: AppString.quote,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                  child: textWidget(
                                    title: AppString.quoteAuth,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //  ------------------------- Quote Section End ------------------------------------
                        ],
                      ),
                    ),
                  const SizedBox(height: 24),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalorieInfo({
    required String icon,
    String? endIcon,
    required String label,
    required String value,
    required String count,
    Color? color,
    Color? endIconColor,
    required double percent,
    double? iconSize,
    required Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            icon,
            height: iconSize ?? screenWidth(context) * .07,
            colorFilter:
                color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null,
          ),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: count,
                      style: textStyle(
                          color: AppColors.instance.antiScaffoldColor,
                          fontWeight: FontWeight.w600,
                          fontSize: screenWidth(context) * .043),
                    ),
                    TextSpan(
                      text: value.isNotEmpty ? "/$value" : "",
                      style: textStyle(
                          color: AppColors.instance.labelColor,
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth(context) * .025),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 2,
                style: textStyle(
                  color: AppColors.instance.antiScaffoldColor
                      .withValues(alpha: .7),
                  fontWeight: FontWeight.w500,
                  fontSize: 10,
                ).copyWith(
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          if (endIcon != null) ...[
            const SizedBox(width: 14),
            CircleAvatar(
              radius: 13,
              backgroundColor: AppColors.greyColor.withValues(alpha: 0.2),
              child: Icon(Icons.arrow_forward,
                  size: 16, color: AppColors.instance.antiScaffoldColor),
            ),
          ],
        ],
      ),
    );
  }
}

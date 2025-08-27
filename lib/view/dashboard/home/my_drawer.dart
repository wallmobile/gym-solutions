import 'package:cached_network_image/cached_network_image.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:day_night_switcher/day_night_switcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/dashboard/my_profile/account_setting_screen.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/view/dashboard/home/notifications_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/webview_screen.dart';
import 'package:strong_kiddo/view/dashboard/my_profile/select_language_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/widgets/full_screen_image_view_widget.dart';
import 'package:strong_kiddo/view/widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';

import '../../../network/network_manager.dart';
import '../../../theme/theme_changer.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/community/community_profile_view_model.dart';
import '../../profile/customer_my_profile_screen.dart';
import '../../set_goal/set_goal_screen.dart';
import '../classes/classes_screen.dart';
import '../diary/client_diary_screen.dart';
import '../membership_plan/membership_plan_screen.dart';
import '../membership_plan/my_subscription_screen.dart';
import '../my_profile/fitness_form_screen.dart';
import '../my_profile/programs_screen.dart';
import 'about_us_screen.dart';
import 'feedback_complaints_screen.dart';
import 'normal_bottom_navigation_bar.dart';

class MyDrawer extends StatefulWidget {
  final String trainerId, customerUserId, name, profilePic, emailId;
  const MyDrawer({
    super.key,
    required this.trainerId,
    required this.customerUserId,
    required this.name,
    required this.profilePic,
    required this.emailId,
  });

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    final communityProfileViewModel = context.watch<CommunityProfileViewModel>();
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    final themeChanger = Provider.of<ThemeChanger>(context);

    return SafeArea(
      child: Drawer(
        elevation: 0,
        width: screenWidth(context) * .9,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: communityProfileViewModel.selectedImageExtension != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.memory(communityProfileViewModel.selectedImageInBytes!, height: 40, width: 40, fit: BoxFit.cover),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: GestureDetector(
                              onTap: () {
                                navigateToScreen(context, FullScreenImageViewWidget(imageUrl: widget.profilePic));
                              },
                              child: CachedNetworkImage(
                                imageUrl: widget.profilePic,
                                fit: BoxFit.cover,
                                width: 40,
                                height: 40,
                                placeholder: (context, url) => const ContainerDeskTopShimmerWidget(widthRatio: 50, heightRatio: 50),
                                errorWidget: (context, url, error) => Image.asset(AppString.noProfileImg),
                              ),
                            ),
                          ),
                  ),
                  const SizedBox(width: 7),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget(title: widget.name.split(' ').toSet().toList().join(' '), fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis),
                      textWidget(title: widget.emailId, fontSize: 12, fontWeight: FontWeight.normal, overflow: TextOverflow.ellipsis),
                    ],
                  )
                ],
              ),
              const Divider(),
              const SizedBox(height: 6),
              AppHelper.isViewProfileVisible == 1
                  ? listTileWidget(
                      onTap: () {
                        Navigator.push(
                            context,
                            createTransition(CustomerMyProfileScreen(
                              trainerId: widget.trainerId,
                              customerUserType: "Customer",
                              customerUserId: widget.customerUserId,
                              trainerUserId: widget.customerUserId,
                              screenType: "MyProfileScreen",
                            ))).then(
                          (value) => homeScreenViewModel.getCurrentUserDetails(),
                        );
                      },
                      leadingIcon: CarbonIcons.user_avatar,
                      title: AppString.viewMyProfile,
                      context: context)
                  : Container(),
              listTileWidget(
                  onTap: () {
                    navigateToScreen(context, NotificationScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId));
                  },
                  leadingIcon: CarbonIcons.notification_new,
                  title: AppString.notifications,
                  context: context),
              AppHelper.isProgramVisible == 1
                  ? listTileWidget(
                      onTap: () {
                        navigateToScreen(context, ProgramsScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, programId: ""));
                      },
                      leadingIcon: CarbonIcons.group_presentation,
                      title: AppString.myPrograms,
                      context: context)
                  : Container(),

              AppHelper.isMySubscriptionVisible == 1
                  ? listTileWidget(
                      onTap: () {
                        navigateToScreen(context, MembershipPlanScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, isCustomerPlans: true));
                      },
                      leadingIcon: CarbonIcons.list_dropdown,
                      title: AppString.membershipPlans,
                      context: context)
                  : Container(),

              AppHelper.isMembershipPlansVisible == 1
                  ? listTileWidget(
                      onTap: () {
                        navigateToScreen(context, MySubscriptionScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                      },
                      leadingIcon: CarbonIcons.shopping_cart,
                      title: AppString.mySubscriptions,
                      context: context)
                  : Container(),
              listTileWidget(
                  onTap: () {
                    navigateToScreen(context, const SetGoalScreen(isSignUpFlow: false, isCouponAssigned: false,));
                  },
                  leadingIcon: CarbonIcons.reset,
                  title: homeScreenViewModel.dietTotal < 1 || homeScreenViewModel.workoutConsumed < 1 || CommonApiHelper.instance.goalEnded ? AppString.setMyGoals : AppString.resetMyGoals,
                  context: context),

              //  Only For Strong Kiddo Section Start
              AppHelper.isDiaryVisible == 1
                  ? listTileWidget(
                      onTap: () {
                        navigateToScreen(context, ClientDiaryScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                      },
                      leadingIcon: CarbonIcons.image,
                      title: homeScreenViewModel.diaryTitleName,
                      context: context)
                  : Container(),

              AppHelper.isClassesVisible == 1
                  ? listTileWidget(
                      onTap: () {
                        navigateToScreen(context, ClassesScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                      },
                      leadingIcon: CarbonIcons.events_alt,
                      title: AppString.viewClassesSchedule,
                      context: context)
                  : Container(),
              listTileWidget(
                  onTap: () {
                    navigateToScreen(context, FitnessFormScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId, taskId: '', challengeId: ''));
                  },
                  leadingIcon: CarbonIcons.list_dropdown,
                  title: AppString.viewFitnessForm,
                  context: context),
              listTileWidget(
                  onTap: () {
                    navigateToScreen(
                        context, AboutUsScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId));
                  },
                  leadingIcon: CarbonIcons.events,
                  title: AppString.aboutUs,
                  context: context),
              listTileWidget(
                  onTap: () {
                    homeScreenViewModel.hardRefresh();
                    nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                  },
                  leadingIcon: CarbonIcons.renew,
                  title: AppString.refreshApp,
                  context: context),
              homeScreenViewModel.homeScreenModel?.referMsg == ""
                  ? Container()
                  : listTileWidget(
                      onTap: () {
                        mujjafarLog("tapped:: ${homeScreenViewModel.homeScreenModel?.referMsg}");
                        Utils().shareToSocial(message: homeScreenViewModel.homeScreenModel?.referMsg ?? "");
                      },
                      leadingIcon: CarbonIcons.share,
                      title: AppString.shareApp,
                      context: context),
              AppHelper.isLocalizationSupport == 0
                  ? Container()
                  : Visibility(
                      visible: true,
                      child: listTileWidget(
                          onTap: () {
                            navigateToScreen(context, const SelectLanguageScreen());
                          },
                          leadingIcon: CarbonIcons.language,
                          title: AppString.selectLanguage,
                          context: context),
                    ),

              AppHelper.isThemeModeVisible == 1
                  ? listTileWidget(
                      leadingIcon: CarbonIcons.contrast,
                      title: AppString.changeTheme,
                      context: context,
                      onTap: () {},
                      trailingWidget: SizedBox(
                          width: 70,
                          height: 50,
                          child: DayNightSwitcher(
                            isDarkModeEnabled: themeChanger.themeMode == ThemeMode.dark,
                            onStateChanged: (isDarkModeEnabled) {
                              themeChanger.setTheme(
                                isDarkModeEnabled ? ThemeMode.dark : ThemeMode.light,
                              );
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => NormalBottomNavigationBar(customerUserId: widget.customerUserId, trainerId: widget.trainerId),
                                ),
                              );
                            },
                          )),
                    )
                  : Container(),
              listTileWidget(
                onTap: () async {
                  showDeletePopUp(
                    context: context,
                    icon: FontAwesomeIcons.rightFromBracket,
                    onConfirm: () {
                      homeScreenViewModel.logout(context);
                    },
                    onCancel: () {
                      Navigator.pop(context);
                    },
                    title: AppString.areYouSure,
                    subTitle: AppString.logOutApp,
                    iconColor: AppColors.primaryLightColor,
                  );
                },
                leadingIcon: CarbonIcons.logout,
                title: AppString.logOut.capitalizeFirst,
                context: context,
              ),
              listTileWidget(
                onTap: () async {
                  navigateToScreen(context, AccountSettingScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId));
                },
                leadingIcon: Icons.settings,
                title: AppString.accountSettings,
                context: context,
              ),
              listTileWidget(
                onTap: () async {
                  navigateToPreviousScreen(context);
                  navigateToScreen(context, FeedbackComplaintsScreen(trainerId: widget.trainerId, customerUserId: widget.customerUserId));
                },
                leadingIcon: Icons.feedback_outlined,
                title: AppString.feedbackOrComplaints,
                context: context,
              ),
              listTileWidget(
                onTap: () {},
                leadingIcon: CarbonIcons.mobile_download,
                title: '${AppString.softwareVersion} ${AppString.hardCodeSoftwareVersion}',
                context: context,
              ),
              listTileWidget(
                onTap: () {},
                leadingIcon: CarbonIcons.cloud_satellite,
                title: appConfig!.appVersion!.isNotEmpty ? '${AppString.appVersion} ${appConfig!.appVersion}' : '${AppString.appVersion} 1.0.0',
                // title: kIsWeb ? '${AppString.appVersion} ${homeScreenViewModel.appVersion}${AppString.hardCodeAppVersion}' : '${AppString.appVersion} 1.3.9',
                context: context,
              ),
              listTileWidget(
                onTap: () {
                  kIsWeb ? Utils.launchUrlINAppBrowser(AppString.termsAndPrivacyPolicyLink) : navigateToScreen(context, const WebViewScreen(link: AppString.termsAndPrivacyPolicyLink));
                },
                leadingIcon: Icons.privacy_tip_outlined,
                title: AppString.termsAndPrivacyPolicy,
                context: context,
              ),
              listTileWidget(
                onTap: () {
                  Utils.launchUrlUtils(AppString.referenceDataLink);
                },
                leadingIcon: Icons.link,
                title: AppString.appReferenceInfo,
                context: context,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

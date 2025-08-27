import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/homework/add_new_challenge_post_screen.dart';
import 'package:strong_kiddo/view/dashboard/my_profile/fitness_form_screen.dart';
import 'package:strong_kiddo/view/dashboard/trackers/water_target_screen.dart';

import '../network/network_manager.dart';
import '../theme/theme_changer.dart';
import '../view/dashboard/measurement/add_customer_measurement_screen.dart';
import '../view/dashboard/my_profile/programs_screen.dart';
import '../view_model/dashboard/homework/homework_view_model.dart';
import 'app_string.dart';

class AppHelper {
  //  0  = hide or off , 1 = visible or on

  // if you want to show features then do change 1 else don't need to add  0 everytime

  // all these static variables are unique features, which some are on and some are off
  static bool isCustomerBlocked = false;
  static bool isUniversalApp = false; // Added by mujjafar - for Fitness center listing handling
  static bool isExpired = false;
  static String canSignUp = "1";
  static String isReferenceCodeCompulsory = "1";
  static String totalClasses = "0";
  static String challengeLevel = "LEVEL0";

  static int isIntroSliderVisible = 0;
  static int isViewProfileVisible = 1;
  static int isDLTOtp = 0;
  static String appBarTitle = "";
  static int isProgramVisible = 0;
  static int isMembershipPlansVisible = 0;
  static int isMySubscriptionVisible = 0;
  static int isDiaryVisible = 0;
  static int habitTracker = 1;
  static int isMeasurementVisible = 0;
  static String diaryTitleName = AppString.myDiary;
  static int isThemeModeVisible = 0;
  static int isCurrentLevelBlockVisible = 0;
  static int isClassesBlockVisible = 0;
  static int isActionItemsVisible = 0;
  static int isLiveSessionsVisible = 0;
  static int isQRCodeVisible = 0;
  static String challengesTitleName = AppString.challenges;
  static int isFundamentalAspectVisible = 0;
  static int isOtherHomePageSectionVisible = 0;
  static int isRecipesVisible = 0;
  // static bool isOfferVisible = false;
  static int isLocalizationSupport = 1;
  static int isMultiBranch = 0;
  static int isClassesVisible = 0;
  static int isCommunityVisible = 1; // by default
  static int canBookOneClassInADay = 0;
  static int isWorkoutPlanVisible = 0;
  static int isDietPlanVisible = 0;
  static String customerAppNameDLT = "";
  static String baseSendUrlDLT = "";
  static String baseResendUrlDLT = "";
  static String baseVerifyUrlDLT = "";
  static String customerAppHashDLT = "";
  static String otpLengthDLT = "";
  static String otpExpiryMinutesDLT = "";
  static String vendorTemplateDLT = "";
  static String firebaseOTP = "";
  static String countryName = 'IN';
  static List<String> countryCodeFavorite = ['+91', 'IN'];
  static String countryCode = '+91';
  static bool isStandardPlanVisible = true;
  static bool hideExerciseLibrary = false;
  // visible
  static int isClassesSimilarToTraancefit = 0; // if 1 means client can book 2 classes in a day

  //Keys added by Rakesh
  static bool hideCoachCard = true; //Keep this false for herbalife in the respective switch case


// this function is called when an app is run and this check the features and we have to pass package name
  static Future getAppFeature(String packageName) async {
    mujjafarLog("getAppFeature $packageName ");
    switch (packageName) {
      // so then we have coded that id the package name is AppString.ydlLifePackageName, then add the below conf and if not then add the other conf
      case AppString.ydlLifePackageName:
      case AppString.proUltimateGymPackageName:
        isMultiBranch = 1;
        isIntroSliderVisible = 1;
        isProgramVisible = 0;
        isLocalizationSupport = 1;
        isMembershipPlansVisible = 1;
        isMySubscriptionVisible = 1;
        isThemeModeVisible = 1;
        isDiaryVisible = 1;
        isClassesVisible = 1;
        isDLTOtp = 1;
        isActionItemsVisible = 1;
        isLiveSessionsVisible = 1;
        isOtherHomePageSectionVisible = 1;
        isRecipesVisible = 1;
        isMeasurementVisible = 1;
        break;
      case AppString.ydlNewPackageName:
        isUniversalApp = true;
        isIntroSliderVisible = 1;
        isProgramVisible = 0;
        canSignUp = "0";
        isLocalizationSupport = 1;
        isMembershipPlansVisible = 0;
        isMySubscriptionVisible = 0;
        isDiaryVisible = 1;
        isClassesVisible = 1;
        isDLTOtp = 1;
        isThemeModeVisible = 1;
        isDLTOtp = 1;
        isActionItemsVisible = 1;
        isLiveSessionsVisible = 1;
        isOtherHomePageSectionVisible = 1;
        isRecipesVisible = 1;
        isMeasurementVisible = 1;
        break;

      case AppString.universalPackageName:
        isMultiBranch = 1;
        isIntroSliderVisible = 1;
        isProgramVisible = 0;
        isLocalizationSupport = 1;
        isMembershipPlansVisible = 1;
        isMySubscriptionVisible = 1;
        isThemeModeVisible = 1;
        isDiaryVisible = 1;
        isClassesVisible = 1;
        isDLTOtp = 1;
        isActionItemsVisible = 1;
        isLiveSessionsVisible = 1;
        isOtherHomePageSectionVisible = 1;
        isRecipesVisible = 1;
        isMeasurementVisible = 1;
        break;

      default:
        isMultiBranch = 1;
        isIntroSliderVisible = 1;
        isProgramVisible = 0;
        isLocalizationSupport = 1;
        isMembershipPlansVisible = 1;
        isMySubscriptionVisible = 1;
        isThemeModeVisible = 1;
        isDiaryVisible = 1;
        isClassesVisible = 1;
        isDLTOtp = 1;
        isActionItemsVisible = 1;
        isLiveSessionsVisible = 1;
        isOtherHomePageSectionVisible = 1;
        isRecipesVisible = 1;
        isMeasurementVisible = 1;
    }



  }

  // ------------------------- Task Screen Section Start ---------------------------------------
  static taskNavigateScreen(
      {required int taskIndex,
      required String customerUserId,
      required String trainerId,
      int? maxLimit,
      String? taskCompleted,
      String? link,
      String? taskId,
      String? linkId,
      String? linkSubId,
      String? customerUserType,
      String? programId,
      String? challengeId,
      required BuildContext context}) {
    mujjafarLog("taskNavigateScreen:: $link");
    switch (link) {
      case "ADD_CHALLENGE_POST":
        mujjafarLog("ADD_CHALLENGE_POST Task");
        navigateToScreen(context, AddNewChallengePostScreen(customerUserId: customerUserId, taskId: taskId!, challengeId: challengeId!, challengeLinkType: link!));
        final homeWorkViewModel = context.read<HomeWorkViewModel>();
        homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId);
        break;
      case "MANUAL":
        mujjafarLog("MANUAL Task");
        cupertinoDialogWidget(
            title: AppString.areYouSure,
            description: AppString.areYouSureToTrackTask,
            icon: FontAwesomeIcons.chartLine,
            screenWidth: screenWidth(context),
            onYesTap: () {
              final homeWorkViewModel = context.read<HomeWorkViewModel>();
              homeWorkViewModel.addManualTask(taskId: taskId!, taskCompleted: taskCompleted!, context: context, challengeId: challengeId!, customerUserId: customerUserId).then((value) {
                homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId);
              });
              navigateToPreviousScreen(context);
            },
            onNoTap: () {
              navigateToPreviousScreen(context);
            },
            noTapTitle: AppString.no,
            yesTapTitle: AppString.yes,
            context: context);
        break;

      case "HYDRATION":
        mujjafarLog("HYDRATION Task");
        Navigator.push(context, MaterialPageRoute(builder: (context) => WaterTargetScreen(customerUserId: customerUserId, taskId: taskId!, challengeId: challengeId!, trainerId: trainerId)))
            .then((value) {
          final homeWorkViewModel = context.read<HomeWorkViewModel>();
          homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId!);
        });
        break;

      case "ADD_MEASUREMENT":
        mujjafarLog("ADD_MEASUREMENT Task");
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddCustomerMeasurementScreen(customerUserID: customerUserId, taskId: taskId!, challengeId: challengeId!, trainerID: trainerId)))
            .then((value) {
          final homeWorkViewModel = context.read<HomeWorkViewModel>();
          homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId!);
        });
        break;

      case "VIEW_PARQ_FORM":
        mujjafarLog("VIEW_PARQ_FORM Task");
        Navigator.push(context, MaterialPageRoute(builder: (context) => FitnessFormScreen(customerUserId: customerUserId, taskId: taskId!, challengeId: challengeId!, trainerId: trainerId)))
            .then((value) {
          final homeWorkViewModel = context.read<HomeWorkViewModel>();
          homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId!);
        });
        break;

      case "ADD_CHALLENGE_POST_VIA_CAMERA":
        mujjafarLog("ADD_CHALLENGE_POST_VIA_CAMERA Task");
        navigateToScreen(context, AddNewChallengePostScreen(customerUserId: customerUserId, taskId: taskId!, challengeId: challengeId!, challengeLinkType: link!));
        final homeWorkViewModel = context.read<HomeWorkViewModel>();
        homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId);
        break;

      case "UPLOAD_VIDEO":
        mujjafarLog("UPLOAD_VIDEO Task");
        navigateToScreen(context, AddNewChallengePostScreen(customerUserId: customerUserId, taskId: taskId!, challengeId: challengeId!, challengeLinkType: link!));
        final homeWorkViewModel = context.read<HomeWorkViewModel>();
        homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId);
        break;

      case "MY_PROGRAMS":
        mujjafarLog("MY_PROGRAMS Task");
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProgramsScreen(customerUserId: customerUserId, trainerId: trainerId, programId: programId!))).then((value) {
          final homeWorkViewModel = context.read<HomeWorkViewModel>();
          homeWorkViewModel.fetchChallengeTaskDetails(customerUserId: customerUserId, challengeId: challengeId!);
        });
        break;

      case "CHECKIN":
        mujjafarLog("CHECKIN Task");
        break;

      default:
        break;
    }
  }

  // ------------------------- Task Screen Section End---------------------------------------

  static bool shouldShowBackButton(String screenType) {
    switch (screenType) {
      case 'navigateToMyProfile':
        return true;
      case 'navigateToOtherProfile':
        return false;
      default:
        return false;
    }
  }
}

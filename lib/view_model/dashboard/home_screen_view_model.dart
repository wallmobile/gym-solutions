import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
//import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/model/api_response_model.dart';
import 'package:strong_kiddo/model/dashboard/contact_us_model.dart';

import 'package:strong_kiddo/model/dashboard/gym_traffic_meter.dart';
import 'package:strong_kiddo/model/dashboard/my_profile/membership_subscription.dart';
import 'package:strong_kiddo/model/dashboard/referral_needs_model.dart';
import 'package:strong_kiddo/model/dashboard/ydl_features_model.dart';
import 'package:strong_kiddo/network/api_constants.dart';
import 'package:strong_kiddo/network/cache_manager.dart';
import 'package:strong_kiddo/network/network_manager.dart';
import 'package:strong_kiddo/network/offer_manager.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/data_persistence.dart';
import 'package:strong_kiddo/view/dashboard/classes/classes_screen.dart';
import 'package:strong_kiddo/view/dashboard/diary/client_diary_screen.dart';
import 'package:strong_kiddo/view/dashboard/diet/diet_insights.dart';
import 'package:strong_kiddo/view/dashboard/home/contact_us_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/live_gym_traffic_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/referral_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/webview_screen.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/membership_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/my_subscription_screen.dart';
import 'package:strong_kiddo/view/dashboard/my_profile/fitness_form_screen.dart';
import 'package:strong_kiddo/view/dashboard/my_profile/transformation_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/check_calender_insight_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/exercise_graph_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/select_body_part_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/loader.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_insight_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/workout_tracker_screen.dart';
import 'package:strong_kiddo/view/dashboard/offers/congratulation_offer_screen.dart';
import 'package:strong_kiddo/view/dashboard/offers/offers_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/filter_bottom_sheet.dart';
import 'package:strong_kiddo/view/dashboard/trackers/weight_target_screen.dart';
import 'package:strong_kiddo/view_model/dashboard/new_workout/workout_view_model.dart';
import 'package:video_player/video_player.dart';

import '../../model/dashboard/advertisement_content.dart';

import '../../model/dashboard/fitness_center_trainer_model.dart';
import '../../model/dashboard/home_screen_model.dart';
import '../../model/dashboard/my_profile/customer_testimonial_model.dart';
import '../../model/dashboard/my_profile/membership_plans_model.dart';
import '../../model/dashboard/my_profile/programs_model.dart';
import '../../model/dashboard/my_profile/sponsored_feed_screen.dart';
import '../../model/dashboard/new_workout/filter.dart';
import '../../model/dashboard/notifications_model.dart';
import '../../model/dashboard/pt/pt_customer_subscription.dart';
import '../../model/dashboard/pt/pt_request_data.dart';
import '../../model/dashboard/recipes/diet_item_listing_model.dart';
/*import '../../service/razor_pay_payment_service.dart';*/
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_api_helper.dart';
import '../../utils/utils.dart';
import '../../view/authentication/login_screen.dart';
import '../../view/dashboard/community/community_screen.dart';
import '../../view/dashboard/diet/diet_plans_screen.dart';
import '../../view/dashboard/home/about_us_screen.dart';
import '../../view/dashboard/home/normal_bottom_navigation_bar.dart';
import '../../view/dashboard/homework/homework_listing_screen.dart';
import '../../view/dashboard/measurement/add_customer_measurement_screen.dart';
import '../../view/dashboard/measurement/client_measurement_screen.dart';
import '../../view/dashboard/my_profile/custom_screen.dart';
import '../../view/dashboard/my_profile/programs_screen.dart';
import '../../view/dashboard/pt/trainers_list_screen.dart';
import '../../view/dashboard/recipes/recipes_listing_screen.dart';
import '../../view/profile/customer_edit_profile_screen.dart';
import '../../view/profile/customer_my_coach_screen.dart';
import '../../view/profile/customer_my_profile_screen.dart';

import 'package:strong_kiddo/model/dashboard/coupon_homepage.dart' as my_content;

class HomeScreenViewModel with ChangeNotifier {
  TextEditingController referralNameController = TextEditingController();
  TextEditingController referralMobileNumberController = TextEditingController();
  TextEditingController relationWithReferralController = TextEditingController();
  TextEditingController referralAddressController = TextEditingController();

  DateTime currentDateTime = DateTime.now();

  String _customerProfilePic = "";

  String get customerProfilePic => _customerProfilePic;
  String _customerEmailId = "";

  String get customerEmailId => _customerEmailId;
  String _customerFirstName = "";

  String get customerFirstName => _customerFirstName;
  String _customerLastName = "";

  String get customerMobileNumber => _customerMobileNumber;
  String _customerMobileNumber = "";

  String get customerLastName => _customerLastName;
  String _customerFullName = "";

  String get customerFullName => _customerFullName;
  String _customerChallengeLevel = "";

  String get customerChallengeLevel => _customerChallengeLevel;
  String _currentChallengeLevelImage = AppString.level6Img;

  String get currentChallengeLevelImage => _currentChallengeLevelImage;

  String get diaryTitleName {
    /*if (appConfig!.packageName == AppString.strongKiddoPackageName) {
      return AppString.gallery;
    }*/
    return AppString.myDiary;
  }

  String get challengesTitleName {
    /*if (appConfig!.packageName == AppString.strongKiddoPackageName) {
      return AppString.homeWorkTasks;
    }*/
    return AppString.challenges;
  }

  String? get waterConsumedToday => _homeScreenModel?.waterConsumedToday;

  void updateWaterConsumedToday(String newValue) {
    _homeScreenModel?.waterConsumedToday = newValue;
    notifyListeners();
  }

  String? get currentWeightInKg => _homeScreenModel?.currentWeightInKg;

  void updateCurrentWeightInKg(String newValue) {
    _homeScreenModel?.currentWeightInKg = newValue;
    notifyListeners();
  }

  double xOffset = 0;
  double yOffset = 0;
  bool isDrawerOpen = false;

  void toggleDrawer() {
    if (isDrawerOpen) {
      closeDrawer();
    } else {
      openDrawer();
    }
  }

  void openDrawer() {
    xOffset = 290;
    yOffset = 80;
    isDrawerOpen = true;
    notifyListeners();
  }

  void closeDrawer() {
    xOffset = 0;
    yOffset = 0;
    isDrawerOpen = false;
    notifyListeners();
  }

  int topBannerIndex = 0;
  int secondaryBannerIndex = 0;

  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey();

  String deviceId = "";
  String appVersion = "";
  YdlFeaturesModel? ydlFeaturesModel;

  // HomeScreenModel? homeScreenModel;
  NotificationsModel? notificationsModel;
  ContactUsModel? contactUsModel;

  HomeScreenModel? _homeScreenModel;

  HomeScreenModel? get homeScreenModel => _homeScreenModel;

  set homeScreenModel(HomeScreenModel? value) {
    _homeScreenModel = value;
    notifyListeners();
  }

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  bool _isDetailsPass = false;

  bool get isDetailsPass => _isDetailsPass;

  setDetailsPass(bool loading) {
    _isDetailsPass = loading;
    notifyListeners();
  }

  String monthAndDay = "";
  String timeAndPeriod = "";

  getSessionMonthAndDay(String dataTime) {
    List<String> parts = dataTime.split(", ");
    monthAndDay = parts[0];
    return monthAndDay;
  }

  getSessionTimeAndPeriod(String dataTime) {
    List<String> parts = dataTime.split(", ");
    timeAndPeriod = parts[1];
    return timeAndPeriod;
  }

  void updateTotalBurnCalInCal(String newValue) {
    _homeScreenModel?.totalBurnedCal = newValue;
    workoutTotal = double.parse(newValue);
    workoutPercentage = getWorkoutPercentage();
    notifyListeners();
  }

  void updateTotalConsumedCalInCal(String newValue) {
    _homeScreenModel?.totalConsumedCal = newValue;
    dietConsumed = double.parse(newValue);
    double caloriePercentage = (dietConsumed / dietTotal);
    dietPercentage = getCaloriePercentage(caloriePercentage);
    greaterCalorie = getGreatest(workoutPercentage, caloriePercentage);
    notifyListeners();
  }

  ///------------------------------- Offer Carousel ----------------------------------------------------///

  bool contentLoading = true;
  late VideoPlayerController videoController;
  List<my_content.AssignedCoupon> offerContentList = [];
  my_content.Content? selectedContent;
  int selectedIndex = 0;

  bool get contentLoaded {
    if(couponHomePage != null) {
      return couponHomePage!.carouselContent.isNotEmpty && !contentLoading && selectedContent != null;
    } else {
      return !contentLoading && selectedContent != null;
    }

  }

  void setContentLoading(bool value) {
    contentLoading = value;
    notifyListeners();
  }

  void initVideo() {
    videoController = VideoPlayerController.networkUrl(Uri.parse(selectedContent?.offerImage ?? "https://yourdigitallift.com/static/videoplayback.mp4"),
        videoPlayerOptions: VideoPlayerOptions(
            allowBackgroundPlayback: false,
            mixWithOthers: false,
            webOptions: VideoPlayerWebOptions(
              allowContextMenu: false,
              allowRemotePlayback: false,
              controls: VideoPlayerWebOptionsControls.disabled(),
            )))
      ..initialize().then((_) {
        videoController.play();
        videoController.setVolume(0.0);
        notifyListeners();
      });
  }

  void disposeVideo() {
    if (videoController.value.position == videoController.value.duration) {
      videoController.dispose();
    }
  }

  my_content.CouponHomePage? couponHomePage;
  void onCarouselPageChanged(int index) {
    if (index > couponHomePage!.carouselContent.length) return;
    var content = couponHomePage!.carouselContent[index];
    if (selectedContent == content) {
      return;
    }
    videoController.dispose();
    selectedContent = content;
    selectedIndex = index;
    initVideo();
    notifyListeners();
  }

  Future couponHomepage({required BuildContext context, required String callCDSAPi}) async {
    try {
      setContentLoading(true);
      String? customerMobile = await retrieveStringFromSharedPreferences("CUSTOMER_MOB_NUMBER") ?? "";
      final queryParameters = {'customer_user_id': customerMobile,};

      my_content.CouponHomePage? jsonResponse = await OfferManager.instance.couponHomePage(params: queryParameters, callCDSAPI: callCDSAPi);
      couponHomePage = jsonResponse;
      offerContentList.clear();
      if (jsonResponse != null && jsonResponse.carouselContent.isNotEmpty) {
        setContentLoading(false);
        final i = jsonResponse.carouselContent.length > 1 ? 1 : 0;
        selectedContent = jsonResponse.carouselContent[i];
        initVideo();
      }
      if (jsonResponse != null && jsonResponse.assignedCoupons.isNotEmpty) {
        setContentLoading(false);
        offerContentList = jsonResponse.assignedCoupons;

        /*if(offerContentList.isNotEmpty){
          final i = offerContentList.length > 1 ? 1 : 0;
          selectedContent = offerContentList[i];
          initVideo();
        }*/
        mujjafarLog('assignedCoupons=========>${offerContentList.length}');
      } else {
        setContentLoading(false);
      }
      notifyListeners();
    } catch (e, s) {
      mujjafarLog('getAdvertisementContent=========>$e $s');
      setContentLoading(false);
      notifyListeners();
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        //if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

// --------------------- Check Feature Section Start -------------------------------
  Future getDeviceInfo({required BuildContext context}) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    try {
      DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
      if (kIsWeb) {
        // WebBrowserInfo webBrowserInfo = await deviceInfoPlugin.webBrowserInfo;
        // appVersion = webBrowserInfo.appVersion!;
        appVersion = packageInfo.version;
        mujjafarLog("Web AppVersion: $appVersion");
      } else {
        if (Platform.isAndroid) {
          AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
          appVersion = packageInfo.version;
          deviceId = androidInfo.id;
          // appVersion = androidInfo.version.release;
          mujjafarLog("Android AppVersion: $appVersion");
        } else if (Platform.isIOS) {
          IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
          appVersion = iosInfo.systemVersion;
          deviceId = iosInfo.identifierForVendor ?? "";
        }
      }
      notifyListeners();
    } catch (e) {
      mujjafarLog("getDeviceInfo: $e");
      if (context.mounted) Utils().showErrorMessage(context, "Device Info", e.toString());
    }
  }

  void hardRefresh() {
    var list = [
      ApiConstants().featuresCheckList,
      ApiConstants().sendToken,
      ApiConstants().getAdvertisementContent,
      ApiConstants().getOfferContent,
    ];
    CacheManager.instance.removeFromCache(list);
  }

  Future featuresCheckApiCall({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      await getDeviceInfo(context: context).whenComplete(() async {
        ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
          path: ApiConstants().featuresCheckList,
          params: {
            "CustomerUserId": customerUserId,
            "AppVersion": appVersion,
            "DeviceId": deviceId,
          },
          cacheForTime: 24,
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
          final ydlFeaturesModels = ydlFeaturesModelFromJson(jsonResponse.data!);
          ydlFeaturesModel = ydlFeaturesModels;
          // store in static variable
          AppHelper.isCustomerBlocked = ydlFeaturesModel!.checkList!.isCustomerBlocked == '0';
          AppHelper.isExpired = ydlFeaturesModel?.checkList?.isExpired == '0';
          saveStringToSharedPreferences('IsCustomFormAvailable', ydlFeaturesModels.checkList?.isCustomFormAvailable ?? '0');
          final isCustomFormAvailable = await retrieveStringFromSharedPreferences('IsCustomFormAvailable');
          mujjafarLog("isExpired:::${ydlFeaturesModel?.checkList?.isExpired}");
          mujjafarLog("IsCustomFormAvailable:::$isCustomFormAvailable");
          notifyListeners();
        } else {
          setLoading(false);
          if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
        }
      });
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

  Future sendTokenToServer({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);

      String? fcmToken = await retrieveStringFromSharedPreferences("FCM_TOKEN");
      // mujjafarLog("FCMToken: $fcmToken");
      ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
        path: ApiConstants().sendToken,
        params: {
          "CustomerUserId": customerUserId,
          "DeviceToken": fcmToken,
        },
        cacheForTime: 24,
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

// --------------------- Check Feature Section End -------------------------------
  double dietPercentage = 0.0;
  double workoutPercentage = 0.0;
  double greaterCalorie = 1.0;
  double workoutTotal = 0.0;
  double dietTotal = 0.0;
  double workoutConsumed = 0.0;
  double dietConsumed = 0.0;

  double roundDouble(double value, int places) {
    num mod = pow(10.0, places);
    return ((value * mod).round().toDouble() / mod);
  }

  double getCaloriePercentage(double caloriePercentage) {
    if (caloriePercentage.isNaN) {
      return 0.0;
    } else if (caloriePercentage >= 0.1 && caloriePercentage <= 1.0) {
      return caloriePercentage;
    } else if (caloriePercentage >= 1) {
      return 1.0;
    } else {
      return 0.0;
    }
  }

  double getWorkoutPercentage() {
    double c = 0.0;
    double t = 1.0;

    if (homeScreenModel!.totalBurnedCal.isNotEmpty) {
      c = double.tryParse(homeScreenModel!.totalBurnedCal.replaceAll(',', '')) ?? 0.0;
      t = double.tryParse(homeScreenModel!.targetBurnCal.replaceAll(',', '')) ?? 1.0;

      if (t == 0.0) {
        t = 1.0;
      }
      final percentage = c / t;
      greaterCalorie = getGreatest(percentage, dietPercentage);
      return percentage.clamp(0.0, 1.0);
    }

    return 0.0;
  }

  double getGreatest(double w, double d) {
    if (w > d && w > 0.0) {
      return 1;
    } else if (d > w && d > 0.0) {
      return 1;
    }
    return 1 - w + d;
  }

// --------------------- HomePage Section Start -------------------------------
  Future fetchHomeScreenDetails({required String customerUserId, required BuildContext context}) async {
    try {
      print("CUstomer Id:- $customerUserId");
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().customerAppHomepage, params: {
        "CustomerUserId": customerUserId,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final homeScreenModels = homeScreenModelFromJson(jsonResponse.data!);
        print("HomeScren MOdel :- ${homeScreenModels.toString()}");
        homeScreenModel = homeScreenModels;
        updateWaterConsumedToday(homeScreenModel?.waterConsumedToday ?? "");
        updateCurrentWeightInKg(homeScreenModel?.currentWeightInKg ?? "");
        AppHelper.totalClasses = homeScreenModel!.user.totalCheckins;
        AppHelper.challengeLevel = homeScreenModel!.user.challengeLevel;

        mujjafarLog("DATA 01 : ${homeScreenModel!.totalConsumedCal.replaceAll(",", "")}");
        mujjafarLog("DATA 02 : ${homeScreenModel!.totalBurnedCal.replaceAll(",", "")}");
        mujjafarLog("DATA 03 : ${homeScreenModel!.targetBurnCal.replaceAll(",", "")}");
        mujjafarLog("DATA 04 : ${homeScreenModel!.targetConsumptionCal.replaceAll(",", "")}");

        dietPercentage = 0.0;
        dietTotal = double.parse(homeScreenModel!.targetConsumptionCal.replaceAll(",", ""));
        dietConsumed = double.parse(homeScreenModel!.totalConsumedCal.replaceAll(",", ""));
        if (dietTotal > 0 && dietConsumed > 0) {
          double caloriePercentage = (dietConsumed / dietTotal);
          dietPercentage = getCaloriePercentage(caloriePercentage);
        }

        workoutPercentage = 0.0;
        workoutTotal = double.parse(homeScreenModel!.totalBurnedCal.replaceAll(",", ""));
        workoutConsumed = double.parse(homeScreenModel!.targetBurnCal.replaceAll(",", ""));
        if (workoutTotal > 0 && workoutConsumed > 0) {
          workoutPercentage = getWorkoutPercentage();
          mujjafarLog('workoutPercentage ---->$workoutPercentage');
        }

        if (homeScreenModel != null && homeScreenModel!.trainerId.isNotEmpty) {
          saveStringToSharedPreferences("TRAINER_ID", homeScreenModel!.trainerId);
        } else {
          saveStringToSharedPreferences("TRAINER_ID", "");
        }
        notifyListeners();
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e, stacktrace) {
      mujjafarLog("homeScreenModel fetchHomeScreenDetails Error: $e $stacktrace");
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

// --------------------- HomePage Section Start -------------------------------

// --------------------- QR Scanner Section Start -------------------------------

  bool _isQRViewInitialized = false;
  StreamSubscription? _scanSubscription;

  Future<void> onQRViewCreated(QRViewController controller, String customerUserId, String trainerId, BuildContext context) async {
    final workoutViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    bool isCheckIn = workoutViewModel.isCheckedIn == "1";

    if (isCheckIn) {
      if (context.mounted) Utils().toastMessage(message: "The attendance is already marked", backgroundColor: Colors.redAccent);
      return;
    }

    if (!_isQRViewInitialized) {
      _isQRViewInitialized = true;
      this.controller = controller;
      _scanSubscription = controller.scannedDataStream.listen((scanData) async {
        if (scanData.code != null) {
          result = scanData;
          mujjafarLog('Data QR : ${result!.code}');
          checkIn(customerUserId: customerUserId,context: context);
          isCheckIn = true;
          if (!kIsWeb) {
            controller.stopCamera();
            _scanSubscription?.cancel();
          }
          if (kIsWeb) {
            _scanSubscription?.cancel();
          }
        }
      });
    }
  }

  void checkIn({required BuildContext context, required String customerUserId}) async {
    final workoutViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    bool isCheckIn = workoutViewModel.isCheckedIn == "1";

    if (isCheckIn) {
      if (context.mounted) Utils().toastMessage(message: "The attendance is already marked", backgroundColor: Colors.redAccent);
      return;
    }
    await passAttendanceApiCall(customerUserId: customerUserId, qrCode: result!.code!, context: context);
  }

  onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    if (!p) {
      if (context.mounted) Utils().showErrorMessage(context, "Oops..!", "Permission Denied");
    }
  }

  void disposeController() {
    controller?.dispose();
  }

  bool qrLoading = false;

  void setQrLoading(bool value) {
    qrLoading = value;
    notifyListeners();
  }

  Future passAttendanceApiCall({required String customerUserId, required String qrCode, required BuildContext context}) async {
    try {

      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().scanQrCode,
        params: {
          "CustomerUserId": customerUserId,
          "QR_Code": qrCode,
          "RecordDate": Utils().getDate(dateTime: DateTime.now()),
          "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
          "BodyTemperature": "",
          "ChallengeId": "",
          "CampaignId": "",
          "BatchId": "",
          "TaskId": "",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        if (context.mounted) Utils().showSuccessMessage(context, "Attendance Mark", jsonResponse.message!);
        String callCDSAPI = OfferManager.callCDSAPI(jsonDecode(jsonResponse.data!));
        OfferManager.instance.assignCoupon(
          programType: 'checkin',
          achievementType: 'checkin_appqr',
          useCase: "usecase1",
          callCDSAPI: callCDSAPI,
        ).then((value) {
          if (value != null && value.assignedCoupons.isNotEmpty) {
            Future.delayed(Duration(milliseconds: 1500), () {
              navigateToScreen(
                context,
                CongratulationOfferScreen(
                  assignedCoupons: value.assignedCoupons,
                  customerUserId: customerUserId,
                  callCDSApi: callCDSAPI,
                  trainerId: trainerId,
                ),
              );
            });
          }else{
            navigateToPushAndRemoveUntilScreen(context, NormalBottomNavigationBar(trainerId: trainerId, customerUserId: customerUserId));
          }
        },
        );
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Can't mark attendance", jsonResponse.message!);
      }
      Loader.hide(context);
    } catch (e, s) {
      debugPrint("error==>$e $s");
      Loader.hide(context);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

// --------------------- QR Scanner Section End -------------------------------

// --------------------- Notification Section Start -----------------------------
  Future fetchNotificationDetails({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerNotifications,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final notificationsModels = notificationsModelFromJson(jsonResponse.data!);
        notificationsModel = notificationsModels;
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

// --------------------- Notification Section End -------------------------------

// --------------------- About Us Section Start -------------------------------
  Future fetchContactUsDetails({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().fitnessCenterInfo,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final contactUsModels = contactUsModelFromJson(jsonResponse.data!);
        contactUsModel = contactUsModels;
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
    }
  }

// --------------------- About Us Section End -------------------------------

// --------------------- Get User Details Section Start -------------------------------
  Future getCurrentUserDetails() async {
    _customerProfilePic = await retrieveStringFromSharedPreferences("CUSTOMER_PROFILE_PIC") ?? "";
    _customerEmailId = await retrieveStringFromSharedPreferences("CUSTOMER_EMAIL_ID") ?? "";
    _customerFirstName = await retrieveStringFromSharedPreferences("CUSTOMER_FIRST_NAME") ?? "";
    _customerMobileNumber = await retrieveStringFromSharedPreferences("CUSTOMER_MOB_NUMBER") ?? "";
    _customerLastName = await retrieveStringFromSharedPreferences("CUSTOMER_LAST_NAME") ?? "";
    // String trainerId = await retrieveStringFromSharedPreferences('TRAINER_ID') ?? '';

    _customerFullName = _customerFirstName + _customerLastName;
  }

  List<ChallengeLevel> challengeLevels = [
    ChallengeLevel(levelCode: "LEVEL0", levelImage: AppString.level0Img, levelDescription: "Level 0", levelValue: 0.1),
    ChallengeLevel(levelCode: "LEVEL1", levelImage: AppString.level1Img, levelDescription: "Level 1", levelValue: 0.2),
    ChallengeLevel(levelCode: "LEVEL2", levelImage: AppString.level2Img, levelDescription: "Level 2", levelValue: 0.4),
    ChallengeLevel(levelCode: "LEVEL3", levelImage: AppString.level3Img, levelDescription: "Level 3", levelValue: 0.6),
    ChallengeLevel(levelCode: "LEVEL4", levelImage: AppString.level4Img, levelDescription: "Level 4", levelValue: 0.75),
    ChallengeLevel(levelCode: "LEVEL5", levelImage: AppString.level5Img, levelDescription: "Level 5", levelValue: 0.85),
    ChallengeLevel(levelCode: "LEVEL6", levelImage: AppString.level6Img, levelDescription: "Level 6", levelValue: 0.6),
    ChallengeLevel(levelCode: "LEVEL7", levelImage: AppString.level6Img, levelDescription: "Level 6", levelValue: 0.9999),
  ];

  String getCurrentChallengeLevelImage() {
    // String currentLevelCode = "LEVEL6";
    String currentLevelCode = AppHelper.challengeLevel;
    // String currentLevelCode = ApiConfig.challengeLevel;
    ChallengeLevel? level = challengeLevels.firstWhere((level) => level.levelCode == currentLevelCode, orElse: () => challengeLevels[0]);

    _currentChallengeLevelImage = level.levelImage;
    _customerChallengeLevel = level.levelDescription;

    return level.levelImage;
  }

  double getCurrentChallengeLevelValue() {
    String currentLevelCode = AppHelper.challengeLevel;
    // String currentLevelCode = ApiConfig.challengeLevel;
    ChallengeLevel? level = challengeLevels.firstWhere((level) => level.levelCode == currentLevelCode, orElse: () => challengeLevels[0]);
    return level.levelValue;
  }

  // -------------------------Next Level Section Start---------------------------------------
  String getNextChallengeLevelDescription() {
    String currentLevelCode = AppHelper.challengeLevel;
    // String currentLevelCode = ApiConfig.challengeLevel;
    int currentIndex = challengeLevels.indexWhere((level) => level.levelCode == currentLevelCode);
    int nextIndex = currentIndex + 1;

    if (nextIndex < challengeLevels.length) {
      return challengeLevels[nextIndex].levelDescription;
    } else {
      // If the current level is the highest, you can handle it accordingly
      return "Max Level Reached";
    }
  }

  String getNextChallengeLevelImage() {
    String currentLevelCode = AppHelper.challengeLevel;
    // String currentLevelCode = ApiConfig.challengeLevel;
    int currentIndex = challengeLevels.indexWhere((level) => level.levelCode == currentLevelCode);
    int nextIndex = currentIndex + 1;

    if (nextIndex < challengeLevels.length) {
      return challengeLevels[nextIndex].levelImage;
    } else {
      // If the current level is the highest, you can return a default image or handle it accordingly
      return AppString.level6Img;
    }
  }

// -------------------------Next Level Section End---------------------------------------
// --------------------- Get User Details Section End -------------------------------

// --------------------- Transformation Section Start -------------------------------
  CustomerTestimonialModel? customerTestimonialModel;

  Future fetchCustomerTransformation({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerTestimonialList,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final customerTestimonialModels = customerTestimonialModelFromJson(jsonResponse.data!);
        setLoading(false);
        customerTestimonialModel = customerTestimonialModels;
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Something Went Wrong");
      }
    }
  }

// --------------------- Transformation Section End -------------------------------

// --------------------- Programs Section Start -------------------------------
  ProgramsModel? programsModel;

  Future fetchMyProgramsDetails({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().programsUrl,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final programsModels = programsModelFromJson(jsonResponse.data!);
        programsModel = programsModels;
        setLoading(false);
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Something Went Wrong");
      }
    }
  }

  Future<void> checkProgramTime({
    required String programMeetingLink,
    required String startTimeStamp,
    required String endTimeStamp,
    required String programId,
    required String customerUserId,
    required BuildContext context,
  }) async {
    if (programMeetingLink.startsWith("https://")) {
      DateTime currentTime = DateTime.now();
      int startTimeStampInt = int.tryParse(startTimeStamp) ?? 0;
      int endTimeStampInt = int.tryParse(endTimeStamp) ?? 0;
      DateTime startDateTime = DateTime.fromMillisecondsSinceEpoch(startTimeStampInt);
      DateTime endDateTime = DateTime.fromMillisecondsSinceEpoch(endTimeStampInt);
      int minutesBeforeStart = startDateTime.difference(currentTime).inMinutes;
      int minutesAfterStart = currentTime.difference(startDateTime).inMinutes;
      int minutesBeforeEnd = endDateTime.difference(currentTime).inMinutes;

      if ((minutesBeforeStart >= 0 && minutesBeforeStart <= 10) || (minutesAfterStart >= 0 && minutesBeforeEnd >= 0)) {
        Utils.launchUrlUtils(programMeetingLink);
        // if(programId.isNotEmpty){
        addProgramAttendance(customerUserId: customerUserId, programId: programId, context: context);
        // }
      } else {
        cupertinoDialogWidget(
            title: AppString.message,
            description: AppString.programMessage,
            icon: FontAwesomeIcons.comments,
            screenWidth: screenWidth(context),
            onYesTap: () {
              navigateToPreviousScreen(context);
            },
            onNoTap: () {
              navigateToPreviousScreen(context);
            },
            noTapTitle: AppString.cancel,
            yesTapTitle: AppString.okay,
            context: context);
      }
    } else {
      if (context.mounted) Utils().showErrorMessage(context, "Invalid Link", "Program link is not valid");
    }
  }

  Future addProgramAttendance({required String customerUserId, required String programId, required BuildContext context}) async {
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addProgramAttendance,
        params: {
          "CustomerUserId": customerUserId,
          "ProgramId": programId,
          "RecordDate": Utils().getDate(dateTime: DateTime.now()),
          "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
      } else {}
    } catch (e) {
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", "Something Went Wrong");
      }
    }
  }

// --------------------- Programs Section End -------------------------------

// --------------------- Membership Plans Section Start -------------------------------

  List<Filter> membershipFilter = [
    Filter(name: AppString.all, value: 'all', isSelected: true),
    Filter(name: AppString.category, value: 'category', isSelected: false, isSpecial: true),
    Filter(name: AppString.duration, value: "duration", isSelected: false),
  ];

  MembershipPlansModel? membershipPlansModel;
  FitnessCenterTrainers? fitnessCenterTrainers;
  List<MembershipPlan> membershipPlans = [];
  MembershipPlan? singleMembershipPlan;
  MembershipSubscription? membershipSubscription;
  AdvertisementContent membershipAdContent = AdvertisementContent();

  String customerUserId = '';
  String trainerId = '';

  final couponController = TextEditingController();

  void initIds({required String customerUserId, required String trainerId}) {
    this.customerUserId = customerUserId;
    this.trainerId = trainerId;
    notifyListeners();
  }

  var durationFilter = <Filter>[
    Filter(name: "Upto 30 Days", value: '30Day', isSelected: false),
    Filter(name: "30 to 60 Days", value: '30To60Days', isSelected: false),
    Filter(name: "60 to 90 Days", value: '60To90Days ', isSelected: false),
    Filter(name: "90 to 365 Days", value: '90To365Days', isSelected: false),
    Filter(name: "More than 365 Days", value: 'MoreThan365', isSelected: false),
  ];

  void refreshFilters() {}

  Future<void> onTapFilter(BuildContext context, Filter model) async {
    refreshFilters();

    mujjafarLog('model=========>${model.value}');

    switch (model.value) {
      case "all":
        membershipPlansModel!.membershipPlans.clear();
        membershipPlansModel!.membershipPlans.addAll(tempMembershipPlanList);
        notifyListeners();
        break;

      case "category":
        break;

      case "duration":
        showFilterSheet(
          context: context,
          onTap: (p0) {},
          onPopInvoked: (p0) {},
          list: durationFilter,
          title: AppString.duration,
        );
        break;

      default:
        membershipPlansModel!.membershipPlans.clear();
        membershipPlansModel!.membershipPlans.addAll(tempMembershipPlanList);
        notifyListeners();
        break;
    }
  }

  bool isSingleLoading = true;

  void setIsSingleLoading(bool value) {
    isSingleLoading = value;
    notifyListeners();
  }

  final searchMemberShipControler = TextEditingController();
  final searchTrainerController = TextEditingController();
  var tempMembershipPlanList = <MembershipPlan>[];
  var tempFitnessCenterTrainerList = <TrainersList>[];

  void searchMemberShip() {
    var text = searchMemberShipControler.text.trim().toLowerCase();
    if (membershipPlansModel == null) {
      return;
    }
    try {
      membershipPlansModel!.membershipPlans.clear();
      if (text.isEmpty) {
        membershipPlansModel!.membershipPlans.addAll(tempMembershipPlanList);
        notifyListeners();
        return;
      }
      setIsSingleLoading(true);
      Future.delayed(
        const Duration(milliseconds: 40),
            () {
          final data = tempMembershipPlanList.where((element) => element.planName.toLowerCase().contains(text));
          membershipPlansModel!.membershipPlans.clear();
          membershipPlansModel!.membershipPlans.addAll(data);
          setIsSingleLoading(false);
          notifyListeners();
        },
      );
    } catch (e) {
      debugPrint('localSearchPlans===> $e');
      setIsSingleLoading(false);
      membershipPlansModel!.membershipPlans.clear();
      membershipPlansModel!.membershipPlans.addAll(tempMembershipPlanList);
      notifyListeners();
    }
  }

  void searchTrainer() {
    var text = searchTrainerController.text.trim().toLowerCase();
    if (fitnessCenterTrainers == null) {
      return;
    }
    try {
      fitnessCenterTrainers!.trainersList.clear();
      if (text.isEmpty) {
        fitnessCenterTrainers!.trainersList.addAll(tempFitnessCenterTrainerList);
        notifyListeners();
        return;
      }
      setIsSingleLoading(true);
      Future.delayed(
        const Duration(milliseconds: 40),
            () {
          final data = tempFitnessCenterTrainerList.where((element) => element.trainerName.toLowerCase().contains(text));
          fitnessCenterTrainers!.trainersList.clear();
          fitnessCenterTrainers!.trainersList.addAll(data);
          setIsSingleLoading(false);
          notifyListeners();
        },
      );
    } catch (e) {
      debugPrint('localSearchPlans===> $e');
      setIsSingleLoading(false);
      fitnessCenterTrainers!.trainersList.clear();
      fitnessCenterTrainers!.trainersList.addAll(tempFitnessCenterTrainerList);
      notifyListeners();
    }
  }

  Future fetchMembershipPlansDetails({required String customerUserId, required String trainerId, required bool isCustomerPlans, required BuildContext context}) async {
    try {
      setLoading(true);
      if (isCustomerPlans) {
        ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().membershipPlansUrl,
          params: {
            "CustomerUserId": customerUserId,
          },
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
          final membershipPlansModels = membershipPlansModelFromJson(jsonResponse.data!);
          membershipPlansModel = membershipPlansModels;
          tempMembershipPlanList.clear();
          tempMembershipPlanList.addAll(membershipPlansModel!.membershipPlans);
          if (membershipPlansModels.bannerImg.isEmpty) {
            /*try {
              membershipAdContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'MEMBERSHIP_PLAN');
              if (membershipAdContent.carouselContent.isNotEmpty) {
                membershipPlansModels.bannerImg = membershipAdContent.carouselContent.first.image;
              }
            } catch (_) {}*/
          }
          setLoading(false);
          setIsSingleLoading(false);
        } else {
          setLoading(false);
          setIsSingleLoading(false);
        }
      } else {
        mujjafarLog("Coach Plans");
        ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
          path: ApiConstants().membershipPlansUrl,
          params: {
            "TrainerId": trainerId,
          },
        );
        if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
          final membershipPlansModels = membershipPlansModelFromJson(jsonResponse.data!);
          membershipPlansModel = membershipPlansModels;
          setLoading(false);
        } else {
          setLoading(false);
        }
      }
      setIsSingleLoading(false);
    } catch (e) {
      setLoading(false);
      setIsSingleLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future fetchFitnessCenterTrainers({required String customerUserId, required String categoryId, required String serviceType, required String cityName, required BuildContext context}) async {
    try {
      setLoading(true);
      searchTrainerController.clear();
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().fitnessCenterTrainers,
        params: {
          "CustomerUserId": customerUserId,
          "CategoryId": categoryId,
          "ServiceType": serviceType,
          "CityName": cityName,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final fitnessCenterTrainerModel = fitnessCenterTrainersFromJson(jsonResponse.data!);
        fitnessCenterTrainers = fitnessCenterTrainerModel;
        tempFitnessCenterTrainerList.clear();
        tempFitnessCenterTrainerList.addAll(fitnessCenterTrainers!.trainersList);
        setLoading(false);
      } else {
        setLoading(false);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  List<MembershipPlan> customerSubscriptionsList = [];
  List<MembershipPlan> ptCustomerSubscriptionList = [];
  List<MembershipPlan> homePTCustomerSubscriptionList = [];
  PtCustomerSubscription? ptCustomerSubscription;
  PtCustomerSubscription? homePtCustomerSubscription;

  Future customerSubscriptions({required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerSubscriptions,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final response = jsonDecode(jsonResponse.data!);
        customerSubscriptionsList.clear();
        var list = List<MembershipPlan>.from(response["CustomerSubscriptions"].map((e) => MembershipPlan.fromJson(e)));
        customerSubscriptionsList.addAll(list);
        setLoading(false);
      } else {
        if (context.mounted) Utils().toastMessage(message: jsonResponse.message ?? AppString.somethingWentWrong, backgroundColor: Colors.redAccent);
      }
      setLoading(false);
      setIsSingleLoading(false);
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future customerPtSessions({required BuildContext context, required MembershipPlan membershipPlan}) async {
    try {
      setIsSingleLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerPtSessions,
        params: {
          "CustomerUserId": customerUserId,
          "Id": "",
          "SearchTerm": "",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        ptCustomerSubscription = ptCustomerSubscriptionFromJson(jsonResponse.data!);
        ptCustomerSubscriptionList.clear();
        final plan = ptCustomerSubscription!.ptCustomerSubscriptions.firstWhere((element) => element.membershipPlanId == membershipPlan.membershipPlanId);
        ptCustomerSubscriptionList.add(plan);

        debugPrint("plan ===>${membershipPlan.trainerName}");
        debugPrint("plan ===>${ptCustomerSubscriptionList.first.trainerName}");

        setIsSingleLoading(false);
      } else {
        setIsSingleLoading(false);
      }
    } catch (e) {
      setIsSingleLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future homePtCustomerPtSessions({required BuildContext context}) async {
    try {
      setIsSingleLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerPtSessions,
        params: {
          "CustomerUserId": customerUserId,
          "Id": "",
          "SearchTerm": "",
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        homePtCustomerSubscription = ptCustomerSubscriptionFromJson(jsonResponse.data!);
        homePTCustomerSubscriptionList.clear();
        homePTCustomerSubscriptionList.addAll(homePtCustomerSubscription!.ptCustomerSubscriptions);
        setIsSingleLoading(false);
      } else {
        setIsSingleLoading(false);
      }
    } catch (e) {
      setIsSingleLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  bool requestLoading = false;

  void setRequestLoading(bool value) {
    requestLoading = value;
    notifyListeners();
  }

  PtRequestsData? ptRequestsData;

  Future requestPtSessionList({required BuildContext context, required String subscriptionId}) async {
    try {
      setRequestLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().requestPtSessionList,
        params: {
          "CustomerUserId": customerUserId,
          "SubscriptionId": subscriptionId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        ptRequestsData = ptRequestsDataFromJson(jsonResponse.data!);
        debugPrint('ptRequestsData ===>${ptRequestsData?.ptRequests.length}');
        notifyListeners();
        setRequestLoading(false);
      } else {
        setRequestLoading(false);
      }
    } catch (e) {
      setRequestLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future ptSubscriptionOrderSummary({required MembershipPlan membershipPlan, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().subscriptionOrderSummary,
        params: {
          "CustomerUserId": customerUserId,
          "MembershipPlanId": membershipPlan.membershipPlanId,
          "CouponCode": '',
          "SubscriptionId": membershipPlan.subscriptionId,
          "TrainerId": trainerId,
          "TrainerUserId": CommonApiHelper.instance.trainerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        singleMembershipPlan = null;
        singleMembershipPlan = MembershipPlan.fromJson(jsonDecode(jsonResponse.data!));
        setLoading(false);
      } else {
        setLoading(false);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  List<PtRequest> ptsessionList = [];

  Future ptSessionList({required String subscriptionId, required String type, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().ptSessionList,
        params: {
          "SubscriptionId": subscriptionId,
          "Type": type,
          "TrainerId": trainerId,
          "CustomerUserId": customerUserId,
          "TrainerUserId": '',
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        ptsessionList.clear();
        ptsessionList = List.from(response['PTSessions'].map((m) => PtRequest.fromJson(m)));
        setLoading(false);
      } else {
        setLoading(false);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future acceptRejectPtSession({required BuildContext context, required String sessionId, bool accept = true, required MembershipPlan membershipPlan}) async {
    try {
      Loader.show(context);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().acceptRejectPtSession,
        params: {
          "Response": accept ? "ACCEPT" : "REJECT",
          "SessionId": sessionId,
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        Loader.hide(context);
        final response = jsonDecode(jsonResponse.data!);
        List<MembershipPlan> ptCustomerSubscriptions = List<MembershipPlan>.from(response['PTCustomerSubscriptions'].map((e) => MembershipPlan.fromJson(e)));
        membershipPlan.totalPtSessions = ptCustomerSubscriptions.first.totalPtSessions;
        membershipPlan.pendingSessions = ptCustomerSubscriptions.first.pendingSessions;
        membershipPlan.clientNoShow = ptCustomerSubscriptions.first.clientNoShow;
        ptRequestsData?.ptRequests.removeWhere((element) => element.sessionId == sessionId);
        if (accept) {
          if (context.mounted) Utils().toastMessage(backgroundColor: AppColors.primaryLightColor, message: "Session request accepted successfully!");
        } else {
          if (context.mounted) Utils().toastMessage(backgroundColor: AppColors.redCherry, message: "Session request cancelled!");
        }
        notifyListeners();
      } else {
        if (context.mounted) Utils().toastMessage(backgroundColor: Colors.redAccent, message: jsonResponse.message!);
      }
      Loader.hide(context);
    } catch (e) {
      Loader.hide(context);

      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future singleMembershipInfo({required String membershipPlanId, required BuildContext context}) async {
    try {
      setIsSingleLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().singleMembershipInfo,
        params: {
          "CustomerUserId": customerUserId,
          "MembershipPlanId": membershipPlanId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        singleMembershipPlan = MembershipPlan.fromJson(jsonDecode(jsonResponse.data!));
        setIsSingleLoading(false);
      } else {
        setIsSingleLoading(false);
      }
    } catch (e) {
      setIsSingleLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  DateTime startDate = DateTime.now();

  bool coupleCodeApplied = false;

  setCoupleCodeApplied(bool value) {
    coupleCodeApplied = value;
    notifyListeners();
  }

  void removeCoupon() {
    coupleCodeApplied = false;
    couponController.clear();
    notifyListeners();
  }

  void editStartDate(context) {
    final now = DateTime.now();
    showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime(now.year + 1, now.month, now.day)).then((value) {
      if (value != null) {
        startDate = value;
        notifyListeners();
      }
    });
  }

  void clearCoupon() {
    couponController.clear();
    coupleCodeApplied = false;
  }

  Future subscriptionOrderSummary({required String membershipPlanId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().subscriptionOrderSummary,
        params: {
          "CustomerUserId": customerUserId,
          "MembershipPlanId": membershipPlanId,
          "CouponCode": couponController.text,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        singleMembershipPlan = null;
        singleMembershipPlan = MembershipPlan.fromJson(jsonDecode(jsonResponse.data!));
        setLoading(false);
      } else {
        setLoading(false);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

  Future addSubscription({required BuildContext context}) async {
    Loader.show(context);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().addSubscription,
        params: {
          "CustomerUserId": customerUserId,
          "MembershipPlanId": singleMembershipPlan?.membershipPlanId ?? '',
          "PaymentType": 'OL',
          "CouponCodeApplied": singleMembershipPlan?.couponCodeApplied ?? '',
          "SubscriptionStartDate": Utils().getDate(dateTime: startDate),
          "TimeStamp": DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        membershipSubscription = membershipSubscriptionFromJson(jsonResponse.data!);
        final amount = double.parse(membershipSubscription?.price.replaceAll(',', '') ?? "0.0") * 100;
        var options = {
          'key': membershipSubscription?.gatewayKey ?? '',
          'amount': amount,
          'name': membershipSubscription?.membershipName ?? '',
          'description': singleMembershipPlan?.pLanDescription ?? '',
          'send_sms_hash': true,
          "wallet": "0",
          "currency": membershipSubscription?.currencyStd ?? "",
        };
        Loader.hide(context);
        /*Loader.show(context);
        RazorPayPaymentService.service.openCheckout(options);
        final apiData = {
          "CustomerUserId": customerUserId,
          "SubscriptionId": membershipSubscription?.subscriptionId ?? '',
          "TransactionNo": membershipSubscription?.transactionNo ?? '',
          "InstallmentTranxId": membershipSubscription?.installmentTranxId ?? '',
        };
        RazorPayPaymentService.service.apiData.addEntries(apiData.entries);*/
      } else {
        Loader.hide(context);
      }
    } catch (e) {
      Loader.hide(context);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, "Something Went Wrong");
      }
    }
  }

// --------------------- Membership Plans Section End -------------------------------

// --------------------- Recipe Details Section Start -------------------------------
  String _youTubeVideoUrl = "";

  String get youTubeVideoUrl => _youTubeVideoUrl;

  RecipeDiet? recipeDetailsModel;

  Future fetchRecipeDetails({required String masterItemId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().recipeDetails, params: {
        "MasterItemId": masterItemId,
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final recipeDetailsModels = recipeDietFromJson(jsonResponse.data!);
        recipeDetailsModel = recipeDetailsModels;
        _youTubeVideoUrl = recipeDetailsModels.dietList[0].videoLink.youtubeID ?? "";
        mujjafarLog("youTubeVideoUrl: $_youTubeVideoUrl");
        // _videoUrl = YoutubePlayer.convertUrlToId(recipeDetailsModels.dietList![0].videoLink!) ?? "";
        notifyListeners();
        setLoading(false);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", AppString.checkInternetConnection);
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..!", e.toString());
      }
    }
  }

// --------------------- Recipe Details Section End  --------------------------------
// --------------------- Custom Screen Section Start  ------------------------------
  SoponsoredFeedModel? soponsoredFeedModel;

  Future getSponsoredFeeds({required String customerUserId, required String screenName, required BuildContext context}) async {
    try {
      if (screenName.isEmpty) {
        screenName = "CUSTOM_SCREEN";
      }
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().sponsoredFeed,
        params: {
          "CustomerUserId": customerUserId,
          "ScreenName": screenName,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final soponsoredFeedModels = soponsoredFeedModelFromJson(jsonResponse.data!);
        soponsoredFeedModel = soponsoredFeedModels;
        setLoading(false);
        notifyListeners();
      } else {
        setLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
    } catch (e, s) {
      debugPrint("error==>$e $s");
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Error", e.toString());
      }
    }
  }

// --------------------- Custom Screen Section End  -------------------------------

// --------------------- Referral Screen Section Start  ------------------------------
  ReferralNeedsModel? referralNeedsModel;
  GiveReferralNeedList? giveReferralNeedList;
  var needsList = <Filter>[];
  Filter? needs;

  void onNeedsChanged(Filter? f) {
    needs = f;
    notifyListeners();
  }

  // String _referralId = ""; // Example property declaration
  // set referralId(String value) {
  //   _referralId = value;
  // }

  Future getReferralNeeds({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await CacheManager.instance.makeAPICall(
        path: ApiConstants().giveReferralNeedsList,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        final referralNeedsModelData = referralNeedsModelFromJson(jsonResponse.data!);
        referralNeedsModel = referralNeedsModelData;
        needsList.clear();
        referralNeedsModel?.giveReferralNeedList.forEach((e) => needsList.add(Filter(name: e.referralNeedTitle, value: e.referralNeedId)));
        setLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  GymTrafficMeter? gymTrafficMeter;
  GymTrafficMeterStats? gymTrafficMeterStats;

  Traffic? get traffic {
    return gymTrafficMeterStats?.traffic.firstWhere((element) => element.session.toLowerCase() == dropDown.$2.toLowerCase());
  }

  Future gymTrafficMeterStatsApi({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().gymTrafficMeterStats,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        gymTrafficMeterStats = gymTrafficMeterStatsFromJson(jsonResponse.data!);
        setLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  var dropDownList = [
    (AppString.allTime, 'total'),
    (AppString.morning, 'morning'),
    (AppString.afternoon, 'afternoon'),
    (AppString.evening, 'evening'),
  ];
  var dropDown = (AppString.allTime, 'total');

  void onDropDownChanged((String, String)? v) {
    if (v == null) return;
    dropDown = v;
    notifyListeners();
  }

  Future gymTrafficMeterApi({required String customerUserId, required BuildContext context}) async {
    try {
      setLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().gymTrafficMeter,
        params: {
          "CustomerUserId": customerUserId,
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        gymTrafficMeter = gymTrafficMeterFromJson(jsonResponse.data!);
        setLoading(false);
        notifyListeners();
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
    } catch (e) {
      setLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  Future submitReferralForm({required String customerUserId, required BuildContext context}) async {
    if (referralNameController.text.isEmpty) {
      Utils().toastMessage(message: AppString.enterFullName, backgroundColor: Colors.redAccent);
      return;
    } else if (referralMobileNumberController.text.isEmpty) {
      Utils().toastMessage(message: AppString.enterMobileNumber, backgroundColor: Colors.redAccent);
      return;
    } else if (needs == null) {
      Utils().toastMessage(message: AppString.selectReferralNeeds, backgroundColor: Colors.redAccent);
      return;
    } else if (relationWithReferralController.text.isEmpty) {
      Utils().toastMessage(message: AppString.enterRelationWithReferral, backgroundColor: Colors.redAccent);
      return;
    }

    Loader.show(context);
    try {
      setDetailsPass(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(path: ApiConstants().submitReferral, params: {
        "CustomerUserId": customerUserId,
        "ReferralName": referralNameController.text,
        "ReferralNo": referralMobileNumberController.text,
        "ReferralRel": relationWithReferralController.text,
        "referralAddress": referralAddressController.text,
        "ReferralNeed": needs?.value ?? "8",
      });
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        Loader.hide(context);
        if (jsonResponse.message! == "Referral is added") {
          navigateToPreviousScreen(context);
          if (context.mounted) Utils().showInfoMessage(context, AppString.message, jsonResponse.message!);
        } else {
          if (context.mounted) Utils().showInfoMessage(context, AppString.message, jsonResponse.message!);
        }
        referralNameController.clear();
        referralMobileNumberController.clear();
        relationWithReferralController.clear();
        relationWithReferralController.clear();
        referralAddressController.clear();
        needs = null;
        setDetailsPass(false);
      } else {
        setDetailsPass(false);
        if (context.mounted) Utils().showInfoMessage(context, AppString.message, jsonResponse.message!);
      }
      Loader.hide(context);
    } catch (e) {
      Loader.hide(context);
      setDetailsPass(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

// --------------------- Referral Screen Section End  -------------------------------

  /// --------------------- Feedback and complaints -------------------------------

  final feedBackController = TextEditingController();

  Future<void> validateFeedBack({required BuildContext context, required String customerUserId}) async {
    if (feedBackController.text.isEmpty) {
      Utils().toastMessage(message: 'Please enter message', backgroundColor: Colors.redAccent);
      return;
    }
    Loader.show(context);
    try {
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().customerFeedback,
        params: {
          "CustomerUserId": customerUserId,
          "Feedback": feedBackController.text.trim(),
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0) {
        Loader.hide(context);
        navigateToPreviousScreen(context);
        Utils().showSuccessMessage(context, AppString.successMsg, jsonResponse.message ?? "");
        feedBackController.clear();
      } else {
        Loader.hide(context);
        if (context.mounted) Utils().showInfoMessage(context, AppString.message, jsonResponse.message!);
      }
      Loader.hide(context);
    } catch (e) {
      Loader.hide(context);
      setDetailsPass(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        // if(context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

// --------------------- Navigation Section Start  ------------------------------
  Future navigateToDifferentScreen({required String link, required String linkId, required String customerUserId, required String trainerId, required BuildContext context}) async {
    mujjafarLog("navigateToDifferentScreen link: $link");
    mujjafarLog("navigateToDifferentScreen linkId: $linkId");
    switch (link.trim().toUpperCase()) {
      case "TRANSFORMATION":
      case "TESTIMONIALS":
      case "TRANSFORMATIONS":
      case "SUCCESS STORY":
      case "OUR TRANSFORMATIONS":
        navigateToScreen(context, TransformationScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "TRAINER_LIST":
      case "TRAINERS_LIST":
        navigateToScreen(context, TrainersListScreen(customerUserId: customerUserId, trainerId: trainerId));
        // Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "SUBSCRIPTIONS":
      case "MY SERVICES":
      case "SERVICE_SUBSCRIPTIONS":
        navigateToScreen(context, MembershipPlanScreen(customerUserId: customerUserId, trainerId: trainerId, isCustomerPlans: true));
        break;
      case "MY_SUBSCRIPTIONS":
      case "MY SUBSCRIPTIONS":
        navigateToScreen(context, MySubscriptionScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "DIET_PLAN":
      case "DIET PLAN":
      case "MEAL PLAN":
      case "MY MEAL PLAN":
      case "QUANTIFIED DIET PLAN":
      case "MY DIET PLAN":
      case "NUTRITION PLAN":
      case "MY DIET":
      case "MEAL PLANNING":
      case "FREE_DIET":
        navigateToScreen(context, DietPlansScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "WEEKLY DIET ANALYSIS":
      case "MY DIET REPORT":
      case "WEEKLY ANALYSIS":
        navigateToScreen(context, DietInsightsScreen(customerUserId: customerUserId));
        break;

      case "MY_OFFER_STORE":
      case "SINGLE_OFFER_DETAILS":
      case "OFFER_STORE":
        navigateToScreen(context, OffersScreen(callCDSApi: '',));
        break;

      case "GIVE REFERRALS":
      case "GIVE_REFERRAL":
        navigateToScreen(context, ReferralScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;
      case "TRAFFIC":
      case "LIVE_TRAFFIC":
        navigateToScreen(context, LiveGymTrafficScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "WORKOUT_PLAN":
      case "WORKOUT PLAN":
      case "YOGA PLAN":
      case "RUNNING PROGRAM":
      case "MY RUNNING PROGRAM":
      case "EXERCISE PLAN":
      case "STRUCTURAL WORKOUT PLAN":
      case "MY WORKOUT PLAN":
      case "FITNESS PLAN":
      case "TRAINING PLAN":
      case "MY EXERCISE PLAN":
      case "MY WORKOUT":
        navigateToScreen(context, MyWorkoutPlanScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "CHECK-IN REPORTS":
        final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
        classesViewModel.customerUserId = customerUserId;
        classesViewModel.trainerId = trainerId;
        navigateToScreen(context, CheckCalenderInsightScreen());
        break;

      case "WORKOUT ANALYSIS":
      case "WEIGHT TRAINING ANALYSIS":
      case "RUNNING ANALYSIS":
      case "YOGA ANALYSIS":
      case "MY WORKOUT REPORTS":
      case "WORKOUT_ANALYSIS":
      case "FITNESS ANALYSIS":
        navigateToScreen(context, WorkoutInsightScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "DIET_ANALYSIS":
        navigateToScreen(context, DietInsightsScreen(customerUserId: customerUserId));
        break;

      case "CARDIO ANALYSIS":
      case "CARDIO_ANALYSIS":
      case "TRACK CARDIO":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ACTIVITIES":
      case "CHECKED_IN":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "FITNESS GOAL":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "WEIGHT":
      case "LOG WEIGHT":
      case "LOG_WEIGHT":
        navigateToScreen(context, WeightTargetScreen(trainerId: trainerId, customerUserId: customerUserId, currentWeight: homeScreenModel!.currentWeightInKg));
        break;

      case "TOOLS":
      case "FITNESS TOOLS":
      case "FITNESS_TOOLS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "BODY MEASUREMENTS":
      case "MEASUREMENT":
      case "MEASUREMENTS":
      case "PROGRESS":
      case "MY CHECKUPS":
      case "CHECKINS":
      case "MEASUREMENT_LIST":
      case "TRACKER":
        navigateToScreen(context, ClientMeasurementScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "TRAINER":
      case "TRAINER_PROFILE":
        navigateToScreen(context, CustomerMyCoachScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "MY TIMELINE":
        navigateToScreen(context, CommunityScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "CONTACT":
        navigateToScreen(context, ContactUsScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "RULES":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "NOTICES":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "FEEDBACK":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "RESTARTAPP":
      case "RESTART_APP":
        nextScreenReplace(context, NormalBottomNavigationBar(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "SERVICE_TAB":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "MEMBERSHIP":
      case "SERVICES":
      case "PTSUBSCRIPTION":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "PROFILE":
        navigateToScreen(context, CustomerMyProfileScreen(trainerId: trainerId, customerUserType: "Customer", customerUserId: customerUserId, trainerUserId: trainerId, screenType: "navigateToMyProfile"));
        break;

      case "COMPLETE_PROFILE":
        navigateToScreen(context, CustomerEditProfileScreen(trainerId: trainerId, customerUserType: "Customer", customerUserId: customerUserId));
        break;

      case "POST":
      case "COMMUNITY_TAB":
        navigateToScreen(context, CommunityScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "FRIEND_REQUEST":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "SUBSCRIPTION_DETAILS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "MEDICAL_HISTORY":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "WEB_WITH_DATA":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "EXTERNAL_WEB":
        linkId.startsWith("https://") ? Utils.launchUrlUtils(linkId) : Utils().showErrorMessage(context, AppString.message, "${AppString.invalid} Link: $linkId");
        break;

      case "EXTERNAL_WEB_WITH_DATA":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "TRAINER_FREE_TRIAL":
      case "FREE_TRIAL":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "TOTAL_CHECKINS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "VIDEO":
      case "VIDEO PLAYER":
      case "VIDEO_PLAYER":
        WebViewScreen(link: linkId);
        break;

      case "EXERCISE VOLUME GRAPHS":
      case "PERSONAL_RECORDS":
      case "EXERCISE VOLUME ANALYSIS":
      case "EXERCISE_VOLUME_GRAPHS":
      case "EXERCISE GRAPH":
      case "EXERCISE VOLUME GRAPH":
        navigateToScreen(context, ExerciseGraphScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "OFFER_DETAILS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "OFFERS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "JOIN_LIVE_SESSION":
      case "VIDEO_CALL":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "VIEW_PARQ_FORM":
      case "MY FITNESS FORM":
      case "FITNESS FORM":
      case "FITNESS_FORM":
        navigateToScreen(context, FitnessFormScreen(customerUserId: customerUserId, trainerId: trainerId, taskId: '', challengeId: ''));
        break;

      case "STEPS":
      case "STEPS TRACKER":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "PHYSIO_FORM":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "RECIPES":
      case "VEGAN RECIPES":
      case "HEALTHY RECIPES":
      case "RECIPE_LIST":
      case "SHOW_MY_RECIPE_LIST":
        navigateToScreen(context, RecipesListingScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "FACEBOOK":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "INSTAGRAM":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "LINKEDIN":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "WEBSITE":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "APPOINTMENTS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "HYDRATION":
      case "MY WATER CONSUMPTION":
      case "WATER INTAKE":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "PROGRAMS":
      case "MY PROGRAMS":
      case "OWN_PROGRAM_LIST":
        navigateToScreen(context, ProgramsScreen(customerUserId: customerUserId, trainerId: trainerId, programId: ''));
        break;

      case "FREE_WORKOUT":
        navigateToScreen(context, SelectBodyPartScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "OFFLINE_TRAINERS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ONLINE_TRAINERS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "BROWSE_CLASSES":
      case "CLASSES":
      case "CLASSES_LIST":
        navigateToScreen(context, ClassesScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "ABOUT US":
      case "ABOUT_US":
        navigateToScreen(context, AboutUsScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "TRACK_WORKOUT":
      case "TRACK WORKOUT":
      case "EXERCISE LIBRARY":
        navigateToScreen(context, WorkoutTrackerScreen(customerUserId: customerUserId, trainerId: trainerId, trackerDate: DateTime.now()));
        break;

      case "WORKSHOP_LISTING":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "MY_WORKSHOP":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "COURSES_LISTING":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "MY_COURSES":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "COURSE_DETAILS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "LESSONS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ASSESSMENT":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "SINGLE_CALCULATOR":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "DIARY_LISTING":
      case "DIARY":
      case "MY DIARY":
      case "JOURNAL":
        navigateToScreen(context, ClientDiaryScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "ADD_DIARY":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_CATEGORY_LIST":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_PRODUCT_LIST":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_PRODUCT_DETAILS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_CART_LIST":
      case "CART":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_ORDER_HISTORY":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_STORE_LIST":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ECOMMERCE_STORE_DETAILS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "CHALLENGE_LIST":
        navigateToScreen(context, HomeWorkListingScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;

      case "CHALLENGE_DETAILS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "CHALLENGE_BOARD_LIST":
      case "CHALLENGE_OWN_BOARD_LIST":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "POSTURE_REMINDER":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "CUSTOM_SCREEN":
        navigateToScreen(context, CustomScreen(customerUserId: customerUserId, trainerId: trainerId, screenName: linkId, routes: []));
        break;

      case "HERBALIFE PRODUCTS":
      case "NUTRITION SUPPORT":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "TESTIMONIALS_TAB":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "HOW IT STARTS_TAB":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "PACKAGES":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "STORE":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "SLEEP TRACKER":
      case "SLEEP_TRACKER":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "HEALTH BLOGS":
      case "HEALTH BOLGS":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "VR Fitness":
        WebViewScreen(link: "http://onelink.to/eefzue");
        break;

      case "SCI-FI RIDES":
        WebViewScreen(link: "http://onelink.to/c3fud3");
        break;

      case "CUSTOMISED_MEAL_SUPPORT":
        Utils().snackBarMessage(context, AppString.comingSoonTitle, AppString.comingSoonDescription, AppColors.primaryLightColor, Icons.near_me_rounded);
        break;

      case "ADD_MEASUREMENT":
        navigateToScreen(context, AddCustomerMeasurementScreen(customerUserID: customerUserId, trainerID: trainerId, challengeId: "", taskId: ""));
        break;

      case "CUSTOM_SCREEN_2":
      case "CUSTOM_SCREEN_3":
      case "CUSTOM_SCREEN_4":
      case "CUSTOM_SCREEN_5":
      case "Custom Screen":
        navigateToScreen(context, CustomScreen(customerUserId: customerUserId, trainerId: trainerId, screenName: link, routes: const [""]));
        break;

      case "WEB":
        navigateToScreen(context, WebViewScreen(link: linkId));
        break;

      default:
        break;
    }
  }

// --------------------- Navigation Section End  -------------------------------

// --------------------- Secondary Banners Navigation Section Start  ------------------------------
  Future navigateFromSecondaryBanner({required String type, required String customerUserId, required String trainerId, required BuildContext context, required String linkId}) async {
    switch (type) {
      case "RECIPE_LIST":
        navigateToScreen(context, RecipesListingScreen(customerUserId: customerUserId, trainerId: trainerId));
        break;
      case "CUSTOM_SCREEN":
        mujjafarLog("INSIDE CUSTOM SCREEN");
        navigateToScreen(
            context,
            CustomScreen(
              customerUserId: customerUserId,
              trainerId: trainerId,
              screenName: type,
              routes: const [""],
            ));
        break;
      case "WEB":
        navigateToScreen(context, WebViewScreen(link: linkId));
        break;
      default:
        break;
    }
  }

// --------------------- Secondary Banners Navigation Section End  -------------------------------

  void logout(BuildContext context) {
    Navigator.pop(context);
    clearAllData();
    final workoutModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    workoutModel.cancelTimer();
    workoutModel.markCheckout(context);
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
  }
}

class ChallengeLevel {
  final String levelCode;
  final String levelImage;
  final String levelDescription;
  final double levelValue;

  ChallengeLevel({
    required this.levelCode,
    required this.levelImage,
    required this.levelDescription,
    required this.levelValue,
  });
}
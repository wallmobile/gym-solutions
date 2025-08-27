import 'dart:convert';

YdlFeaturesModel ydlFeaturesModelFromJson(String str) => YdlFeaturesModel.fromJson(json.decode(str));

String ydlFeaturesModelToJson(YdlFeaturesModel data) => json.encode(data.toJson());


class YdlFeaturesModel {
  int? showPaymentOption;
  int? allowWorkout;
  String? appUpdateMsg;
  int? allowGymTrafficMeter;
  int? allowChatbot;
  String? isLogout;
  int? allowDiet;
  String? isCompulsoryUpdate;
  int? allowAdvertisment;
  String? isCommunityAllowed;
  CheckList? checkList;
  int? allowCheckin;

  YdlFeaturesModel(
      {this.showPaymentOption,
        this.allowWorkout,
        this.appUpdateMsg,
        this.allowGymTrafficMeter,
        this.allowChatbot,
        this.isLogout,
        this.allowDiet,
        this.isCompulsoryUpdate,
        this.allowAdvertisment,
        this.isCommunityAllowed,
        this.checkList,
        this.allowCheckin});

  YdlFeaturesModel.fromJson(Map<String, dynamic> json) {
    showPaymentOption = json['ShowPaymentOption'];
    allowWorkout = json['AllowWorkout'];
    appUpdateMsg = json['AppUpdateMsg'];
    allowGymTrafficMeter = json['AllowGymTrafficMeter'];
    allowChatbot = json['AllowChatbot'];
    isLogout = json['IsLogout'];
    allowDiet = json['AllowDiet'];
    isCompulsoryUpdate = json['isCompulsoryUpdate'];
    allowAdvertisment = json['AllowAdvertisment'];
    isCommunityAllowed = json['IsCommunityAllowed'];
    checkList = json['CheckList'] != null
        ? CheckList.fromJson(json['CheckList'])
        : null;
    allowCheckin = json['AllowCheckin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ShowPaymentOption'] = showPaymentOption;
    data['AllowWorkout'] = allowWorkout;
    data['AppUpdateMsg'] = appUpdateMsg;
    data['AllowGymTrafficMeter'] = allowGymTrafficMeter;
    data['AllowChatbot'] = allowChatbot;
    data['IsLogout'] = isLogout;
    data['AllowDiet'] = allowDiet;
    data['isCompulsoryUpdate'] = isCompulsoryUpdate;
    data['AllowAdvertisment'] = allowAdvertisment;
    data['IsCommunityAllowed'] = isCommunityAllowed;
    if (checkList != null) {
      data['CheckList'] = checkList!.toJson();
    }
    data['AllowCheckin'] = allowCheckin;
    return data;
  }
}

class CheckList {
  String? isNewCustomer;
  String? isWOPlanAssigned;
  String? canViewPhysioForm;
  String? showBatchesForCheckIn;
  String? showEcommerceHomePage;
  String? canWhatsAppTrainer;
  String? displayDate;
  String? isCommunityFeatureAllowed;
  String? measurementUrl;
  String? restrictTaskWithTime;
  String? showHomeNotification;
  String? showAssessment;
  String? isCustomerBlocked;
  String? isPTTabAllowed;
  String? showFutureAndHistoryDiets;
  String? showWaterIntake;
  String? isOnlineTrainingApp;
  String? canReferFriend;
  String? isPlansAvailable;
  String? showQuickAction;
  String? showServiceBanners;
  String? fitnessCenterPrivacyTermsURL;
  String? showExerciseVolumeGraph;
  String? showAddRecipe;
  String? yDLTermsURL;
  String? dROPBOXACCESSTOKEN;
  String? allowCourses;
  String? canChat;
  String? isFlutterChatFeature;
  String? isAccepted;
  String? showSlotDateWiseOrderHistory;
  String? isAutoCheckInAllowed;
  String? isExpired;
  String? canBookAppointment;
  String? showBatchInfo;
  String? showServiceImageOnTop;
  String? isQRTabAllowed;
  String? isMultiFCLogin;
  String? showCustomClientForm;
  String? showDietPlanPdfScreen;
  String? isYoga;
  String? isCardioAllowed;
  String? categoryId;
  String? ecommerceProductListType;
  String? isYDmembership;
  String? isClassesAllowed;
  String? showTrackActivity;
  String? chatId;
  String? isAllowedEcommerce;
  String? showAppointment;
  String? showTransformationBeforeTrackActivity;
  String? canViewPARQForm;
  String? isPersonalized;
  String? isWeightTrainingAllowed;
  String? cartNoteAndAddressSupportToBuySubscription;
  String? showWorkshop;
  String? showCaloriesBreakdown;
  String? canCallTrainer;
  String? isWOPlanAllowed;
  String? isSubscribed;
  String? hidePincode;
  String? canEditMeal;
  String? showCaloriesBreakdownCustomer;
  String? showMyActivities;
  String? willSubscriptionExpire;
  String? canFreezeMemberships;
  String? showSubscriptionStartDate;
  String? termsMessage;
  String? restrictScreenshot;
  String? isCustomFormAvailable;
  String? showTrainerNameInHomePage;
  String? fitnessCenterTermsUserURL;
  String? canUploadVideo;
  String? isOnlineSubscribed;
  String? showWorkoutModule;
  String? paidClientCanJoinLiveSession;
  String? trainerId;
  String? showAddTransformationButton;
  String? canAddFood;
  String? enableDietNotePic;
  String? showAddBodyTemperatureBottomSheet;
  String? showSubscriptionBuyPrice;
  String? isCenterActive;
  String? showDietModule;
  String? isAllowedEcommerceCashPayment;
  String? allowRecipes;
  String? showClapsRankInChallenges;
  String? showEcommerceSubscribe;
  String? isExternalLinkCheckIn;
  String? iSPAYMENTENABLED;
  String? showSleepTracker;
  String? showChallengePlayerOfTheDay;
  String? isDietPlanAssigned;
  String? isTrafficAllowed;
  String? isCustomScreenTabAllow;
  String? multiGym;
  String? isDietPlanAllowed;
  String? courseHomePage;
  String? showSubscriptionTotalPrice;
  String? showBrowsePlanOption;
  String? makeSecondaryBannersHorizontal;

  CheckList(
      {this.isNewCustomer,
        this.isWOPlanAssigned,
        this.canViewPhysioForm,
        this.showBatchesForCheckIn,
        this.showEcommerceHomePage,
        this.canWhatsAppTrainer,
        this.displayDate,
        this.isCommunityFeatureAllowed,
        this.measurementUrl,
        this.restrictTaskWithTime,
        this.showHomeNotification,
        this.showAssessment,
        this.isCustomerBlocked,
        this.isPTTabAllowed,
        this.showFutureAndHistoryDiets,
        this.showWaterIntake,
        this.isOnlineTrainingApp,
        this.canReferFriend,
        this.isPlansAvailable,
        this.showQuickAction,
        this.showServiceBanners,
        this.fitnessCenterPrivacyTermsURL,
        this.showExerciseVolumeGraph,
        this.showAddRecipe,
        this.yDLTermsURL,
        this.dROPBOXACCESSTOKEN,
        this.allowCourses,
        this.canChat,
        this.isFlutterChatFeature,
        this.isAccepted,
        this.showSlotDateWiseOrderHistory,
        this.isAutoCheckInAllowed,
        this.isExpired,
        this.canBookAppointment,
        this.showBatchInfo,
        this.showServiceImageOnTop,
        this.isQRTabAllowed,
        this.isMultiFCLogin,
        this.showCustomClientForm,
        this.showDietPlanPdfScreen,
        this.isYoga,
        this.isCardioAllowed,
        this.categoryId,
        this.ecommerceProductListType,
        this.isYDmembership,
        this.isClassesAllowed,
        this.showTrackActivity,
        this.chatId,
        this.isAllowedEcommerce,
        this.showAppointment,
        this.showTransformationBeforeTrackActivity,
        this.canViewPARQForm,
        this.isPersonalized,
        this.isWeightTrainingAllowed,
        this.cartNoteAndAddressSupportToBuySubscription,
        this.showWorkshop,
        this.showCaloriesBreakdown,
        this.canCallTrainer,
        this.isWOPlanAllowed,
        this.isSubscribed,
        this.hidePincode,
        this.canEditMeal,
        this.showCaloriesBreakdownCustomer,
        this.showMyActivities,
        this.willSubscriptionExpire,
        this.canFreezeMemberships,
        this.showSubscriptionStartDate,
        this.termsMessage,
        this.restrictScreenshot,
        this.isCustomFormAvailable,
        this.showTrainerNameInHomePage,
        this.fitnessCenterTermsUserURL,
        this.canUploadVideo,
        this.isOnlineSubscribed,
        this.showWorkoutModule,
        this.paidClientCanJoinLiveSession,
        this.trainerId,
        this.showAddTransformationButton,
        this.canAddFood,
        this.enableDietNotePic,
        this.showAddBodyTemperatureBottomSheet,
        this.showSubscriptionBuyPrice,
        this.isCenterActive,
        this.showDietModule,
        this.isAllowedEcommerceCashPayment,
        this.allowRecipes,
        this.showClapsRankInChallenges,
        this.showEcommerceSubscribe,
        this.isExternalLinkCheckIn,
        this.iSPAYMENTENABLED,
        this.showSleepTracker,
        this.showChallengePlayerOfTheDay,
        this.isDietPlanAssigned,
        this.isTrafficAllowed,
        this.isCustomScreenTabAllow,
        this.multiGym,
        this.isDietPlanAllowed,
        this.courseHomePage,
        this.showSubscriptionTotalPrice,
        this.showBrowsePlanOption,
        this.makeSecondaryBannersHorizontal});

  CheckList.fromJson(Map<String, dynamic> json) {
    isNewCustomer = json['IsNewCustomer'];
    isWOPlanAssigned = json['IsWOPlanAssigned'];
    canViewPhysioForm = json['CanViewPhysioForm'];
    showBatchesForCheckIn = json['ShowBatchesForCheckIn'];
    showEcommerceHomePage = json['ShowEcommerceHomePage'];
    canWhatsAppTrainer = json['CanWhatsAppTrainer'];
    displayDate = json['DisplayDate'];
    isCommunityFeatureAllowed = json['IsCommunityFeatureAllowed'];
    measurementUrl = json['MeasurementUrl'];
    restrictTaskWithTime = json['RestrictTaskWithTime'];
    showHomeNotification = json['ShowHomeNotification'];
    showAssessment = json['ShowAssessment'];
    isCustomerBlocked = json['isCustomerBlocked'];
    isPTTabAllowed = json['IsPTTabAllowed'];
    showFutureAndHistoryDiets = json['ShowFutureAndHistoryDiets'];
    showWaterIntake = json['ShowWaterIntake'];
    isOnlineTrainingApp = json['IsOnlineTrainingApp'];
    canReferFriend = json['CanReferFriend'];
    isPlansAvailable = json['IsPlansAvailable'];
    showQuickAction = json['ShowQuickAction'];
    showServiceBanners = json['ShowServiceBanners'];
    fitnessCenterPrivacyTermsURL = json['FitnessCenterPrivacyTermsURL'];
    showExerciseVolumeGraph = json['ShowExerciseVolumeGraph'];
    showAddRecipe = json['ShowAddRecipe'];
    yDLTermsURL = json['YDLTermsURL'];
    dROPBOXACCESSTOKEN = json['DROPBOX_ACCESS_TOKEN'];
    allowCourses = json['AllowCourses'];
    canChat = json['CanChat'];
    isFlutterChatFeature = json['IsFlutterChatFeature'];
    isAccepted = json['isAccepted'];
    showSlotDateWiseOrderHistory = json['ShowSlotDateWiseOrderHistory'];
    isAutoCheckInAllowed = json['IsAutoCheckInAllowed'];
    isExpired = json['IsExpired'];
    canBookAppointment = json['CanBookAppointment'];
    showBatchInfo = json['ShowBatchInfo'];
    showServiceImageOnTop = json['ShowServiceImageOnTop'];
    isQRTabAllowed = json['IsQRTabAllowed'];
    isMultiFCLogin = json['IsMultiFCLogin'];
    showCustomClientForm = json['ShowCustomClientForm'];
    showDietPlanPdfScreen = json['ShowDietPlanPdfScreen'];
    isYoga = json['IsYoga'];
    isCardioAllowed = json['IsCardioAllowed'];
    categoryId = json['CategoryId'];
    ecommerceProductListType = json['EcommerceProductListType'];
    isYDmembership = json['isYDmembership'];
    isClassesAllowed = json['IsClassesAllowed'];
    showTrackActivity = json['ShowTrackActivity'];
    chatId = json['ChatId'];
    isAllowedEcommerce = json['IsAllowedEcommerce'];
    showAppointment = json['ShowAppointment'];
    showTransformationBeforeTrackActivity =
    json['ShowTransformationBeforeTrackActivity'];
    canViewPARQForm = json['CanViewPARQForm'];
    isPersonalized = json['IsPersonalized'];
    isWeightTrainingAllowed = json['IsWeightTrainingAllowed'];
    cartNoteAndAddressSupportToBuySubscription =
    json['CartNoteAndAddressSupportToBuySubscription'];
    showWorkshop = json['ShowWorkshop'];
    showCaloriesBreakdown = json['ShowCaloriesBreakdown'];
    canCallTrainer = json['CanCallTrainer'];
    isWOPlanAllowed = json['IsWOPlanAllowed'];
    isSubscribed = json['IsSubscribed'];
    hidePincode = json['HidePincode'];
    canEditMeal = json['CanEditMeal'];
    showCaloriesBreakdownCustomer = json['ShowCaloriesBreakdownCustomer'];
    showMyActivities = json['ShowMyActivities'];
    willSubscriptionExpire = json['willSubscriptionExpire'];
    canFreezeMemberships = json['CanFreezeMemberships'];
    showSubscriptionStartDate = json['ShowSubscriptionStartDate'];
    termsMessage = json['TermsMessage'];
    restrictScreenshot = json['RestrictScreenshot'];
    isCustomFormAvailable = json['IsCustomFormAvailable'];
    showTrainerNameInHomePage = json['ShowTrainerNameInHomePage'];
    fitnessCenterTermsUserURL = json['FitnessCenterTermsUserURL'];
    canUploadVideo = json['CanUploadVideo'];
    isOnlineSubscribed = json['IsOnlineSubscribed'];
    showWorkoutModule = json['ShowWorkoutModule'];
    paidClientCanJoinLiveSession = json['PaidClientCanJoinLiveSession'];
    trainerId = json['TrainerId'];
    showAddTransformationButton = json['ShowAddTransformationButton'];
    canAddFood = json['CanAddFood'];
    enableDietNotePic = json['EnableDietNotePic'];
    showAddBodyTemperatureBottomSheet =
    json['ShowAddBodyTemperatureBottomSheet'];
    showSubscriptionBuyPrice = json['ShowSubscriptionBuyPrice'];
    isCenterActive = json['isCenterActive'];
    showDietModule = json['ShowDietModule'];
    isAllowedEcommerceCashPayment = json['IsAllowedEcommerceCashPayment'];
    allowRecipes = json['AllowRecipes'];
    showClapsRankInChallenges = json['ShowClapsRankInChallenges'];
    showEcommerceSubscribe = json['ShowEcommerceSubscribe'];
    isExternalLinkCheckIn = json['IsExternalLinkCheckIn'];
    iSPAYMENTENABLED = json['IS_PAYMENT_ENABLED'];
    showSleepTracker = json['ShowSleepTracker'];
    showChallengePlayerOfTheDay = json['ShowChallengePlayerOfTheDay'];
    isDietPlanAssigned = json['IsDietPlanAssigned'];
    isTrafficAllowed = json['IsTrafficAllowed'];
    isCustomScreenTabAllow = json['IsCustomScreenTabAllow'];
    multiGym = json['MultiGym'];
    isDietPlanAllowed = json['IsDietPlanAllowed'];
    courseHomePage = json['CourseHomePage'];
    showSubscriptionTotalPrice = json['ShowSubscriptionTotalPrice'];
    showBrowsePlanOption = json['ShowBrowsePlanOption'];
    makeSecondaryBannersHorizontal = json['MakeSecondaryBannersHorizontal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsNewCustomer'] = isNewCustomer;
    data['IsWOPlanAssigned'] = isWOPlanAssigned;
    data['CanViewPhysioForm'] = canViewPhysioForm;
    data['ShowBatchesForCheckIn'] = showBatchesForCheckIn;
    data['ShowEcommerceHomePage'] = showEcommerceHomePage;
    data['CanWhatsAppTrainer'] = canWhatsAppTrainer;
    data['DisplayDate'] = displayDate;
    data['IsCommunityFeatureAllowed'] = isCommunityFeatureAllowed;
    data['MeasurementUrl'] = measurementUrl;
    data['RestrictTaskWithTime'] = restrictTaskWithTime;
    data['ShowHomeNotification'] = showHomeNotification;
    data['ShowAssessment'] = showAssessment;
    data['isCustomerBlocked'] = isCustomerBlocked;
    data['IsPTTabAllowed'] = isPTTabAllowed;
    data['ShowFutureAndHistoryDiets'] = showFutureAndHistoryDiets;
    data['ShowWaterIntake'] = showWaterIntake;
    data['IsOnlineTrainingApp'] = isOnlineTrainingApp;
    data['CanReferFriend'] = canReferFriend;
    data['IsPlansAvailable'] = isPlansAvailable;
    data['ShowQuickAction'] = showQuickAction;
    data['ShowServiceBanners'] = showServiceBanners;
    data['FitnessCenterPrivacyTermsURL'] = fitnessCenterPrivacyTermsURL;
    data['ShowExerciseVolumeGraph'] = showExerciseVolumeGraph;
    data['ShowAddRecipe'] = showAddRecipe;
    data['YDLTermsURL'] = yDLTermsURL;
    data['DROPBOX_ACCESS_TOKEN'] = dROPBOXACCESSTOKEN;
    data['AllowCourses'] = allowCourses;
    data['CanChat'] = canChat;
    data['IsFlutterChatFeature'] = isFlutterChatFeature;
    data['isAccepted'] = isAccepted;
    data['ShowSlotDateWiseOrderHistory'] = showSlotDateWiseOrderHistory;
    data['IsAutoCheckInAllowed'] = isAutoCheckInAllowed;
    data['IsExpired'] = isExpired;
    data['CanBookAppointment'] = canBookAppointment;
    data['ShowBatchInfo'] = showBatchInfo;
    data['ShowServiceImageOnTop'] = showServiceImageOnTop;
    data['IsQRTabAllowed'] = isQRTabAllowed;
    data['IsMultiFCLogin'] = isMultiFCLogin;
    data['ShowCustomClientForm'] = showCustomClientForm;
    data['ShowDietPlanPdfScreen'] = showDietPlanPdfScreen;
    data['IsYoga'] = isYoga;
    data['IsCardioAllowed'] = isCardioAllowed;
    data['CategoryId'] = categoryId;
    data['EcommerceProductListType'] = ecommerceProductListType;
    data['isYDmembership'] = isYDmembership;
    data['IsClassesAllowed'] = isClassesAllowed;
    data['ShowTrackActivity'] = showTrackActivity;
    data['ChatId'] = chatId;
    data['IsAllowedEcommerce'] = isAllowedEcommerce;
    data['ShowAppointment'] = showAppointment;
    data['ShowTransformationBeforeTrackActivity'] =
        showTransformationBeforeTrackActivity;
    data['CanViewPARQForm'] = canViewPARQForm;
    data['IsPersonalized'] = isPersonalized;
    data['IsWeightTrainingAllowed'] = isWeightTrainingAllowed;
    data['CartNoteAndAddressSupportToBuySubscription'] =
        cartNoteAndAddressSupportToBuySubscription;
    data['ShowWorkshop'] = showWorkshop;
    data['ShowCaloriesBreakdown'] = showCaloriesBreakdown;
    data['CanCallTrainer'] = canCallTrainer;
    data['IsWOPlanAllowed'] = isWOPlanAllowed;
    data['IsSubscribed'] = isSubscribed;
    data['HidePincode'] = hidePincode;
    data['CanEditMeal'] = canEditMeal;
    data['ShowCaloriesBreakdownCustomer'] = showCaloriesBreakdownCustomer;
    data['ShowMyActivities'] = showMyActivities;
    data['willSubscriptionExpire'] = willSubscriptionExpire;
    data['CanFreezeMemberships'] = canFreezeMemberships;
    data['ShowSubscriptionStartDate'] = showSubscriptionStartDate;
    data['TermsMessage'] = termsMessage;
    data['RestrictScreenshot'] = restrictScreenshot;
    data['IsCustomFormAvailable'] = isCustomFormAvailable;
    data['ShowTrainerNameInHomePage'] = showTrainerNameInHomePage;
    data['FitnessCenterTermsUserURL'] = fitnessCenterTermsUserURL;
    data['CanUploadVideo'] = canUploadVideo;
    data['IsOnlineSubscribed'] = isOnlineSubscribed;
    data['ShowWorkoutModule'] = showWorkoutModule;
    data['PaidClientCanJoinLiveSession'] = paidClientCanJoinLiveSession;
    data['TrainerId'] = trainerId;
    data['ShowAddTransformationButton'] = showAddTransformationButton;
    data['CanAddFood'] = canAddFood;
    data['EnableDietNotePic'] = enableDietNotePic;
    data['ShowAddBodyTemperatureBottomSheet'] =
        showAddBodyTemperatureBottomSheet;
    data['ShowSubscriptionBuyPrice'] = showSubscriptionBuyPrice;
    data['isCenterActive'] = isCenterActive;
    data['ShowDietModule'] = showDietModule;
    data['IsAllowedEcommerceCashPayment'] = isAllowedEcommerceCashPayment;
    data['AllowRecipes'] = allowRecipes;
    data['ShowClapsRankInChallenges'] = showClapsRankInChallenges;
    data['ShowEcommerceSubscribe'] = showEcommerceSubscribe;
    data['IsExternalLinkCheckIn'] = isExternalLinkCheckIn;
    data['IS_PAYMENT_ENABLED'] = iSPAYMENTENABLED;
    data['ShowSleepTracker'] = showSleepTracker;
    data['ShowChallengePlayerOfTheDay'] = showChallengePlayerOfTheDay;
    data['IsDietPlanAssigned'] = isDietPlanAssigned;
    data['IsTrafficAllowed'] = isTrafficAllowed;
    data['IsCustomScreenTabAllow'] = isCustomScreenTabAllow;
    data['MultiGym'] = multiGym;
    data['IsDietPlanAllowed'] = isDietPlanAllowed;
    data['CourseHomePage'] = courseHomePage;
    data['ShowSubscriptionTotalPrice'] = showSubscriptionTotalPrice;
    data['ShowBrowsePlanOption'] = showBrowsePlanOption;
    data['MakeSecondaryBannersHorizontal'] =
        makeSecondaryBannersHorizontal;
    return data;
  }
}
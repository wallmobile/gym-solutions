// To parse this JSON data, do
//
//     final trainerLoginModel = trainerLoginModelFromJson(jsonString);

import 'dart:convert';

CustomerLoginModel customerLoginModelFromJson(String str) => CustomerLoginModel.fromJson(json.decode(str));

String customerLoginModelToJson(CustomerLoginModel data) => json.encode(data.toJson());

class CustomerLoginModel {
  CheckList? checkList;
  String? customerLastName;
  String? customerProfilePic;
  String? customerFirstName;
  String? motivationStatus;
  String? customerCoverPic;
  String? customerUserId;
  String? customerEmail;
  String? customerMobile;
  String? customerGender;
  String? payload;

  CustomerLoginModel(
      {this.checkList,
        this.customerLastName,
        this.customerProfilePic,
        this.customerFirstName,
        this.motivationStatus,
        this.customerCoverPic,
        this.customerUserId,
        this.customerEmail,
        this.customerMobile,
        this.customerGender,
        this.payload,
      });

  CustomerLoginModel.fromJson(Map<String, dynamic> json) {
    checkList = json['CheckList'] != null ? CheckList.fromJson(json['CheckList']) : null;
    customerLastName = json['CustomerLastName'];
    customerProfilePic = json['CustomerProfilePic'];
    customerFirstName = json['CustomerFirstName'];
    motivationStatus = json['MotivationStatus'];
    customerCoverPic = json['CustomerCoverPic'];
    customerUserId = json['CustomerUserId'];
    customerEmail = json['CustomerEmail'];
    customerMobile = json['CustomerMobile'];
    customerGender = json['CustomerGender'];
    payload = json['Payload'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (checkList != null) {
      data['CheckList'] = checkList!.toJson();
    }
    data['CustomerLastName'] = customerLastName;
    data['CustomerProfilePic'] = customerProfilePic;
    data['CustomerFirstName'] = customerFirstName;
    data['MotivationStatus'] = motivationStatus;
    data['CustomerCoverPic'] = customerCoverPic;
    data['CustomerUserId'] = customerUserId;
    data['CustomerEmail'] = customerEmail;
    data['CustomerMobile'] = customerMobile;
    data['CustomerGender'] = customerGender;
    return data;
  }
}

class CheckList {
  String? isDietPlanAllowed;
  String? restrictScreenshot;
  String? showWorkoutModule;
  String? showWaterIntake;
  String? isTrafficAllowed;
  String? courseHomePage;
  String? cartNoteAndAddressSupportToBuySubscription;
  String? showSlotDateWiseOrderHistory;
  String? showCaloriesBreakdown;
  String? canViewPhysioForm;
  String? isNewCustomer;
  String? canChat;
  String? isPersonalized;
  String? isQRTabAllowed;
  String? showSubscriptionStartDate;
  String? showCustomClientForm;
  String? showDietModule;
  String? isClassesAllowed;
  String? willSubscriptionExpire;
  String? isExternalLinkCheckIn;
  String? isDietPlanAssigned;
  String? restrictTaskWithTime;
  String? fitnessCenterPrivacyTermsURL;
  String? showTrackActivity;
  String? isMultiFCLogin;
  String? isFlutterChatFeature;
  String? multiGym;
  String? canEditMeal;
  String? isWOPlanAllowed;
  String? makeSecondaryBannersHorizontal;
  String? isAccepted;
  String? isCustomFormAvailable;
  String? showAssessment;
  String? showSleepTracker;
  String? fitnessCenterTermsUserURL;
  String? canReferFriend;
  String? showSubscriptionBuyPrice;
  String? trainerId;
  String? isAllowedEcommerce;
  String? showAddTransformationButton;
  String? showServiceBanners;
  String? showAddRecipe;
  String? showDietPlanPdfScreen;
  String? showFutureAndHistoryDiets;
  String? showClapsRankInChallenges;
  String? showCaloriesBreakdownCustomer;
  String? isCustomScreenTabAllow;
  String? canAddFood;
  String? showSubscriptionTotalPrice;
  String? isCenterActive;
  String? showHomeNotification;
  String? showAddBodyTemperatureBottomSheet;
  String? isWeightTrainingAllowed;
  String? showQuickAction;
  String? iSPAYMENTENABLED;
  String? showBrowsePlanOption;
  String? displayDate;
  String? showServiceImageOnTop;
  String? paidClientCanJoinLiveSession;
  String? isYoga;
  String? isOnlineSubscribed;
  String? showTrainerNameInHomePage;
  String? termsMessage;
  String? isOnlineTrainingApp;
  String? canCallTrainer;
  String? showTransformationBeforeTrackActivity;
  String? allowCourses;
  String? isPTTabAllowed;
  String? showEcommerceHomePage;
  String? isSubscribed;
  String? canBookAppointment;
  String? canFreezeMemberships;
  String? categoryId;
  String? chatId;
  String? isWOPlanAssigned;
  String? isCardioAllowed;
  String? isPlansAvailable;
  String? canViewPARQForm;
  String? yDLTermsURL;
  String? isCommunityFeatureAllowed;
  String? showBatchesForCheckIn;
  String? dROPBOXACCESSTOKEN;
  String? isExpired;
  String? isCustomerBlocked;
  String? ecommerceProductListType;
  String? showExerciseVolumeGraph;
  String? showEcommerceSubscribe;
  String? hidePincode;
  String? enableDietNotePic;
  String? showMyActivities;
  String? showWorkshop;
  String? canUploadVideo;
  String? showChallengePlayerOfTheDay;
  String? isYDmembership;
  String? canWhatsAppTrainer;
  String? showBatchInfo;
  String? showAppointment;
  String? measurementUrl;
  String? isAutoCheckInAllowed;
  String? allowRecipes;
  String? isAllowedEcommerceCashPayment;

  CheckList(
      {this.isDietPlanAllowed,
        this.restrictScreenshot,
        this.showWorkoutModule,
        this.showWaterIntake,
        this.isTrafficAllowed,
        this.courseHomePage,
        this.cartNoteAndAddressSupportToBuySubscription,
        this.showSlotDateWiseOrderHistory,
        this.showCaloriesBreakdown,
        this.canViewPhysioForm,
        this.isNewCustomer,
        this.canChat,
        this.isPersonalized,
        this.isQRTabAllowed,
        this.showSubscriptionStartDate,
        this.showCustomClientForm,
        this.showDietModule,
        this.isClassesAllowed,
        this.willSubscriptionExpire,
        this.isExternalLinkCheckIn,
        this.isDietPlanAssigned,
        this.restrictTaskWithTime,
        this.fitnessCenterPrivacyTermsURL,
        this.showTrackActivity,
        this.isMultiFCLogin,
        this.isFlutterChatFeature,
        this.multiGym,
        this.canEditMeal,
        this.isWOPlanAllowed,
        this.makeSecondaryBannersHorizontal,
        this.isAccepted,
        this.isCustomFormAvailable,
        this.showAssessment,
        this.showSleepTracker,
        this.fitnessCenterTermsUserURL,
        this.canReferFriend,
        this.showSubscriptionBuyPrice,
        this.trainerId,
        this.isAllowedEcommerce,
        this.showAddTransformationButton,
        this.showServiceBanners,
        this.showAddRecipe,
        this.showDietPlanPdfScreen,
        this.showFutureAndHistoryDiets,
        this.showClapsRankInChallenges,
        this.showCaloriesBreakdownCustomer,
        this.isCustomScreenTabAllow,
        this.canAddFood,
        this.showSubscriptionTotalPrice,
        this.isCenterActive,
        this.showHomeNotification,
        this.showAddBodyTemperatureBottomSheet,
        this.isWeightTrainingAllowed,
        this.showQuickAction,
        this.iSPAYMENTENABLED,
        this.showBrowsePlanOption,
        this.displayDate,
        this.showServiceImageOnTop,
        this.paidClientCanJoinLiveSession,
        this.isYoga,
        this.isOnlineSubscribed,
        this.showTrainerNameInHomePage,
        this.termsMessage,
        this.isOnlineTrainingApp,
        this.canCallTrainer,
        this.showTransformationBeforeTrackActivity,
        this.allowCourses,
        this.isPTTabAllowed,
        this.showEcommerceHomePage,
        this.isSubscribed,
        this.canBookAppointment,
        this.canFreezeMemberships,
        this.categoryId,
        this.chatId,
        this.isWOPlanAssigned,
        this.isCardioAllowed,
        this.isPlansAvailable,
        this.canViewPARQForm,
        this.yDLTermsURL,
        this.isCommunityFeatureAllowed,
        this.showBatchesForCheckIn,
        this.dROPBOXACCESSTOKEN,
        this.isExpired,
        this.isCustomerBlocked,
        this.ecommerceProductListType,
        this.showExerciseVolumeGraph,
        this.showEcommerceSubscribe,
        this.hidePincode,
        this.enableDietNotePic,
        this.showMyActivities,
        this.showWorkshop,
        this.canUploadVideo,
        this.showChallengePlayerOfTheDay,
        this.isYDmembership,
        this.canWhatsAppTrainer,
        this.showBatchInfo,
        this.showAppointment,
        this.measurementUrl,
        this.isAutoCheckInAllowed,
        this.allowRecipes,
        this.isAllowedEcommerceCashPayment});

  CheckList.fromJson(Map<String, dynamic> json) {
    isDietPlanAllowed = json['IsDietPlanAllowed'];
    restrictScreenshot = json['RestrictScreenshot'];
    showWorkoutModule = json['ShowWorkoutModule'];
    showWaterIntake = json['ShowWaterIntake'];
    isTrafficAllowed = json['IsTrafficAllowed'];
    courseHomePage = json['CourseHomePage'];
    cartNoteAndAddressSupportToBuySubscription =
    json['CartNoteAndAddressSupportToBuySubscription'];
    showSlotDateWiseOrderHistory = json['ShowSlotDateWiseOrderHistory'];
    showCaloriesBreakdown = json['ShowCaloriesBreakdown'];
    canViewPhysioForm = json['CanViewPhysioForm'];
    isNewCustomer = json['IsNewCustomer'];
    canChat = json['CanChat'];
    isPersonalized = json['IsPersonalized'];
    isQRTabAllowed = json['IsQRTabAllowed'];
    showSubscriptionStartDate = json['ShowSubscriptionStartDate'];
    showCustomClientForm = json['ShowCustomClientForm'];
    showDietModule = json['ShowDietModule'];
    isClassesAllowed = json['IsClassesAllowed'];
    willSubscriptionExpire = json['willSubscriptionExpire'];
    isExternalLinkCheckIn = json['IsExternalLinkCheckIn'];
    isDietPlanAssigned = json['IsDietPlanAssigned'];
    restrictTaskWithTime = json['RestrictTaskWithTime'];
    fitnessCenterPrivacyTermsURL = json['FitnessCenterPrivacyTermsURL'];
    showTrackActivity = json['ShowTrackActivity'];
    isMultiFCLogin = json['IsMultiFCLogin'];
    isFlutterChatFeature = json['IsFlutterChatFeature'];
    multiGym = json['MultiGym'];
    canEditMeal = json['CanEditMeal'];
    isWOPlanAllowed = json['IsWOPlanAllowed'];
    makeSecondaryBannersHorizontal = json['MakeSecondaryBannersHorizontal'];
    isAccepted = json['isAccepted'];
    isCustomFormAvailable = json['IsCustomFormAvailable'];
    showAssessment = json['ShowAssessment'];
    showSleepTracker = json['ShowSleepTracker'];
    fitnessCenterTermsUserURL = json['FitnessCenterTermsUserURL'];
    canReferFriend = json['CanReferFriend'];
    showSubscriptionBuyPrice = json['ShowSubscriptionBuyPrice'];
    trainerId = json['TrainerId'];
    isAllowedEcommerce = json['IsAllowedEcommerce'];
    showAddTransformationButton = json['ShowAddTransformationButton'];
    showServiceBanners = json['ShowServiceBanners'];
    showAddRecipe = json['ShowAddRecipe'];
    showDietPlanPdfScreen = json['ShowDietPlanPdfScreen'];
    showFutureAndHistoryDiets = json['ShowFutureAndHistoryDiets'];
    showClapsRankInChallenges = json['ShowClapsRankInChallenges'];
    showCaloriesBreakdownCustomer = json['ShowCaloriesBreakdownCustomer'];
    isCustomScreenTabAllow = json['IsCustomScreenTabAllow'];
    canAddFood = json['CanAddFood'];
    showSubscriptionTotalPrice = json['ShowSubscriptionTotalPrice'];
    isCenterActive = json['isCenterActive'];
    showHomeNotification = json['ShowHomeNotification'];
    showAddBodyTemperatureBottomSheet =
    json['ShowAddBodyTemperatureBottomSheet'];
    isWeightTrainingAllowed = json['IsWeightTrainingAllowed'];
    showQuickAction = json['ShowQuickAction'];
    iSPAYMENTENABLED = json['IS_PAYMENT_ENABLED'];
    showBrowsePlanOption = json['ShowBrowsePlanOption'];
    displayDate = json['DisplayDate'];
    showServiceImageOnTop = json['ShowServiceImageOnTop'];
    paidClientCanJoinLiveSession = json['PaidClientCanJoinLiveSession'];
    isYoga = json['IsYoga'];
    isOnlineSubscribed = json['IsOnlineSubscribed'];
    showTrainerNameInHomePage = json['ShowTrainerNameInHomePage'];
    termsMessage = json['TermsMessage'];
    isOnlineTrainingApp = json['IsOnlineTrainingApp'];
    canCallTrainer = json['CanCallTrainer'];
    showTransformationBeforeTrackActivity =
    json['ShowTransformationBeforeTrackActivity'];
    allowCourses = json['AllowCourses'];
    isPTTabAllowed = json['IsPTTabAllowed'];
    showEcommerceHomePage = json['ShowEcommerceHomePage'];
    isSubscribed = json['IsSubscribed'];
    canBookAppointment = json['CanBookAppointment'];
    canFreezeMemberships = json['CanFreezeMemberships'];
    categoryId = json['CategoryId'];
    chatId = json['ChatId'];
    isWOPlanAssigned = json['IsWOPlanAssigned'];
    isCardioAllowed = json['IsCardioAllowed'];
    isPlansAvailable = json['IsPlansAvailable'];
    canViewPARQForm = json['CanViewPARQForm'];
    yDLTermsURL = json['YDLTermsURL'];
    isCommunityFeatureAllowed = json['IsCommunityFeatureAllowed'];
    showBatchesForCheckIn = json['ShowBatchesForCheckIn'];
    dROPBOXACCESSTOKEN = json['DROPBOX_ACCESS_TOKEN'];
    isExpired = json['IsExpired'];
    isCustomerBlocked = json['isCustomerBlocked'];
    ecommerceProductListType = json['EcommerceProductListType'];
    showExerciseVolumeGraph = json['ShowExerciseVolumeGraph'];
    showEcommerceSubscribe = json['ShowEcommerceSubscribe'];
    hidePincode = json['HidePincode'];
    enableDietNotePic = json['EnableDietNotePic'];
    showMyActivities = json['ShowMyActivities'];
    showWorkshop = json['ShowWorkshop'];
    canUploadVideo = json['CanUploadVideo'];
    showChallengePlayerOfTheDay = json['ShowChallengePlayerOfTheDay'];
    isYDmembership = json['isYDmembership'];
    canWhatsAppTrainer = json['CanWhatsAppTrainer'];
    showBatchInfo = json['ShowBatchInfo'];
    showAppointment = json['ShowAppointment'];
    measurementUrl = json['MeasurementUrl'];
    isAutoCheckInAllowed = json['IsAutoCheckInAllowed'];
    allowRecipes = json['AllowRecipes'];
    isAllowedEcommerceCashPayment = json['IsAllowedEcommerceCashPayment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsDietPlanAllowed'] = isDietPlanAllowed;
    data['RestrictScreenshot'] = restrictScreenshot;
    data['ShowWorkoutModule'] = showWorkoutModule;
    data['ShowWaterIntake'] = showWaterIntake;
    data['IsTrafficAllowed'] = isTrafficAllowed;
    data['CourseHomePage'] = courseHomePage;
    data['CartNoteAndAddressSupportToBuySubscription'] =
        cartNoteAndAddressSupportToBuySubscription;
    data['ShowSlotDateWiseOrderHistory'] = showSlotDateWiseOrderHistory;
    data['ShowCaloriesBreakdown'] = showCaloriesBreakdown;
    data['CanViewPhysioForm'] = canViewPhysioForm;
    data['IsNewCustomer'] = isNewCustomer;
    data['CanChat'] = canChat;
    data['IsPersonalized'] = isPersonalized;
    data['IsQRTabAllowed'] = isQRTabAllowed;
    data['ShowSubscriptionStartDate'] = showSubscriptionStartDate;
    data['ShowCustomClientForm'] = showCustomClientForm;
    data['ShowDietModule'] = showDietModule;
    data['IsClassesAllowed'] = isClassesAllowed;
    data['willSubscriptionExpire'] = willSubscriptionExpire;
    data['IsExternalLinkCheckIn'] = isExternalLinkCheckIn;
    data['IsDietPlanAssigned'] = isDietPlanAssigned;
    data['RestrictTaskWithTime'] = restrictTaskWithTime;
    data['FitnessCenterPrivacyTermsURL'] = fitnessCenterPrivacyTermsURL;
    data['ShowTrackActivity'] = showTrackActivity;
    data['IsMultiFCLogin'] = isMultiFCLogin;
    data['IsFlutterChatFeature'] = isFlutterChatFeature;
    data['MultiGym'] = multiGym;
    data['CanEditMeal'] = canEditMeal;
    data['IsWOPlanAllowed'] = isWOPlanAllowed;
    data['MakeSecondaryBannersHorizontal'] =
        makeSecondaryBannersHorizontal;
    data['isAccepted'] = isAccepted;
    data['IsCustomFormAvailable'] = isCustomFormAvailable;
    data['ShowAssessment'] = showAssessment;
    data['ShowSleepTracker'] = showSleepTracker;
    data['FitnessCenterTermsUserURL'] = fitnessCenterTermsUserURL;
    data['CanReferFriend'] = canReferFriend;
    data['ShowSubscriptionBuyPrice'] = showSubscriptionBuyPrice;
    data['TrainerId'] = trainerId;
    data['IsAllowedEcommerce'] = isAllowedEcommerce;
    data['ShowAddTransformationButton'] = showAddTransformationButton;
    data['ShowServiceBanners'] = showServiceBanners;
    data['ShowAddRecipe'] = showAddRecipe;
    data['ShowDietPlanPdfScreen'] = showDietPlanPdfScreen;
    data['ShowFutureAndHistoryDiets'] = showFutureAndHistoryDiets;
    data['ShowClapsRankInChallenges'] = showClapsRankInChallenges;
    data['ShowCaloriesBreakdownCustomer'] = showCaloriesBreakdownCustomer;
    data['IsCustomScreenTabAllow'] = isCustomScreenTabAllow;
    data['CanAddFood'] = canAddFood;
    data['ShowSubscriptionTotalPrice'] = showSubscriptionTotalPrice;
    data['isCenterActive'] = isCenterActive;
    data['ShowHomeNotification'] = showHomeNotification;
    data['ShowAddBodyTemperatureBottomSheet'] =
        showAddBodyTemperatureBottomSheet;
    data['IsWeightTrainingAllowed'] = isWeightTrainingAllowed;
    data['ShowQuickAction'] = showQuickAction;
    data['IS_PAYMENT_ENABLED'] = iSPAYMENTENABLED;
    data['ShowBrowsePlanOption'] = showBrowsePlanOption;
    data['DisplayDate'] = displayDate;
    data['ShowServiceImageOnTop'] = showServiceImageOnTop;
    data['PaidClientCanJoinLiveSession'] = paidClientCanJoinLiveSession;
    data['IsYoga'] = isYoga;
    data['IsOnlineSubscribed'] = isOnlineSubscribed;
    data['ShowTrainerNameInHomePage'] = showTrainerNameInHomePage;
    data['TermsMessage'] = termsMessage;
    data['IsOnlineTrainingApp'] = isOnlineTrainingApp;
    data['CanCallTrainer'] = canCallTrainer;
    data['ShowTransformationBeforeTrackActivity'] =
        showTransformationBeforeTrackActivity;
    data['AllowCourses'] = allowCourses;
    data['IsPTTabAllowed'] = isPTTabAllowed;
    data['ShowEcommerceHomePage'] = showEcommerceHomePage;
    data['IsSubscribed'] = isSubscribed;
    data['CanBookAppointment'] = canBookAppointment;
    data['CanFreezeMemberships'] = canFreezeMemberships;
    data['CategoryId'] = categoryId;
    data['ChatId'] = chatId;
    data['IsWOPlanAssigned'] = isWOPlanAssigned;
    data['IsCardioAllowed'] = isCardioAllowed;
    data['IsPlansAvailable'] = isPlansAvailable;
    data['CanViewPARQForm'] = canViewPARQForm;
    data['YDLTermsURL'] = yDLTermsURL;
    data['IsCommunityFeatureAllowed'] = isCommunityFeatureAllowed;
    data['ShowBatchesForCheckIn'] = showBatchesForCheckIn;
    data['DROPBOX_ACCESS_TOKEN'] = dROPBOXACCESSTOKEN;
    data['IsExpired'] = isExpired;
    data['isCustomerBlocked'] = isCustomerBlocked;
    data['EcommerceProductListType'] = ecommerceProductListType;
    data['ShowExerciseVolumeGraph'] = showExerciseVolumeGraph;
    data['ShowEcommerceSubscribe'] = showEcommerceSubscribe;
    data['HidePincode'] = hidePincode;
    data['EnableDietNotePic'] = enableDietNotePic;
    data['ShowMyActivities'] = showMyActivities;
    data['ShowWorkshop'] = showWorkshop;
    data['CanUploadVideo'] = canUploadVideo;
    data['ShowChallengePlayerOfTheDay'] = showChallengePlayerOfTheDay;
    data['isYDmembership'] = isYDmembership;
    data['CanWhatsAppTrainer'] = canWhatsAppTrainer;
    data['ShowBatchInfo'] = showBatchInfo;
    data['ShowAppointment'] = showAppointment;
    data['MeasurementUrl'] = measurementUrl;
    data['IsAutoCheckInAllowed'] = isAutoCheckInAllowed;
    data['AllowRecipes'] = allowRecipes;
    data['IsAllowedEcommerceCashPayment'] = isAllowedEcommerceCashPayment;
    return data;
  }
}
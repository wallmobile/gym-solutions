// To parse this JSON data, do
//
//     final customerRegisterModel = customerRegisterModelFromJson(jsonString);

import 'dart:convert';

CustomerRegisterModel customerRegisterModelFromJson(String str) => CustomerRegisterModel.fromJson(json.decode(str));

String customerRegisterModelToJson(CustomerRegisterModel data) => json.encode(data.toJson());
class CustomerRegisterModel {
  String? customerFirstName;
  String? motivationStatus;
  // String? myStatus;
  String? customerCoverPic;
  String? customerEmail;
  String? customerLastName;
  String? customerMobile;
  String? customerGender;
  String? payload;
  // String? demoUserId;
  String? customerUserId;
  String? refCode;
  // String? customerProfileId;
  CheckList? checkList;
  String? customerProfilePic;
  String? isAlreadyRegistered;
  String? callCDSApi;
  // String? refTrainerId;

  CustomerRegisterModel(
      {this.customerFirstName,
        this.motivationStatus,
        // this.myStatus,
        this.customerCoverPic,
        this.customerEmail,
        this.customerLastName,
        this.customerMobile,
        this.customerGender,
        this.payload,
        // this.demoUserId,
        this.customerUserId,
        this.refCode,
        // this.customerProfileId,
        this.checkList,
        this.customerProfilePic,
        this.isAlreadyRegistered,
        this.callCDSApi,
        // this.refTrainerId
      });

  CustomerRegisterModel.fromJson(Map<String, dynamic> json) {
    customerFirstName = json['CustomerFirstName'];
    motivationStatus = json['MotivationStatus'];
    // myStatus = json['MyStatus'];
    customerCoverPic = json['CustomerCoverPic'];
    customerEmail = json['CustomerEmail'];
    customerLastName = json['CustomerLastName'];
    customerMobile = json['CustomerMobile'];
    customerGender = json['CustomerGender'];
    payload = json['Payload'];
    // demoUserId = json['DemoUserId'];
    customerUserId = json['CustomerUserId'];
    refCode = json['RefCode'];
    // customerProfileId = json['CustomerProfileId'];
    checkList = json['CheckList'] != null
        ? CheckList.fromJson(json['CheckList'])
        : null;
    customerProfilePic = json['CustomerProfilePic'];
    isAlreadyRegistered = json['IsAlreadyRegistered'];
    callCDSApi = json['CallCDSAPI'];
    // refTrainerId = json['ref_trainer_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CustomerFirstName'] = customerFirstName;
    data['MotivationStatus'] = motivationStatus;
    // data['MyStatus'] = this.myStatus;
    data['CustomerCoverPic'] = customerCoverPic;
    data['CustomerEmail'] = customerEmail;
    data['CustomerLastName'] = customerLastName;
    data['CustomerMobile'] = customerMobile;
    data['CustomerGender'] = customerGender;
    data['Payload'] = payload;
    // data['DemoUserId'] = this.demoUserId;
    data['CustomerUserId'] = customerUserId;
    data['RefCode'] = refCode;
    // data['CustomerProfileId'] = this.customerProfileId;
    if (checkList != null) {
      data['CheckList'] = checkList!.toJson();
    }
    data['CustomerProfilePic'] = customerProfilePic;
    data['IsAlreadyRegistered'] = isAlreadyRegistered;
    data['CallCDSAPI'] = callCDSApi;
    // data['ref_trainer_id'] = this.refTrainerId;
    return data;
  }
}

class CheckList {
  // String? canFreezeMemberships;
  // String? showSleepTracker;
  // String? showSubscriptionBuyPrice;
  // String? showTransformationBeforeTrackActivity;
  // String? isSubscribed;
  // String? showAddTransformationButton;
  // String? isNewCustomer;
  // String? showCaloriesBreakdownCustomer;
  // String? canCallTrainer;
  // String? dROPBOXACCESSTOKEN;
  // String? showQuickAction;
  // String? isAccepted;
  // String? courseHomePage;
  // String? showFutureAndHistoryDiets;
  // String? isYoga;
  // String? showWorkoutModule;
  // String? showCustomClientForm;
  // String? showAppointment;
  // String? isDietPlanAllowed;
  // String? showAssessment;
  // String? canViewPhysioForm;
  // String? measurementUrl;
  // String? showDietPlanPdfScreen;
  // String? isCustomerBlocked;
  // String? paidClientCanJoinLiveSession;
  // String? isExternalLinkCheckIn;
  // String? showWaterIntake;
  // String? isPlansAvailable;
  // String? isYDmembership;
  // String? isClassesAllowed;
  // String? isOnlineTrainingApp;
  // String? isWOPlanAllowed;
  // String? isCardioAllowed;
  // String? multiGym;
  // String? isOnlineSubscribed;
  // String? showSubscriptionStartDate;
  // String? chatId;
  // String? showEcommerceSubscribe;
  // String? isCenterActive;
  // String? isMultiFCLogin;
  // String? showCaloriesBreakdown;
  // String? canWhatsAppTrainer;
  // String? showBatchesForCheckIn;
  // String? enableDietNotePic;
  // String? showServiceImageOnTop;
  // String? isAllowedEcommerceCashPayment;
  // String? restrictScreenshot;
  // String? yDLTermsURL;
  // String? canReferFriend;
  // String? fitnessCenterTermsUserURL;
  // String? termsMessage;
  // String? showBatchInfo;
  // String? canViewPARQForm;
  // String? isAllowedEcommerce;
  // String? displayDate;
  // String? showWorkshop;
  // String? showEcommerceHomePage;
  String? isQRTabAllowed;
  // String? isWeightTrainingAllowed;
  // String? isFlutterChatFeature;
  // String? isWOPlanAssigned;
  // String? showChallengePlayerOfTheDay;
  // String? allowRecipes;
  // String? canEditMeal;
  // String? restrictTaskWithTime;
  // String? canAddFood;
  // String? showSubscriptionTotalPrice;
  // String? isPersonalized;
  // String? categoryId;
  // String? isCustomFormAvailable;
  // String? isAutoCheckInAllowed;
  // String? canUploadVideo;
  // String? makeSecondaryBannersHorizontal;
  // String? isTrafficAllowed;
  // String? showServiceBanners;
  // String? canChat;
  // String? showAddRecipe;
  // String? fitnessCenterPrivacyTermsURL;
  // String? showSlotDateWiseOrderHistory;
  // String? iSPAYMENTENABLED;
  // String? isDietPlanAssigned;
  // String? allowCourses;
  // String? showTrainerNameInHomePage;
  // String? hidePincode;
  // String? showTrackActivity;
  // String? showExerciseVolumeGraph;
  // String? showClapsRankInChallenges;
  // String? cartNoteAndAddressSupportToBuySubscription;
  // String? showDietModule;
  // String? isCustomScreenTabAllow;
  // String? isCommunityFeatureAllowed;
  // String? showHomeNotification;
  // String? showBrowsePlanOption;
  // String? willSubscriptionExpire;
  // String? ecommerceProductListType;
  // String? showAddBodyTemperatureBottomSheet;
  // String? canBookAppointment;
  String? isExpired;
  String? trainerId;
  // String? isPTTabAllowed;
  // String? showTrainerAddress;
  // String? showMyActivities;

  CheckList(
      {
        // this.canFreezeMemberships,
        // this.showSleepTracker,
        // this.showSubscriptionBuyPrice,
        // this.showTransformationBeforeTrackActivity,
        // this.isSubscribed,
        // this.showAddTransformationButton,
        // this.isNewCustomer,
        // this.showCaloriesBreakdownCustomer,
        // this.canCallTrainer,
        // this.dROPBOXACCESSTOKEN,
        // this.showQuickAction,
        // this.isAccepted,
        // this.courseHomePage,
        // this.showFutureAndHistoryDiets,
        // this.isYoga,
        // this.showWorkoutModule,
        // this.showCustomClientForm,
        // this.showAppointment,
        // this.isDietPlanAllowed,
        // this.showAssessment,
        // this.canViewPhysioForm,
        // this.measurementUrl,
        // this.showDietPlanPdfScreen,
        // this.isCustomerBlocked,
        // this.paidClientCanJoinLiveSession,
        // this.isExternalLinkCheckIn,
        // this.showWaterIntake,
        // this.isPlansAvailable,
        // this.isYDmembership,
        // this.isClassesAllowed,
        // this.isOnlineTrainingApp,
        // this.isWOPlanAllowed,
        // this.isCardioAllowed,
        // this.multiGym,
        // this.isOnlineSubscribed,
        // this.showSubscriptionStartDate,
        // this.chatId,
        // this.showEcommerceSubscribe,
        // this.isCenterActive,
        // this.isMultiFCLogin,
        // this.showCaloriesBreakdown,
        // this.canWhatsAppTrainer,
        // this.showBatchesForCheckIn,
        // this.enableDietNotePic,
        // this.showServiceImageOnTop,
        // this.isAllowedEcommerceCashPayment,
        // this.restrictScreenshot,
        // this.yDLTermsURL,
        // this.canReferFriend,
        // this.fitnessCenterTermsUserURL,
        // this.termsMessage,
        // this.showBatchInfo,
        // this.canViewPARQForm,
        // this.isAllowedEcommerce,
        // this.displayDate,
        // this.showWorkshop,
        // this.showEcommerceHomePage,
        this.isQRTabAllowed,
        // this.isWeightTrainingAllowed,
        // this.isFlutterChatFeature,
        // this.isWOPlanAssigned,
        // this.showChallengePlayerOfTheDay,
        // this.allowRecipes,
        // this.canEditMeal,
        // this.restrictTaskWithTime,
        // this.canAddFood,
        // this.showSubscriptionTotalPrice,
        // this.isPersonalized,
        // this.categoryId,
        // this.isCustomFormAvailable,
        // this.isAutoCheckInAllowed,
        // this.canUploadVideo,
        // this.makeSecondaryBannersHorizontal,
        // this.isTrafficAllowed,
        // this.showServiceBanners,
        // this.canChat,
        // this.showAddRecipe,
        // this.fitnessCenterPrivacyTermsURL,
        // this.showSlotDateWiseOrderHistory,
        // this.iSPAYMENTENABLED,
        // this.isDietPlanAssigned,
        // this.allowCourses,
        // this.showTrainerNameInHomePage,
        // this.hidePincode,
        // this.showTrackActivity,
        // this.showExerciseVolumeGraph,
        // this.showClapsRankInChallenges,
        // this.cartNoteAndAddressSupportToBuySubscription,
        // this.showDietModule,
        // this.isCustomScreenTabAllow,
        // this.isCommunityFeatureAllowed,
        // this.showHomeNotification,
        // this.showBrowsePlanOption,
        // this.willSubscriptionExpire,
        // this.ecommerceProductListType,
        // this.showAddBodyTemperatureBottomSheet,
        // this.canBookAppointment,
        this.isExpired,
        this.trainerId,
        // this.isPTTabAllowed,
        // this.showTrainerAddress,
        // this.showMyActivities
      });

  CheckList.fromJson(Map<String, dynamic> json) {
    // canFreezeMemberships = json['CanFreezeMemberships'];
    // showSleepTracker = json['ShowSleepTracker'];
    // showSubscriptionBuyPrice = json['ShowSubscriptionBuyPrice'];
    // showTransformationBeforeTrackActivity =
    // json['ShowTransformationBeforeTrackActivity'];
    // isSubscribed = json['IsSubscribed'];
    // showAddTransformationButton = json['ShowAddTransformationButton'];
    // isNewCustomer = json['IsNewCustomer'];
    // showCaloriesBreakdownCustomer = json['ShowCaloriesBreakdownCustomer'];
    // canCallTrainer = json['CanCallTrainer'];
    // dROPBOXACCESSTOKEN = json['DROPBOX_ACCESS_TOKEN'];
    // showQuickAction = json['ShowQuickAction'];
    // isAccepted = json['isAccepted'];
    // courseHomePage = json['CourseHomePage'];
    // showFutureAndHistoryDiets = json['ShowFutureAndHistoryDiets'];
    // isYoga = json['IsYoga'];
    // showWorkoutModule = json['ShowWorkoutModule'];
    // showCustomClientForm = json['ShowCustomClientForm'];
    // showAppointment = json['ShowAppointment'];
    // isDietPlanAllowed = json['IsDietPlanAllowed'];
    // showAssessment = json['ShowAssessment'];
    // canViewPhysioForm = json['CanViewPhysioForm'];
    // measurementUrl = json['MeasurementUrl'];
    // showDietPlanPdfScreen = json['ShowDietPlanPdfScreen'];
    // isCustomerBlocked = json['isCustomerBlocked'];
    // paidClientCanJoinLiveSession = json['PaidClientCanJoinLiveSession'];
    // isExternalLinkCheckIn = json['IsExternalLinkCheckIn'];
    // showWaterIntake = json['ShowWaterIntake'];
    // isPlansAvailable = json['IsPlansAvailable'];
    // isYDmembership = json['isYDmembership'];
    // isClassesAllowed = json['IsClassesAllowed'];
    // isOnlineTrainingApp = json['IsOnlineTrainingApp'];
    // isWOPlanAllowed = json['IsWOPlanAllowed'];
    // isCardioAllowed = json['IsCardioAllowed'];
    // multiGym = json['MultiGym'];
    // isOnlineSubscribed = json['IsOnlineSubscribed'];
    // showSubscriptionStartDate = json['ShowSubscriptionStartDate'];
    // chatId = json['ChatId'];
    // showEcommerceSubscribe = json['ShowEcommerceSubscribe'];
    // isCenterActive = json['isCenterActive'];
    // isMultiFCLogin = json['IsMultiFCLogin'];
    // showCaloriesBreakdown = json['ShowCaloriesBreakdown'];
    // canWhatsAppTrainer = json['CanWhatsAppTrainer'];
    // showBatchesForCheckIn = json['ShowBatchesForCheckIn'];
    // enableDietNotePic = json['EnableDietNotePic'];
    // showServiceImageOnTop = json['ShowServiceImageOnTop'];
    // isAllowedEcommerceCashPayment = json['IsAllowedEcommerceCashPayment'];
    // restrictScreenshot = json['RestrictScreenshot'];
    // yDLTermsURL = json['YDLTermsURL'];
    // canReferFriend = json['CanReferFriend'];
    // fitnessCenterTermsUserURL = json['FitnessCenterTermsUserURL'];
    // termsMessage = json['TermsMessage'];
    // showBatchInfo = json['ShowBatchInfo'];
    // canViewPARQForm = json['CanViewPARQForm'];
    // isAllowedEcommerce = json['IsAllowedEcommerce'];
    // displayDate = json['DisplayDate'];
    // showWorkshop = json['ShowWorkshop'];
    // showEcommerceHomePage = json['ShowEcommerceHomePage'];
    isQRTabAllowed = json['IsQRTabAllowed'];
    // isWeightTrainingAllowed = json['IsWeightTrainingAllowed'];
    // isFlutterChatFeature = json['IsFlutterChatFeature'];
    // isWOPlanAssigned = json['IsWOPlanAssigned'];
    // showChallengePlayerOfTheDay = json['ShowChallengePlayerOfTheDay'];
    // allowRecipes = json['AllowRecipes'];
    // canEditMeal = json['CanEditMeal'];
    // restrictTaskWithTime = json['RestrictTaskWithTime'];
    // canAddFood = json['CanAddFood'];
    // showSubscriptionTotalPrice = json['ShowSubscriptionTotalPrice'];
    // isPersonalized = json['IsPersonalized'];
    // categoryId = json['CategoryId'];
    // isCustomFormAvailable = json['IsCustomFormAvailable'];
    // isAutoCheckInAllowed = json['IsAutoCheckInAllowed'];
    // canUploadVideo = json['CanUploadVideo'];
    // makeSecondaryBannersHorizontal = json['MakeSecondaryBannersHorizontal'];
    // isTrafficAllowed = json['IsTrafficAllowed'];
    // showServiceBanners = json['ShowServiceBanners'];
    // canChat = json['CanChat'];
    // showAddRecipe = json['ShowAddRecipe'];
    // fitnessCenterPrivacyTermsURL = json['FitnessCenterPrivacyTermsURL'];
    // showSlotDateWiseOrderHistory = json['ShowSlotDateWiseOrderHistory'];
    // iSPAYMENTENABLED = json['IS_PAYMENT_ENABLED'];
    // isDietPlanAssigned = json['IsDietPlanAssigned'];
    // allowCourses = json['AllowCourses'];
    // showTrainerNameInHomePage = json['ShowTrainerNameInHomePage'];
    // hidePincode = json['HidePincode'];
    // showTrackActivity = json['ShowTrackActivity'];
    // showExerciseVolumeGraph = json['ShowExerciseVolumeGraph'];
    // showClapsRankInChallenges = json['ShowClapsRankInChallenges'];
    // cartNoteAndAddressSupportToBuySubscription =
    // json['CartNoteAndAddressSupportToBuySubscription'];
    // showDietModule = json['ShowDietModule'];
    // isCustomScreenTabAllow = json['IsCustomScreenTabAllow'];
    // isCommunityFeatureAllowed = json['IsCommunityFeatureAllowed'];
    // showHomeNotification = json['ShowHomeNotification'];
    // showBrowsePlanOption = json['ShowBrowsePlanOption'];
    // willSubscriptionExpire = json['willSubscriptionExpire'];
    // ecommerceProductListType = json['EcommerceProductListType'];
    // showAddBodyTemperatureBottomSheet =
    // json['ShowAddBodyTemperatureBottomSheet'];
    // canBookAppointment = json['CanBookAppointment'];
    isExpired = json['IsExpired'];
    trainerId = json['TrainerId'];
    // isPTTabAllowed = json['IsPTTabAllowed'];
    // showTrainerAddress = json['ShowTrainerAddress'];
    // showMyActivities = json['ShowMyActivities'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    // data['CanFreezeMemberships'] = this.canFreezeMemberships;
    // data['ShowSleepTracker'] = this.showSleepTracker;
    // data['ShowSubscriptionBuyPrice'] = this.showSubscriptionBuyPrice;
    // data['ShowTransformationBeforeTrackActivity'] =
    //     this.showTransformationBeforeTrackActivity;
    // data['IsSubscribed'] = this.isSubscribed;
    // data['ShowAddTransformationButton'] = this.showAddTransformationButton;
    // data['IsNewCustomer'] = this.isNewCustomer;
    // data['ShowCaloriesBreakdownCustomer'] = this.showCaloriesBreakdownCustomer;
    // data['CanCallTrainer'] = this.canCallTrainer;
    // data['DROPBOX_ACCESS_TOKEN'] = this.dROPBOXACCESSTOKEN;
    // data['ShowQuickAction'] = this.showQuickAction;
    // data['isAccepted'] = this.isAccepted;
    // data['CourseHomePage'] = this.courseHomePage;
    // data['ShowFutureAndHistoryDiets'] = this.showFutureAndHistoryDiets;
    // data['IsYoga'] = this.isYoga;
    // data['ShowWorkoutModule'] = this.showWorkoutModule;
    // data['ShowCustomClientForm'] = this.showCustomClientForm;
    // data['ShowAppointment'] = this.showAppointment;
    // data['IsDietPlanAllowed'] = this.isDietPlanAllowed;
    // data['ShowAssessment'] = this.showAssessment;
    // data['CanViewPhysioForm'] = this.canViewPhysioForm;
    // data['MeasurementUrl'] = this.measurementUrl;
    // data['ShowDietPlanPdfScreen'] = this.showDietPlanPdfScreen;
    // data['isCustomerBlocked'] = this.isCustomerBlocked;
    // data['PaidClientCanJoinLiveSession'] = this.paidClientCanJoinLiveSession;
    // data['IsExternalLinkCheckIn'] = this.isExternalLinkCheckIn;
    // data['ShowWaterIntake'] = this.showWaterIntake;
    // data['IsPlansAvailable'] = this.isPlansAvailable;
    // data['isYDmembership'] = this.isYDmembership;
    // data['IsClassesAllowed'] = this.isClassesAllowed;
    // data['IsOnlineTrainingApp'] = this.isOnlineTrainingApp;
    // data['IsWOPlanAllowed'] = this.isWOPlanAllowed;
    // data['IsCardioAllowed'] = this.isCardioAllowed;
    // data['MultiGym'] = this.multiGym;
    // data['IsOnlineSubscribed'] = this.isOnlineSubscribed;
    // data['ShowSubscriptionStartDate'] = this.showSubscriptionStartDate;
    // data['ChatId'] = this.chatId;
    // data['ShowEcommerceSubscribe'] = this.showEcommerceSubscribe;
    // data['isCenterActive'] = this.isCenterActive;
    // data['IsMultiFCLogin'] = this.isMultiFCLogin;
    // data['ShowCaloriesBreakdown'] = this.showCaloriesBreakdown;
    // data['CanWhatsAppTrainer'] = this.canWhatsAppTrainer;
    // data['ShowBatchesForCheckIn'] = this.showBatchesForCheckIn;
    // data['EnableDietNotePic'] = this.enableDietNotePic;
    // data['ShowServiceImageOnTop'] = this.showServiceImageOnTop;
    // data['IsAllowedEcommerceCashPayment'] = this.isAllowedEcommerceCashPayment;
    // data['RestrictScreenshot'] = this.restrictScreenshot;
    // data['YDLTermsURL'] = this.yDLTermsURL;
    // data['CanReferFriend'] = this.canReferFriend;
    // data['FitnessCenterTermsUserURL'] = this.fitnessCenterTermsUserURL;
    // data['TermsMessage'] = this.termsMessage;
    // data['ShowBatchInfo'] = this.showBatchInfo;
    // data['CanViewPARQForm'] = this.canViewPARQForm;
    // data['IsAllowedEcommerce'] = this.isAllowedEcommerce;
    // data['DisplayDate'] = this.displayDate;
    // data['ShowWorkshop'] = this.showWorkshop;
    // data['ShowEcommerceHomePage'] = this.showEcommerceHomePage;
    // data['IsWeightTrainingAllowed'] = this.isWeightTrainingAllowed;
    // data['IsFlutterChatFeature'] = this.isFlutterChatFeature;
    // data['IsWOPlanAssigned'] = this.isWOPlanAssigned;
    // data['ShowChallengePlayerOfTheDay'] = this.showChallengePlayerOfTheDay;
    // data['AllowRecipes'] = this.allowRecipes;
    // data['CanEditMeal'] = this.canEditMeal;
    // data['RestrictTaskWithTime'] = this.restrictTaskWithTime;
    // data['CanAddFood'] = this.canAddFood;
    // data['ShowSubscriptionTotalPrice'] = this.showSubscriptionTotalPrice;
    // data['IsPersonalized'] = this.isPersonalized;
    // data['CategoryId'] = this.categoryId;
    // data['IsCustomFormAvailable'] = this.isCustomFormAvailable;
    // data['IsAutoCheckInAllowed'] = this.isAutoCheckInAllowed;
    // data['CanUploadVideo'] = this.canUploadVideo;
    // data['MakeSecondaryBannersHorizontal'] =
    //     this.makeSecondaryBannersHorizontal;
    // data['IsTrafficAllowed'] = this.isTrafficAllowed;
    // data['ShowServiceBanners'] = this.showServiceBanners;
    // data['CanChat'] = this.canChat;
    // data['ShowAddRecipe'] = this.showAddRecipe;
    // data['FitnessCenterPrivacyTermsURL'] = this.fitnessCenterPrivacyTermsURL;
    // data['ShowSlotDateWiseOrderHistory'] = this.showSlotDateWiseOrderHistory;
    // data['IS_PAYMENT_ENABLED'] = this.iSPAYMENTENABLED;
    // data['IsDietPlanAssigned'] = this.isDietPlanAssigned;
    // data['AllowCourses'] = this.allowCourses;
    // data['ShowTrainerNameInHomePage'] = this.showTrainerNameInHomePage;
    // data['HidePincode'] = this.hidePincode;
    // data['ShowTrackActivity'] = this.showTrackActivity;
    // data['ShowExerciseVolumeGraph'] = this.showExerciseVolumeGraph;
    // data['ShowClapsRankInChallenges'] = this.showClapsRankInChallenges;
    // data['CartNoteAndAddressSupportToBuySubscription'] =
    //     this.cartNoteAndAddressSupportToBuySubscription;
    // data['ShowDietModule'] = this.showDietModule;
    // data['IsCustomScreenTabAllow'] = this.isCustomScreenTabAllow;
    // data['IsCommunityFeatureAllowed'] = this.isCommunityFeatureAllowed;
    // data['ShowHomeNotification'] = this.showHomeNotification;
    // data['ShowBrowsePlanOption'] = this.showBrowsePlanOption;
    // data['willSubscriptionExpire'] = this.willSubscriptionExpire;
    // data['EcommerceProductListType'] = this.ecommerceProductListType;
    // data['ShowAddBodyTemperatureBottomSheet'] =
    //     this.showAddBodyTemperatureBottomSheet;
    // data['CanBookAppointment'] = this.canBookAppointment;
    data['IsQRTabAllowed'] = isQRTabAllowed;

    data['IsExpired'] = isExpired;
    data['TrainerId'] = trainerId;
    // data['IsPTTabAllowed'] = this.isPTTabAllowed;
    // data['ShowTrainerAddress'] = this.showTrainerAddress;
    // data['ShowMyActivities'] = this.showMyActivities;
    return data;
  }
}
// class CustomerRegisterModel {
//   CheckList? checkList;
//   String? customerEmail;
//   String? payload;
//   String? myStatus;
//   String? customerProfilePic;
//   String? customerMobile;
//   String? demoUserId;
//   String? customerLastName;
//   String? motivationStatus;
//   String? customerGender;
//   String? customerCoverPic;
//   String? customerProfileId;
//   String? refCode;
//   String? customerUserId;
//   String? customerFirstName;
//   String? refTrainerId;
//
//
//   CustomerRegisterModel({
//     this.checkList,
//     this.customerEmail,
//     this.payload,
//     this.myStatus,
//     this.customerProfilePic,
//     this.customerMobile,
//     this.demoUserId,
//     this.customerLastName,
//     this.motivationStatus,
//     this.customerGender,
//     this.customerCoverPic,
//     this.customerProfileId,
//     this.refCode,
//     this.customerUserId,
//     this.customerFirstName,
//     this.refTrainerId,
//   });
//
//
//   CustomerRegisterModel.fromJson(Map<String, dynamic> json) {
//     checkList = json['CheckList'] != null
//         ? new CheckList.fromJson(json['CheckList'])
//         : null;
//     customerEmail= json["CustomerEmail"];
//     payload = json["Payload"];
//     myStatus = json["MyStatus"];
//     customerProfilePic = json["CustomerProfilePic"];
//     customerMobile =  json["CustomerMobile"];
//     demoUserId = json["DemoUserId"];
//     customerLastName = json["CustomerLastName"];
//     motivationStatus = json["MotivationStatus"];
//     customerGender =  json["CustomerGender"];
//     customerCoverPic =json["CustomerCoverPic"];
//     customerProfileId = json["CustomerProfileId"];
//     refCode = json["RefCode"];
//     customerUserId = json["CustomerUserId"];
//     customerFirstName = json["CustomerFirstName"];
//     refTrainerId = json["ref_trainer_id"];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//   if (this.checkList != null) {
//     data['CheckList'] = this.checkList!.toJson();
//   }
// data["CustomerEmail"] = this.customerEmail;
// data["Payload"] = this.payload;
// data["MyStatus"] = this.myStatus;
// data["CustomerProfilePic"] =this.customerProfilePic;
// data["CustomerMobile"] = this.customerMobile;
// data["DemoUserId"] = this.demoUserId;
// data["CustomerLastName"] = this.customerLastName;
// data["MotivationStatus"] = this.motivationStatus;
// data["CustomerGender"] = this.customerGender;
// data["CustomerCoverPic"] = this.customerCoverPic;
// data["CustomerProfileId"] = this.customerProfileId;
// data["RefCode"] = this.refCode;
// data["CustomerUserId"] = this.customerUserId;
// data["CustomerFirstName"] = this.customerFirstName;
// data["ref_trainer_id"] = this.refTrainerId;
//     return data;
//   }
// }
//
// class CheckList {
//   String? isDietPlanAllowed;
//   String? restrictScreenshot;
//   String? showWorkoutModule;
//   String? showWaterIntake;
//   String? isTrafficAllowed;
//   String? courseHomePage;
//   String? cartNoteAndAddressSupportToBuySubscription;
//   String? showSlotDateWiseOrderHistory;
//   String? showCaloriesBreakdown;
//   String? canViewPhysioForm;
//   String? isNewCustomer;
//   String? canChat;
//   String? isPersonalized;
//   String? isQRTabAllowed;
//   String? showSubscriptionStartDate;
//   String? showCustomClientForm;
//   String? showDietModule;
//   String? isClassesAllowed;
//   String? willSubscriptionExpire;
//   String? isExternalLinkCheckIn;
//   String? isDietPlanAssigned;
//   String? restrictTaskWithTime;
//   String? fitnessCenterPrivacyTermsURL;
//   String? showTrackActivity;
//   String? isMultiFCLogin;
//   String? isFlutterChatFeature;
//   String? multiGym;
//   String? canEditMeal;
//   String? isWOPlanAllowed;
//   String? makeSecondaryBannersHorizontal;
//   String? isAccepted;
//   String? isCustomFormAvailable;
//   String? showAssessment;
//   String? showSleepTracker;
//   String? fitnessCenterTermsUserURL;
//   String? canReferFriend;
//   String? showSubscriptionBuyPrice;
//   String? trainerId;
//   String? isAllowedEcommerce;
//   String? showAddTransformationButton;
//   String? showServiceBanners;
//   String? showAddRecipe;
//   String? showDietPlanPdfScreen;
//   String? showFutureAndHistoryDiets;
//   String? showClapsRankInChallenges;
//   String? showCaloriesBreakdownCustomer;
//   String? isCustomScreenTabAllow;
//   String? canAddFood;
//   String? showSubscriptionTotalPrice;
//   String? isCenterActive;
//   String? showHomeNotification;
//   String? showAddBodyTemperatureBottomSheet;
//   String? isWeightTrainingAllowed;
//   String? showQuickAction;
//   String? iSPAYMENTENABLED;
//   String? showBrowsePlanOption;
//   String? displayDate;
//   String? showServiceImageOnTop;
//   String? paidClientCanJoinLiveSession;
//   String? isYoga;
//   String? isOnlineSubscribed;
//   String? showTrainerNameInHomePage;
//   String? termsMessage;
//   String? isOnlineTrainingApp;
//   String? canCallTrainer;
//   String? showTransformationBeforeTrackActivity;
//   String? allowCourses;
//   String? isPTTabAllowed;
//   String? showEcommerceHomePage;
//   String? isSubscribed;
//   String? canBookAppointment;
//   String? canFreezeMemberships;
//   String? categoryId;
//   String? chatId;
//   String? isWOPlanAssigned;
//   String? isCardioAllowed;
//   String? isPlansAvailable;
//   String? canViewPARQForm;
//   String? yDLTermsURL;
//   String? isCommunityFeatureAllowed;
//   String? showBatchesForCheckIn;
//   String? dROPBOXACCESSTOKEN;
//   String? isExpired;
//   String? isCustomerBlocked;
//   String? ecommerceProductListType;
//   String? showExerciseVolumeGraph;
//   String? showEcommerceSubscribe;
//   String? hidePincode;
//   String? enableDietNotePic;
//   String? showMyActivities;
//   String? showWorkshop;
//   String? canUploadVideo;
//   String? showChallengePlayerOfTheDay;
//   String? isYDmembership;
//   String? canWhatsAppTrainer;
//   String? showBatchInfo;
//   String? showAppointment;
//   String? measurementUrl;
//   String? isAutoCheckInAllowed;
//   String? allowRecipes;
//   String? isAllowedEcommerceCashPayment;
//
//   CheckList(
//       {this.isDietPlanAllowed,
//         this.restrictScreenshot,
//         this.showWorkoutModule,
//         this.showWaterIntake,
//         this.isTrafficAllowed,
//         this.courseHomePage,
//         this.cartNoteAndAddressSupportToBuySubscription,
//         this.showSlotDateWiseOrderHistory,
//         this.showCaloriesBreakdown,
//         this.canViewPhysioForm,
//         this.isNewCustomer,
//         this.canChat,
//         this.isPersonalized,
//         this.isQRTabAllowed,
//         this.showSubscriptionStartDate,
//         this.showCustomClientForm,
//         this.showDietModule,
//         this.isClassesAllowed,
//         this.willSubscriptionExpire,
//         this.isExternalLinkCheckIn,
//         this.isDietPlanAssigned,
//         this.restrictTaskWithTime,
//         this.fitnessCenterPrivacyTermsURL,
//         this.showTrackActivity,
//         this.isMultiFCLogin,
//         this.isFlutterChatFeature,
//         this.multiGym,
//         this.canEditMeal,
//         this.isWOPlanAllowed,
//         this.makeSecondaryBannersHorizontal,
//         this.isAccepted,
//         this.isCustomFormAvailable,
//         this.showAssessment,
//         this.showSleepTracker,
//         this.fitnessCenterTermsUserURL,
//         this.canReferFriend,
//         this.showSubscriptionBuyPrice,
//         this.trainerId,
//         this.isAllowedEcommerce,
//         this.showAddTransformationButton,
//         this.showServiceBanners,
//         this.showAddRecipe,
//         this.showDietPlanPdfScreen,
//         this.showFutureAndHistoryDiets,
//         this.showClapsRankInChallenges,
//         this.showCaloriesBreakdownCustomer,
//         this.isCustomScreenTabAllow,
//         this.canAddFood,
//         this.showSubscriptionTotalPrice,
//         this.isCenterActive,
//         this.showHomeNotification,
//         this.showAddBodyTemperatureBottomSheet,
//         this.isWeightTrainingAllowed,
//         this.showQuickAction,
//         this.iSPAYMENTENABLED,
//         this.showBrowsePlanOption,
//         this.displayDate,
//         this.showServiceImageOnTop,
//         this.paidClientCanJoinLiveSession,
//         this.isYoga,
//         this.isOnlineSubscribed,
//         this.showTrainerNameInHomePage,
//         this.termsMessage,
//         this.isOnlineTrainingApp,
//         this.canCallTrainer,
//         this.showTransformationBeforeTrackActivity,
//         this.allowCourses,
//         this.isPTTabAllowed,
//         this.showEcommerceHomePage,
//         this.isSubscribed,
//         this.canBookAppointment,
//         this.canFreezeMemberships,
//         this.categoryId,
//         this.chatId,
//         this.isWOPlanAssigned,
//         this.isCardioAllowed,
//         this.isPlansAvailable,
//         this.canViewPARQForm,
//         this.yDLTermsURL,
//         this.isCommunityFeatureAllowed,
//         this.showBatchesForCheckIn,
//         this.dROPBOXACCESSTOKEN,
//         this.isExpired,
//         this.isCustomerBlocked,
//         this.ecommerceProductListType,
//         this.showExerciseVolumeGraph,
//         this.showEcommerceSubscribe,
//         this.hidePincode,
//         this.enableDietNotePic,
//         this.showMyActivities,
//         this.showWorkshop,
//         this.canUploadVideo,
//         this.showChallengePlayerOfTheDay,
//         this.isYDmembership,
//         this.canWhatsAppTrainer,
//         this.showBatchInfo,
//         this.showAppointment,
//         this.measurementUrl,
//         this.isAutoCheckInAllowed,
//         this.allowRecipes,
//         this.isAllowedEcommerceCashPayment});
//
//   CheckList.fromJson(Map<String, dynamic> json) {
//     isDietPlanAllowed = json['IsDietPlanAllowed'];
//     restrictScreenshot = json['RestrictScreenshot'];
//     showWorkoutModule = json['ShowWorkoutModule'];
//     showWaterIntake = json['ShowWaterIntake'];
//     isTrafficAllowed = json['IsTrafficAllowed'];
//     courseHomePage = json['CourseHomePage'];
//     cartNoteAndAddressSupportToBuySubscription =
//     json['CartNoteAndAddressSupportToBuySubscription'];
//     showSlotDateWiseOrderHistory = json['ShowSlotDateWiseOrderHistory'];
//     showCaloriesBreakdown = json['ShowCaloriesBreakdown'];
//     canViewPhysioForm = json['CanViewPhysioForm'];
//     isNewCustomer = json['IsNewCustomer'];
//     canChat = json['CanChat'];
//     isPersonalized = json['IsPersonalized'];
//     isQRTabAllowed = json['IsQRTabAllowed'];
//     showSubscriptionStartDate = json['ShowSubscriptionStartDate'];
//     showCustomClientForm = json['ShowCustomClientForm'];
//     showDietModule = json['ShowDietModule'];
//     isClassesAllowed = json['IsClassesAllowed'];
//     willSubscriptionExpire = json['willSubscriptionExpire'];
//     isExternalLinkCheckIn = json['IsExternalLinkCheckIn'];
//     isDietPlanAssigned = json['IsDietPlanAssigned'];
//     restrictTaskWithTime = json['RestrictTaskWithTime'];
//     fitnessCenterPrivacyTermsURL = json['FitnessCenterPrivacyTermsURL'];
//     showTrackActivity = json['ShowTrackActivity'];
//     isMultiFCLogin = json['IsMultiFCLogin'];
//     isFlutterChatFeature = json['IsFlutterChatFeature'];
//     multiGym = json['MultiGym'];
//     canEditMeal = json['CanEditMeal'];
//     isWOPlanAllowed = json['IsWOPlanAllowed'];
//     makeSecondaryBannersHorizontal = json['MakeSecondaryBannersHorizontal'];
//     isAccepted = json['isAccepted'];
//     isCustomFormAvailable = json['IsCustomFormAvailable'];
//     showAssessment = json['ShowAssessment'];
//     showSleepTracker = json['ShowSleepTracker'];
//     fitnessCenterTermsUserURL = json['FitnessCenterTermsUserURL'];
//     canReferFriend = json['CanReferFriend'];
//     showSubscriptionBuyPrice = json['ShowSubscriptionBuyPrice'];
//     trainerId = json['TrainerId'];
//     isAllowedEcommerce = json['IsAllowedEcommerce'];
//     showAddTransformationButton = json['ShowAddTransformationButton'];
//     showServiceBanners = json['ShowServiceBanners'];
//     showAddRecipe = json['ShowAddRecipe'];
//     showDietPlanPdfScreen = json['ShowDietPlanPdfScreen'];
//     showFutureAndHistoryDiets = json['ShowFutureAndHistoryDiets'];
//     showClapsRankInChallenges = json['ShowClapsRankInChallenges'];
//     showCaloriesBreakdownCustomer = json['ShowCaloriesBreakdownCustomer'];
//     isCustomScreenTabAllow = json['IsCustomScreenTabAllow'];
//     canAddFood = json['CanAddFood'];
//     showSubscriptionTotalPrice = json['ShowSubscriptionTotalPrice'];
//     isCenterActive = json['isCenterActive'];
//     showHomeNotification = json['ShowHomeNotification'];
//     showAddBodyTemperatureBottomSheet =
//     json['ShowAddBodyTemperatureBottomSheet'];
//     isWeightTrainingAllowed = json['IsWeightTrainingAllowed'];
//     showQuickAction = json['ShowQuickAction'];
//     iSPAYMENTENABLED = json['IS_PAYMENT_ENABLED'];
//     showBrowsePlanOption = json['ShowBrowsePlanOption'];
//     displayDate = json['DisplayDate'];
//     showServiceImageOnTop = json['ShowServiceImageOnTop'];
//     paidClientCanJoinLiveSession = json['PaidClientCanJoinLiveSession'];
//     isYoga = json['IsYoga'];
//     isOnlineSubscribed = json['IsOnlineSubscribed'];
//     showTrainerNameInHomePage = json['ShowTrainerNameInHomePage'];
//     termsMessage = json['TermsMessage'];
//     isOnlineTrainingApp = json['IsOnlineTrainingApp'];
//     canCallTrainer = json['CanCallTrainer'];
//     showTransformationBeforeTrackActivity =
//     json['ShowTransformationBeforeTrackActivity'];
//     allowCourses = json['AllowCourses'];
//     isPTTabAllowed = json['IsPTTabAllowed'];
//     showEcommerceHomePage = json['ShowEcommerceHomePage'];
//     isSubscribed = json['IsSubscribed'];
//     canBookAppointment = json['CanBookAppointment'];
//     canFreezeMemberships = json['CanFreezeMemberships'];
//     categoryId = json['CategoryId'];
//     chatId = json['ChatId'];
//     isWOPlanAssigned = json['IsWOPlanAssigned'];
//     isCardioAllowed = json['IsCardioAllowed'];
//     isPlansAvailable = json['IsPlansAvailable'];
//     canViewPARQForm = json['CanViewPARQForm'];
//     yDLTermsURL = json['YDLTermsURL'];
//     isCommunityFeatureAllowed = json['IsCommunityFeatureAllowed'];
//     showBatchesForCheckIn = json['ShowBatchesForCheckIn'];
//     dROPBOXACCESSTOKEN = json['DROPBOX_ACCESS_TOKEN'];
//     isExpired = json['IsExpired'];
//     isCustomerBlocked = json['isCustomerBlocked'];
//     ecommerceProductListType = json['EcommerceProductListType'];
//     showExerciseVolumeGraph = json['ShowExerciseVolumeGraph'];
//     showEcommerceSubscribe = json['ShowEcommerceSubscribe'];
//     hidePincode = json['HidePincode'];
//     enableDietNotePic = json['EnableDietNotePic'];
//     showMyActivities = json['ShowMyActivities'];
//     showWorkshop = json['ShowWorkshop'];
//     canUploadVideo = json['CanUploadVideo'];
//     showChallengePlayerOfTheDay = json['ShowChallengePlayerOfTheDay'];
//     isYDmembership = json['isYDmembership'];
//     canWhatsAppTrainer = json['CanWhatsAppTrainer'];
//     showBatchInfo = json['ShowBatchInfo'];
//     showAppointment = json['ShowAppointment'];
//     measurementUrl = json['MeasurementUrl'];
//     isAutoCheckInAllowed = json['IsAutoCheckInAllowed'];
//     allowRecipes = json['AllowRecipes'];
//     isAllowedEcommerceCashPayment = json['IsAllowedEcommerceCashPayment'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['IsDietPlanAllowed'] = this.isDietPlanAllowed;
//     data['RestrictScreenshot'] = this.restrictScreenshot;
//     data['ShowWorkoutModule'] = this.showWorkoutModule;
//     data['ShowWaterIntake'] = this.showWaterIntake;
//     data['IsTrafficAllowed'] = this.isTrafficAllowed;
//     data['CourseHomePage'] = this.courseHomePage;
//     data['CartNoteAndAddressSupportToBuySubscription'] =
//         this.cartNoteAndAddressSupportToBuySubscription;
//     data['ShowSlotDateWiseOrderHistory'] = this.showSlotDateWiseOrderHistory;
//     data['ShowCaloriesBreakdown'] = this.showCaloriesBreakdown;
//     data['CanViewPhysioForm'] = this.canViewPhysioForm;
//     data['IsNewCustomer'] = this.isNewCustomer;
//     data['CanChat'] = this.canChat;
//     data['IsPersonalized'] = this.isPersonalized;
//     data['IsQRTabAllowed'] = this.isQRTabAllowed;
//     data['ShowSubscriptionStartDate'] = this.showSubscriptionStartDate;
//     data['ShowCustomClientForm'] = this.showCustomClientForm;
//     data['ShowDietModule'] = this.showDietModule;
//     data['IsClassesAllowed'] = this.isClassesAllowed;
//     data['willSubscriptionExpire'] = this.willSubscriptionExpire;
//     data['IsExternalLinkCheckIn'] = this.isExternalLinkCheckIn;
//     data['IsDietPlanAssigned'] = this.isDietPlanAssigned;
//     data['RestrictTaskWithTime'] = this.restrictTaskWithTime;
//     data['FitnessCenterPrivacyTermsURL'] = this.fitnessCenterPrivacyTermsURL;
//     data['ShowTrackActivity'] = this.showTrackActivity;
//     data['IsMultiFCLogin'] = this.isMultiFCLogin;
//     data['IsFlutterChatFeature'] = this.isFlutterChatFeature;
//     data['MultiGym'] = this.multiGym;
//     data['CanEditMeal'] = this.canEditMeal;
//     data['IsWOPlanAllowed'] = this.isWOPlanAllowed;
//     data['MakeSecondaryBannersHorizontal'] =
//         this.makeSecondaryBannersHorizontal;
//     data['isAccepted'] = this.isAccepted;
//     data['IsCustomFormAvailable'] = this.isCustomFormAvailable;
//     data['ShowAssessment'] = this.showAssessment;
//     data['ShowSleepTracker'] = this.showSleepTracker;
//     data['FitnessCenterTermsUserURL'] = this.fitnessCenterTermsUserURL;
//     data['CanReferFriend'] = this.canReferFriend;
//     data['ShowSubscriptionBuyPrice'] = this.showSubscriptionBuyPrice;
//     data['TrainerId'] = this.trainerId;
//     data['IsAllowedEcommerce'] = this.isAllowedEcommerce;
//     data['ShowAddTransformationButton'] = this.showAddTransformationButton;
//     data['ShowServiceBanners'] = this.showServiceBanners;
//     data['ShowAddRecipe'] = this.showAddRecipe;
//     data['ShowDietPlanPdfScreen'] = this.showDietPlanPdfScreen;
//     data['ShowFutureAndHistoryDiets'] = this.showFutureAndHistoryDiets;
//     data['ShowClapsRankInChallenges'] = this.showClapsRankInChallenges;
//     data['ShowCaloriesBreakdownCustomer'] = this.showCaloriesBreakdownCustomer;
//     data['IsCustomScreenTabAllow'] = this.isCustomScreenTabAllow;
//     data['CanAddFood'] = this.canAddFood;
//     data['ShowSubscriptionTotalPrice'] = this.showSubscriptionTotalPrice;
//     data['isCenterActive'] = this.isCenterActive;
//     data['ShowHomeNotification'] = this.showHomeNotification;
//     data['ShowAddBodyTemperatureBottomSheet'] =
//         this.showAddBodyTemperatureBottomSheet;
//     data['IsWeightTrainingAllowed'] = this.isWeightTrainingAllowed;
//     data['ShowQuickAction'] = this.showQuickAction;
//     data['IS_PAYMENT_ENABLED'] = this.iSPAYMENTENABLED;
//     data['ShowBrowsePlanOption'] = this.showBrowsePlanOption;
//     data['DisplayDate'] = this.displayDate;
//     data['ShowServiceImageOnTop'] = this.showServiceImageOnTop;
//     data['PaidClientCanJoinLiveSession'] = this.paidClientCanJoinLiveSession;
//     data['IsYoga'] = this.isYoga;
//     data['IsOnlineSubscribed'] = this.isOnlineSubscribed;
//     data['ShowTrainerNameInHomePage'] = this.showTrainerNameInHomePage;
//     data['TermsMessage'] = this.termsMessage;
//     data['IsOnlineTrainingApp'] = this.isOnlineTrainingApp;
//     data['CanCallTrainer'] = this.canCallTrainer;
//     data['ShowTransformationBeforeTrackActivity'] =
//         this.showTransformationBeforeTrackActivity;
//     data['AllowCourses'] = this.allowCourses;
//     data['IsPTTabAllowed'] = this.isPTTabAllowed;
//     data['ShowEcommerceHomePage'] = this.showEcommerceHomePage;
//     data['IsSubscribed'] = this.isSubscribed;
//     data['CanBookAppointment'] = this.canBookAppointment;
//     data['CanFreezeMemberships'] = this.canFreezeMemberships;
//     data['CategoryId'] = this.categoryId;
//     data['ChatId'] = this.chatId;
//     data['IsWOPlanAssigned'] = this.isWOPlanAssigned;
//     data['IsCardioAllowed'] = this.isCardioAllowed;
//     data['IsPlansAvailable'] = this.isPlansAvailable;
//     data['CanViewPARQForm'] = this.canViewPARQForm;
//     data['YDLTermsURL'] = this.yDLTermsURL;
//     data['IsCommunityFeatureAllowed'] = this.isCommunityFeatureAllowed;
//     data['ShowBatchesForCheckIn'] = this.showBatchesForCheckIn;
//     data['DROPBOX_ACCESS_TOKEN'] = this.dROPBOXACCESSTOKEN;
//     data['IsExpired'] = this.isExpired;
//     data['isCustomerBlocked'] = this.isCustomerBlocked;
//     data['EcommerceProductListType'] = this.ecommerceProductListType;
//     data['ShowExerciseVolumeGraph'] = this.showExerciseVolumeGraph;
//     data['ShowEcommerceSubscribe'] = this.showEcommerceSubscribe;
//     data['HidePincode'] = this.hidePincode;
//     data['EnableDietNotePic'] = this.enableDietNotePic;
//     data['ShowMyActivities'] = this.showMyActivities;
//     data['ShowWorkshop'] = this.showWorkshop;
//     data['CanUploadVideo'] = this.canUploadVideo;
//     data['ShowChallengePlayerOfTheDay'] = this.showChallengePlayerOfTheDay;
//     data['isYDmembership'] = this.isYDmembership;
//     data['CanWhatsAppTrainer'] = this.canWhatsAppTrainer;
//     data['ShowBatchInfo'] = this.showBatchInfo;
//     data['ShowAppointment'] = this.showAppointment;
//     data['MeasurementUrl'] = this.measurementUrl;
//     data['IsAutoCheckInAllowed'] = this.isAutoCheckInAllowed;
//     data['AllowRecipes'] = this.allowRecipes;
//     data['IsAllowedEcommerceCashPayment'] = this.isAllowedEcommerceCashPayment;
//     return data;
//   }
// }

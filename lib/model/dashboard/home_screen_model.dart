// To parse this JSON data, do
//
//     final homeScreenModel = homeScreenModelFromJson(jsonString);

import 'dart:convert';

import 'package:strong_kiddo/model/dashboard/recipes/diet_item_listing_model.dart';

HomeScreenModel homeScreenModelFromJson(String str) => HomeScreenModel.fromJson(json.decode(str));

String homeScreenModelToJson(HomeScreenModel data) => json.encode(data.toJson());

class HomeScreenModel {
  String targetWeight;
  ActiveSubscription activeSubscription;
  List<dynamic> notifIndicator;
  BatchInfo batchInfo;
  String lastWeightDate;
  String ecommerceImg;
  List<dynamic> starTrainer;
  String totalWorkoutTime;
  String referDesc;
  String showBtnTransformation;
  String isOnlineSubscribed;
  List<LiveSession> liveSessions;
  String referMsg;
  ActiveSubscription campaign;
  List<Transformation> transformation;
  String checkedInId;
  String customScreenImg;
  String feedTitle;
  String targetBurnCal;
  String upsellPt;
  String assessmentImage;
  String unReadNotifications;
  String isCheckedIn;
  String checkedInFromInside;
  String trainerName;
  String isChildFormFilled;
  User user;
  String customerFcBase64;
  dynamic weightDeviation;
  String checkinTime;
  List<Challenge> challenges;
  String showWeightLog;
  List<DailyCheckList> dailyCheckList;
  String trainerProfilePic;
  String checkinTimeFormated;
  List<dynamic> batchInfoList;
  String currentWeightInKg;
  String targetConsumptionCal;
  String referTitle;
  String trainerId;
  String isFcOpen;
  String customerProfileMeterPercentage;
  List<dynamic> classList;
  String currentWeightDate;
  List<ActionItem> notifications;
  LastSessionDetails lastSessionDetails;
  String currencyUnicode;
  String totalCheckins;
  String isPersonalized;
  String notification;
  String fitnessCenterName;
  List<dynamic> workShop;
  String showScanQr;
  String currentWalletBalance;
  List<dynamic> courseList;
  String customerProfileMeterMsg;
  String canJoinBatch;
  String customerProfileId;
  String screenName;
  String stepsTarget;
  String checkInTimeStamp;
  String reopenTime;
  ActiveSubscription extraNotifications;
  String totalBurnedCal;
  String activitiesImage;
  String trainerRewardPoints;
  String transformationsImage;
  String assessmentBodyPartId;
  String waterConsumedToday;
  String afterCheckinMsg;
  List<dynamic> memberList;
  String referFriendBannerImg;
  String showServiceAlert;
  List<dynamic> allTrainers;
  String lastWeightInKg;
  String autoCheckInRadius;
  List<ActionItem> actionItems;
  String totalConsumedCal;
  String subscriptionAboutToExpire;
  String allowWallet;
  String callCDSApi;
  List<SecondaryBanner> sponsored;
  String checkinMsgColorCode;
  List<Diet> recipesList;
  List<SecondaryBanner> secondaryBanners;
  List<dynamic> paidCourseList;

  HomeScreenModel({
    required this.targetWeight,
    required this.activeSubscription,
    required this.notifIndicator,
    required this.batchInfo,
    required this.lastWeightDate,
    required this.ecommerceImg,
    required this.starTrainer,
    required this.totalWorkoutTime,
    required this.referDesc,
    required this.showBtnTransformation,
    required this.isOnlineSubscribed,
    required this.liveSessions,
    required this.referMsg,
    required this.campaign,
    required this.transformation,
    required this.checkedInId,
    required this.customScreenImg,
    required this.feedTitle,
    required this.targetBurnCal,
    required this.upsellPt,
    required this.assessmentImage,
    required this.unReadNotifications,
    required this.isCheckedIn,
    required this.checkedInFromInside,
    required this.trainerName,
    required this.isChildFormFilled,
    required this.user,
    required this.customerFcBase64,
    required this.weightDeviation,
    required this.checkinTime,
    required this.challenges,
    required this.showWeightLog,
    required this.dailyCheckList,
    required this.trainerProfilePic,
    required this.checkinTimeFormated,
    required this.batchInfoList,
    required this.currentWeightInKg,
    required this.targetConsumptionCal,
    required this.referTitle,
    required this.trainerId,
    required this.isFcOpen,
    required this.customerProfileMeterPercentage,
    required this.classList,
    required this.currentWeightDate,
    required this.notifications,
    required this.lastSessionDetails,
    required this.currencyUnicode,
    required this.totalCheckins,
    required this.isPersonalized,
    required this.notification,
    required this.fitnessCenterName,
    required this.workShop,
    required this.showScanQr,
    required this.currentWalletBalance,
    required this.courseList,
    required this.customerProfileMeterMsg,
    required this.canJoinBatch,
    required this.customerProfileId,
    required this.screenName,
    required this.stepsTarget,
    required this.checkInTimeStamp,
    required this.reopenTime,
    required this.extraNotifications,
    required this.totalBurnedCal,
    required this.activitiesImage,
    required this.trainerRewardPoints,
    required this.transformationsImage,
    required this.assessmentBodyPartId,
    required this.waterConsumedToday,
    required this.afterCheckinMsg,
    required this.memberList,
    required this.referFriendBannerImg,
    required this.showServiceAlert,
    required this.allTrainers,
    required this.lastWeightInKg,
    required this.autoCheckInRadius,
    required this.actionItems,
    required this.totalConsumedCal,
    required this.subscriptionAboutToExpire,
    required this.allowWallet,
    required this.callCDSApi,
    required this.sponsored,
    required this.checkinMsgColorCode,
    required this.recipesList,
    required this.secondaryBanners,
    required this.paidCourseList,
  });

  factory HomeScreenModel.fromJson(Map<String, dynamic> json) => HomeScreenModel(
    targetWeight: json["TargetWeight"] ?? "",
    activeSubscription: ActiveSubscription.fromJson(json["ActiveSubscription"]),
    notifIndicator: List<dynamic>.from(json["NotifIndicator"].map((x) => x)),
    batchInfo: BatchInfo.fromJson(json["BatchInfo"]),
    lastWeightDate: json["LastWeightDate"] ?? "",
    ecommerceImg: json["EcommerceImg"] ?? "",
    starTrainer: List<dynamic>.from(json["StarTrainer"].map((x) => x)),
    totalWorkoutTime: json["TotalWorkoutTime"] ?? "",
    referDesc: json["ReferDesc"] ?? "",
    showBtnTransformation: json["ShowBtnTransformation"] ?? "",
    isOnlineSubscribed: json["IsOnlineSubscribed"] ?? "",
    liveSessions: json.containsKey('LiveSessions') ? List<LiveSession>.from(json["LiveSessions"].map((x) => LiveSession.fromJson(x))) : [],
    referMsg: json["ReferMsg"] ?? '',
    campaign: ActiveSubscription.fromJson(json["Campaign"]),
    transformation: List<Transformation>.from(json["Transformation"].map((x) => Transformation.fromJson(x))),
    checkedInId: json["CheckedInId"] ?? "",
    customScreenImg: json["CustomScreenImg"] ?? "",
    feedTitle: json["FeedTitle"] ?? "",
    targetBurnCal: json["TargetBurnCal"] ?? "??",
    upsellPt: json["UpsellPT"] ?? "",
    assessmentImage: json["AssessmentImage"] ?? "",
    unReadNotifications: json["UnReadNotifications"] ?? "",
    isCheckedIn: json["isCheckedIn"] ?? "",
    checkedInFromInside: json["CheckedInFromInside"] ?? "",
    trainerName: json["TrainerName"] ?? "",
    isChildFormFilled: json["IsChildFormFilled"] ?? "",
    user: User.fromJson(json["User"]),
    customerFcBase64: json["CustomerFCBase64"] ?? "",
    weightDeviation: json["WeightDeviation"] ?? "",
    checkinTime: json["CheckinTime"] ?? "",
    challenges: List<Challenge>.from(json["Challenges"].map((x) => Challenge.fromJson(x))),
    showWeightLog: json["ShowWeightLog"] ?? "",
    dailyCheckList: List<DailyCheckList>.from(json["DailyCheckList"].map((x) => DailyCheckList.fromJson(x))),
    trainerProfilePic: json["TrainerProfilePic"] ?? "",
    checkinTimeFormated: json["CheckinTimeFormated"] ?? "",
    batchInfoList: List<dynamic>.from(json["BatchInfoList"].map((x) => x)),
    currentWeightInKg: json["CurrentWeightInKG"] ?? "",
    targetConsumptionCal: json["TargetConsumptionCal"] ?? "",
    referTitle: json["ReferTitle"] ?? "",
    trainerId: json["TrainerId"] ?? "",
    isFcOpen: json["isFCOpen"] ?? "",
    customerProfileMeterPercentage: json["CustomerProfileMeterPercentage"] ?? "",
    classList: List<dynamic>.from(json["ClassList"].map((x) => x)),
    currentWeightDate: json["CurrentWeightDate"] ?? "",
    notifications: List<ActionItem>.from(json["Notifications"].map((x) => ActionItem.fromJson(x))),
    lastSessionDetails: LastSessionDetails.fromJson(json["LastSessionDetails"]),
    currencyUnicode: json["CurrencyUnicode"] ?? "",
    totalCheckins: json["TotalCheckins"] ?? "",
    isPersonalized: json["isPersonalized"] ?? "",
    notification: json["Notification"] ?? "",
    fitnessCenterName: json["FitnessCenterName"] ?? "",
    workShop: List<dynamic>.from(json["WorkShop"].map((x) => x)),
    showScanQr: json["ShowScanQR"] ?? "",
    currentWalletBalance: json["CurrentWalletBalance"] ?? "",
    courseList: List<dynamic>.from(json["CourseList"].map((x) => x)),
    customerProfileMeterMsg: json["CustomerProfileMeterMsg"] ?? '',
    canJoinBatch: json["CanJoinBatch"] ?? "",
    customerProfileId: json["CustomerProfileId"] ?? "",
    screenName: json["ScreenName"] ?? "",
    stepsTarget: json["StepsTarget"] ?? "",
    checkInTimeStamp: json["CheckInTimeStamp"] ?? "",
    reopenTime: json["ReopenTime"] ?? "",
    extraNotifications: ActiveSubscription.fromJson(json["ExtraNotifications"]),
    totalBurnedCal: json["TotalBurnedCal"] ?? "",
    activitiesImage: json["ActivitiesImage"] ?? "",
    trainerRewardPoints: json["TrainerRewardPoints"] ?? "",
    transformationsImage: json["TransformationsImage"] ?? "",
    assessmentBodyPartId: json["AssessmentBodyPartId"] ?? "",
    waterConsumedToday: json["WaterConsumedToday"] ?? "",
    afterCheckinMsg: json["AfterCheckinMsg"] ?? "",
    memberList: List<dynamic>.from(json["MemberList"].map((x) => x)),
    referFriendBannerImg: json["ReferFriendBannerImg"] ?? "",
    showServiceAlert: json["ShowServiceAlert"] ?? "",
    allTrainers: List<dynamic>.from(json["AllTrainers"].map((x) => x)),
    lastWeightInKg: json["LastWeightInKG"] ?? "",
    autoCheckInRadius: json["AutoCheckInRadius "] ?? "",
    actionItems: List<ActionItem>.from(json["ActionItems"].map((x) => ActionItem.fromJson(x))),
    totalConsumedCal: json["TotalConsumedCal"] ?? "",
    subscriptionAboutToExpire: json["SubscriptionAboutToExpire"] ?? "",
    allowWallet: json["AllowWallet"] ?? "",
    callCDSApi: json["CallCDSAPI"] ?? "0",
    sponsored: List<SecondaryBanner>.from(json["Sponsored"].map((x) => SecondaryBanner.fromJson(x))),
    checkinMsgColorCode: json["CheckinMsgColorCode"] ?? "",
    recipesList: List<Diet>.from(json["RecipesList"].map((x) => Diet.fromJson(x))),
    secondaryBanners: List<SecondaryBanner>.from(json["SecondaryBanners"].map((x) => SecondaryBanner.fromJson(x))),
    paidCourseList: List<dynamic>.from(json["PaidCourseList"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "TargetWeight": targetWeight,
    "ActiveSubscription": activeSubscription.toJson(),
    "NotifIndicator": List<dynamic>.from(notifIndicator.map((x) => x)),
    "BatchInfo": batchInfo.toJson(),
    "LastWeightDate": lastWeightDate,
    "EcommerceImg": ecommerceImg,
    "StarTrainer": List<dynamic>.from(starTrainer.map((x) => x)),
    "TotalWorkoutTime": totalWorkoutTime,
    "ReferDesc": referDesc,
    "ShowBtnTransformation": showBtnTransformation,
    "IsOnlineSubscribed": isOnlineSubscribed,
    "LiveSessions": List<dynamic>.from(liveSessions.map((x) => x)),
    "ReferMsg": referMsg,
    "Campaign": campaign.toJson(),
    "Transformation": List<dynamic>.from(transformation.map((x) => x.toJson())),
    "CheckedInId": checkedInId,
    "CustomScreenImg": customScreenImg,
    "FeedTitle": feedTitle,
    "TargetBurnCal": targetBurnCal,
    "UpsellPT": upsellPt,
    "AssessmentImage": assessmentImage,
    "UnReadNotifications": unReadNotifications,
    "isCheckedIn": isCheckedIn,
    "CheckedInFromInside": checkedInFromInside,
    "TrainerName": trainerName,
    "IsChildFormFilled": isChildFormFilled,
    "User": user.toJson(),
    "CustomerFCBase64": customerFcBase64,
    "WeightDeviation": weightDeviation,
    "CheckinTime": checkinTime,
    "Challenges": List<Challenge>.from(challenges.map((x) => x)),
    "ShowWeightLog": showWeightLog,
    "DailyCheckList": List<dynamic>.from(dailyCheckList.map((x) => x.toJson())),
    "TrainerProfilePic": trainerProfilePic,
    "CheckinTimeFormated": checkinTimeFormated,
    "BatchInfoList": List<dynamic>.from(batchInfoList.map((x) => x)),
    "CurrentWeightInKG": currentWeightInKg,
    "TargetConsumptionCal": targetConsumptionCal,
    "ReferTitle": referTitle,
    "TrainerId": trainerId,
    "isFCOpen": isFcOpen,
    "CustomerProfileMeterPercentage": customerProfileMeterPercentage,
    "ClassList": List<dynamic>.from(classList.map((x) => x)),
    "CurrentWeightDate": currentWeightDate,
    "Notifications": List<dynamic>.from(notifications.map((x) => x.toJson())),
    "LastSessionDetails": lastSessionDetails.toJson(),
    "CurrencyUnicode": currencyUnicode,
    "TotalCheckins": totalCheckins,
    "isPersonalized": isPersonalized,
    "Notification": notification,
    "FitnessCenterName": fitnessCenterName,
    "WorkShop": List<dynamic>.from(workShop.map((x) => x)),
    "ShowScanQR": showScanQr,
    "CurrentWalletBalance": currentWalletBalance,
    "CourseList": List<dynamic>.from(courseList.map((x) => x)),
    "CustomerProfileMeterMsg": customerProfileMeterMsg,
    "CanJoinBatch": canJoinBatch,
    "CustomerProfileId": customerProfileId,
    "ScreenName": screenName,
    "StepsTarget": stepsTarget,
    "CheckInTimeStamp": checkInTimeStamp,
    "ReopenTime": reopenTime,
    "ExtraNotifications": extraNotifications.toJson(),
    "TotalBurnedCal": totalBurnedCal,
    "ActivitiesImage": activitiesImage,
    "TrainerRewardPoints": trainerRewardPoints,
    "TransformationsImage": transformationsImage,
    "AssessmentBodyPartId": assessmentBodyPartId,
    "WaterConsumedToday": waterConsumedToday,
    "AfterCheckinMsg": afterCheckinMsg,
    "MemberList": List<dynamic>.from(memberList.map((x) => x)),
    "ReferFriendBannerImg": referFriendBannerImg,
    "ShowServiceAlert": showServiceAlert,
    "AllTrainers": List<dynamic>.from(allTrainers.map((x) => x)),
    "LastWeightInKG": lastWeightInKg,
    "AutoCheckInRadius ": autoCheckInRadius,
    "ActionItems": List<dynamic>.from(actionItems.map((x) => x.toJson())),
    "TotalConsumedCal": totalConsumedCal,
    "SubscriptionAboutToExpire": subscriptionAboutToExpire,
    "AllowWallet": allowWallet,
    "CallCDSAPI": callCDSApi,
    "Sponsored": List<dynamic>.from(sponsored.map((x) => x.toJson())),
    "CheckinMsgColorCode": checkinMsgColorCode,
    "RecipesList": List<dynamic>.from(recipesList.map((x) => x.toJson())),
    "SecondaryBanners": List<dynamic>.from(secondaryBanners.map((x) => x.toJson())),
    "PaidCourseList": List<dynamic>.from(paidCourseList.map((x) => x)),
  };
}

class ActionItem {
  String text;
  String? linkSubId;
  String image;
  String icon;
  String linkId;
  String link;
  String colorCode;
  String id;

  ActionItem({
    required this.text,
    this.linkSubId,
    required this.image,
    required this.icon,
    required this.linkId,
    required this.link,
    required this.colorCode,
    required this.id,
  });

  factory ActionItem.fromJson(Map<String, dynamic> json) => ActionItem(
    text: json["Text"] ?? "",
    linkSubId: json["LinkSubId"] ?? "",
    image: json["Image"] ?? "",
    icon: json["Icon"] ?? "",
    linkId: json["LinkId"] ?? "",
    link: json["Link"] ?? "",
    colorCode: json["ColorCode"] ?? "",
    id: json["Id"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "Text": text,
    "LinkSubId": linkSubId,
    "Image": image,
    "Icon": icon,
    "LinkId": linkId,
    "Link": link,
    "ColorCode": colorCode,
    "Id": id,
  };
}

class ActiveSubscription {
  ActiveSubscription();

  factory ActiveSubscription.fromJson(Map<String, dynamic> json) => ActiveSubscription();

  Map<String, dynamic> toJson() => {};
}

class BatchInfo {
  String batchDescription;
  String batchSubTitle;
  String batchTitle;

  BatchInfo({
    required this.batchDescription,
    required this.batchSubTitle,
    required this.batchTitle,
  });

  factory BatchInfo.fromJson(Map<String, dynamic> json) => BatchInfo(
    batchDescription: json["BatchDescription"] ?? "",
    batchSubTitle: json["BatchSubTitle"] ?? "",
    batchTitle: json["BatchTitle"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "BatchDescription": batchDescription,
    "BatchSubTitle": batchSubTitle,
    "BatchTitle": batchTitle,
  };
}

class DailyCheckList {
  String subTitle;
  String linkId;
  String link;
  String targetValue;
  String title;
  String isLogged;
  String image;

  DailyCheckList({
    required this.subTitle,
    required this.linkId,
    required this.link,
    required this.targetValue,
    required this.title,
    required this.isLogged,
    required this.image,
  });

  factory DailyCheckList.fromJson(Map<String, dynamic> json) => DailyCheckList(
    subTitle: json["SubTitle"] ?? "",
    linkId: json["LinkId"] ?? "",
    link: json["Link"] ?? "",
    targetValue: json["TargetValue"] ?? "",
    title: json["Title"] ?? "",
    isLogged: json["IsLogged"] ?? "",
    image: json["Image"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "SubTitle": subTitle,
    "LinkId": linkId,
    "Link": link,
    "TargetValue": targetValue,
    "Title": title,
    "IsLogged": isLogged,
    "Image": image,
  };
}

class LastSessionDetails {
  String sessionId;
  String bodypart;
  String session;
  String date;
  String bodypartId;

  LastSessionDetails({
    required this.sessionId,
    required this.bodypart,
    required this.session,
    required this.date,
    required this.bodypartId,
  });

  factory LastSessionDetails.fromJson(Map<String, dynamic> json) => LastSessionDetails(
    sessionId: json["SessionId"] ?? "",
    bodypart: json["Bodypart"] ?? "",
    session: json["Session"] ?? "",
    date: json["Date"] ?? "",
    bodypartId: json["BodypartId"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "SessionId": sessionId,
    "Bodypart": bodypart,
    "Session": session,
    "Date": date,
    "BodypartId": bodypartId,
  };
}

class RecipesList {
  String itemName;
  String carbsInGms;
  String quantityUnits;
  String image;
  String isLogged;
  String notes;
  String catergoryId;
  String isVerified;
  String isVeg;
  String isSelfAdded;
  String videoLink;
  String fatsInGms;
  String catergoryName;
  String masterItemId;
  String foodSubType;
  String prepTime;
  String isRecipe;
  String protiensInGms;
  String quantityInGms;
  String fibersInGms;
  String pdfLink;
  List<dynamic> variants;
  String primarySource;
  String quantity;
  String quantityInMl;
  String calories;

  RecipesList({
    required this.itemName,
    required this.carbsInGms,
    required this.quantityUnits,
    required this.image,
    required this.isLogged,
    required this.notes,
    required this.catergoryId,
    required this.isVerified,
    required this.isVeg,
    required this.isSelfAdded,
    required this.videoLink,
    required this.fatsInGms,
    required this.catergoryName,
    required this.masterItemId,
    required this.foodSubType,
    required this.prepTime,
    required this.isRecipe,
    required this.protiensInGms,
    required this.quantityInGms,
    required this.fibersInGms,
    required this.pdfLink,
    required this.variants,
    required this.primarySource,
    required this.quantity,
    required this.quantityInMl,
    required this.calories,
  });

  factory RecipesList.fromJson(Map<String, dynamic> json) => RecipesList(
    itemName: json["ItemName"],
    carbsInGms: json["CarbsInGms"],
    quantityUnits: json["QuantityUnits"],
    image: json["Image"],
    isLogged: json["IsLogged"],
    notes: json["Notes"],
    catergoryId: json["CatergoryId"],
    isVerified: json["IsVerified"],
    isVeg: json["IsVeg"],
    isSelfAdded: json["IsSelfAdded"],
    videoLink: json["VideoLink"],
    fatsInGms: json["FatsInGms"],
    catergoryName: json["CatergoryName"],
    masterItemId: json["MasterItemId"],
    foodSubType: json["FoodSubType"],
    prepTime: json["PrepTime"],
    isRecipe: json["IsRecipe"],
    protiensInGms: json["ProtiensInGms"],
    quantityInGms: json["QuantityInGms"],
    fibersInGms: json["FibersInGms"],
    pdfLink: json["PDFLink"],
    variants: List<dynamic>.from(json["Variants"].map((x) => x)),
    primarySource: json["PrimarySource"],
    quantity: json["Quantity"],
    quantityInMl: json["QuantityInMl"],
    calories: json["Calories"] != null && json["Calories"].toString().isNotEmpty ? double.tryParse(json["Calories"].toString())!.toStringAsFixed(2) : "0",
  );

  Map<String, dynamic> toJson() => {
    "ItemName": itemName,
    "CarbsInGms": carbsInGms,
    "QuantityUnits": quantityUnits,
    "Image": image,
    "IsLogged": isLogged,
    "Notes": notes,
    "CatergoryId": catergoryId,
    "IsVerified": isVerified,
    "IsVeg": isVeg,
    "IsSelfAdded": isSelfAdded,
    "VideoLink": videoLink,
    "FatsInGms": fatsInGms,
    "CatergoryName": catergoryName,
    "MasterItemId": masterItemId,
    "FoodSubType": foodSubType,
    "PrepTime": prepTime,
    "IsRecipe": isRecipe,
    "ProtiensInGms": protiensInGms,
    "QuantityInGms": quantityInGms,
    "FibersInGms": fibersInGms,
    "PDFLink": pdfLink,
    "Variants": List<dynamic>.from(variants.map((x) => x)),
    "PrimarySource": primarySource,
    "Quantity": quantity,
    "QuantityInMl": quantityInMl,
    "Calories": calories,
  };
}

class SecondaryBanner {
  String createdAt;
  String webUrl;
  String type;
  String blogImage;
  String appendData;
  String blogBody;
  String blogId;
  String isExternalLink;
  String blogShortDescription;
  String blogGif;
  String blogSubTitle;
  String category;
  String blogTitle;

  SecondaryBanner({
    required this.createdAt,
    required this.webUrl,
    required this.type,
    required this.blogImage,
    required this.appendData,
    required this.blogBody,
    required this.blogId,
    required this.isExternalLink,
    required this.blogShortDescription,
    required this.blogGif,
    required this.blogSubTitle,
    required this.category,
    required this.blogTitle,
  });

  factory SecondaryBanner.fromJson(Map<String, dynamic> json) => SecondaryBanner(
    createdAt: json["CreatedAt"] ?? "",
    webUrl: json["WebURL"] ?? "",
    type: json["Type"] ?? "",
    blogImage: json["BlogImage"] ?? "",
    appendData: json["AppendData"] ?? "",
    blogBody: json["BlogBody"] ?? "",
    blogId: json["BlogId"] ?? "",
    isExternalLink: json["IsExternalLink"] ?? "",
    blogShortDescription: json["BlogShortDescription"] ?? "",
    blogGif: json["BlogGif"] ?? "",
    blogSubTitle: json["BlogSubTitle"] ?? "",
    category: json["Category"] ?? "",
    blogTitle: json["BlogTitle"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "CreatedAt": createdAt,
    "WebURL": webUrl,
    "Type": type,
    "BlogImage": blogImage,
    "AppendData": appendData,
    "BlogBody": blogBody,
    "BlogId": blogId,
    "IsExternalLink": isExternalLink,
    "BlogShortDescription": blogShortDescription,
    "BlogGif": blogGif,
    "BlogSubTitle": blogSubTitle,
    "Category": category,
    "BlogTitle": blogTitle,
  };
}

class Transformation {
  String webUrl;
  String customerUserId;
  String subTitle;
  String tranUnit;
  String image;
  String isExternalLink;
  String categoryId;
  String shortDescription;
  String clientName;
  String appendData;
  String gif;
  String link;
  String tranValue;
  String trainerId;
  String trainerImage;
  String title;
  String id;

  Transformation({
    required this.webUrl,
    required this.customerUserId,
    required this.subTitle,
    required this.tranUnit,
    required this.image,
    required this.isExternalLink,
    required this.categoryId,
    required this.shortDescription,
    required this.clientName,
    required this.appendData,
    required this.gif,
    required this.link,
    required this.tranValue,
    required this.trainerId,
    required this.trainerImage,
    required this.title,
    required this.id,
  });

  factory Transformation.fromJson(Map<String, dynamic> json) => Transformation(
    webUrl: json["WebURL"] ?? "",
    customerUserId: json["CustomerUserId"] ?? "",
    subTitle: json["SubTitle"] ?? "",
    tranUnit: json["TranUnit"] ?? "",
    image: json["Image"] ?? "",
    isExternalLink: json["IsExternalLink"] ?? "",
    categoryId: json["CategoryId"] ?? "",
    shortDescription: json["ShortDescription"] ?? "",
    clientName: json["ClientName"] ?? "",
    appendData: json["AppendData"] ?? "",
    gif: json["Gif"] ?? "",
    link: json["Link"] ?? "",
    tranValue: json["TranValue"] ?? "",
    trainerId: json["TrainerId"] ?? "",
    trainerImage: json["TrainerImage"] ?? "",
    title: json["Title"] ?? "",
    id: json["Id"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "WebURL": webUrl,
    "CustomerUserId": customerUserId,
    "SubTitle": subTitle,
    "TranUnit": tranUnit,
    "Image": image,
    "IsExternalLink": isExternalLink,
    "CategoryId": categoryId,
    "ShortDescription": shortDescription,
    "ClientName": clientName,
    "AppendData": appendData,
    "Gif": gif,
    "Link": link,
    "TranValue": tranValue,
    "TrainerId": trainerId,
    "TrainerImage": trainerImage,
    "Title": title,
    "Id": id,
  };
}

class Challenge {
  String id;
  String showTabLayout;
  String image;

  Challenge({
    required this.id,
    required this.showTabLayout,
    required this.image,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) => Challenge(
    id: json["Id"] ?? "",
    showTabLayout: json["ShowTabLayout"] ?? "",
    image: json["Image"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "ShowTabLayout": showTabLayout,
    "Image": image,
  };
}

class User {
  String totalCheckins;
  String challengeLevel;
  String customerHeight;
  String customerWeightKg;
  String customerGoal;
  List<String> thisWeekActivity;

  User({
    required this.totalCheckins,
    required this.challengeLevel,
    required this.customerHeight,
    required this.customerWeightKg,
    required this.customerGoal,
    required this.thisWeekActivity,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    totalCheckins: json["TotalCheckins"] ?? "",
    challengeLevel: json["ChallengeLevel"] ?? "",
    customerHeight: json["CustomerHeight"] ?? "",
    customerWeightKg: json["CustomerWeightKg"] ?? "",
    customerGoal: json["CustomerGoal"] ?? "",
    thisWeekActivity: List<String>.from(json["ThisWeekActivity"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "TotalCheckins": totalCheckins,
    "ChallengeLevel": challengeLevel,
    "CustomerHeight": customerHeight,
    "CustomerWeightKg": customerWeightKg,
    "CustomerGoal": customerGoal,
    "ThisWeekActivity": List<dynamic>.from(thisWeekActivity.map((x) => x)),
  };
}

LiveSession liveSessionFromJson(String str) => LiveSession.fromJson(json.decode(str));

String liveSessionToJson(LiveSession data) => json.encode(data.toJson());

class LiveSession {
  String trainerLastName;
  String sessionName;
  String startTimeStamp;
  String trainerFirstName;
  String roomName;
  String isPaidJitsi;
  String trainerProfilePic;
  String programId;
  String jitsiDomain;
  String jwtToken;
  String isSessionActive;
  String trainerId;
  String trainerUserId;
  String apiKeyJitsi;
  String liveSessionId;
  String endTimeStamp;
  String sessionStartTime;
  String externalLink;

  LiveSession({
    required this.trainerLastName,
    required this.sessionName,
    required this.startTimeStamp,
    required this.trainerFirstName,
    required this.roomName,
    required this.isPaidJitsi,
    required this.trainerProfilePic,
    required this.programId,
    required this.jitsiDomain,
    required this.jwtToken,
    required this.isSessionActive,
    required this.trainerId,
    required this.trainerUserId,
    required this.apiKeyJitsi,
    required this.liveSessionId,
    required this.endTimeStamp,
    required this.sessionStartTime,
    required this.externalLink,
  });

  factory LiveSession.fromJson(Map<String, dynamic> json) => LiveSession(
    trainerLastName: json["TrainerLastName"] ?? "",
    sessionName: json["SessionName"] ?? "",
    startTimeStamp: json["StartTimeStamp"] ?? "",
    trainerFirstName: json["TrainerFirstName"] ?? "",
    roomName: json["RoomName"] ?? "",
    isPaidJitsi: json["IsPaidJitsi"] ?? "",
    trainerProfilePic: json["TrainerProfilePic"] ?? "",
    programId: json["ProgramId"] ?? "",
    jitsiDomain: json["JitsiDomain"] ?? "",
    jwtToken: json["JWTToken"] ?? "",
    isSessionActive: json["IsSessionActive"] ?? "",
    trainerId: json["TrainerId"] ?? "",
    trainerUserId: json["TrainerUserId"] ?? "",
    apiKeyJitsi: json["APIKeyJitsi"] ?? "",
    liveSessionId: json["LiveSessionId"] ?? "",
    endTimeStamp: json["EndTimeStamp"] ?? "",
    sessionStartTime: json["SessionStartTime"] ?? "",
    externalLink: json["ExternalLink"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "TrainerLastName": trainerLastName,
    "SessionName": sessionName,
    "StartTimeStamp": startTimeStamp,
    "TrainerFirstName": trainerFirstName,
    "RoomName": roomName,
    "IsPaidJitsi": isPaidJitsi,
    "TrainerProfilePic": trainerProfilePic,
    "ProgramId": programId,
    "JitsiDomain": jitsiDomain,
    "JWTToken": jwtToken,
    "IsSessionActive": isSessionActive,
    "TrainerId": trainerId,
    "TrainerUserId": trainerUserId,
    "APIKeyJitsi": apiKeyJitsi,
    "LiveSessionId": liveSessionId,
    "EndTimeStamp": endTimeStamp,
    "SessionStartTime": sessionStartTime,
    "ExternalLink": externalLink,
  };
}

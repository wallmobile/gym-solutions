import 'dart:convert';

CustomerProfileModel customerProfileModelFromJson(String str) => CustomerProfileModel.fromJson(json.decode(str));

String customerProfileModelToJson(CustomerProfileModel data) => json.encode(data.toJson());

class CustomerProfileModel {
  final String todayStep;
  final String customerDOB;
  final String checkedInId;
  final String showClientNumber;
  final String customerHeight;
  final String appInstallStatus;
  final String customerOrganizationName;
  final String todaySleepTracker;
  final String customerProfilePic;
  final String isGymFreeTrial;
  final String stepsTarget;
  final String isSessionAdded;
  final String bodyFat;
  final String activityLevel;
  final String customerProfileMeterMsg;
  final String customerEmergencyPhoneNo;
  final String customerGender;
  final String customerCoverPic;
  final String appLinkMsg;
  final String customerAge;
  final String aadharCardPic;
  final String checkinTime;
  final String canDelete;
  final String isDietAssigned;
  final String clientType;
  final String customerMembershipStatus;
  final String customerStreetAddr2;
  final String customerLandmark;
  final String customerLevel;
  final String customerEmergencyEmail;
  final String panCardPic;
  final String vegDays;
  final String customerDaysOfWorkout;
  final String customerSourceOfPromo;
  final String lastBodyPartWorkoutId;
  final String customerFirstName;
  final String whatsAppMsg;
  final String customerEmergencyRelation;
  final String lastBodyPartWorkout;
  final String customerUserId;
  final String isPTFreeTrial;
  final String isSessionStart;
  final String customerEmergencyLastName;
  final String customerMobile;
  final String customerEmergencyFirstName;
  final String checkinTimeFormated;
  final String bMR;
  final String dietPlanType;
  final String motivationStatus;
  final String appInviteMsg;
  final String isRequestedButton;
  final String waterTarget;
  final String customerState;
  final String customerStreetAddr1;
  final String totalCheckins;
  final String notes;
  final String appLinkButton;
  final String customerCity;
  final String customerWeightKg;
  final String yesterdayLogSteps;
  final String excessWeight;
  final String canSendLink;
  final String customerProfileMeterPercentage;
  final String customerDaysOfWeek;
  final String chatId;
  final String customerEmploymentStatus;
  final String customerLastName;
  final String clientLevel;
  final String todaysWaterIntake;
  final String customerPincode;
  final String memberId;
  final String rewardPoints;
  final String customerIsdCode;
  final String recommendedCalories;
  final String customerGoal;
  final String customerCountry;
  final String isWorkoutAssigned;
  final String bMI;
  final String customerEmail;

  CustomerProfileModel(
      {required this.todayStep,
      required this.customerDOB,
      required this.checkedInId,
      required this.showClientNumber,
      required this.customerHeight,
      required this.appInstallStatus,
      required this.customerOrganizationName,
      required this.todaySleepTracker,
      required this.customerProfilePic,
      required this.isGymFreeTrial,
      required this.stepsTarget,
      required this.isSessionAdded,
      required this.bodyFat,
      required this.activityLevel,
      required this.customerProfileMeterMsg,
      required this.customerEmergencyPhoneNo,
      required this.customerGender,
      required this.customerCoverPic,
      required this.appLinkMsg,
      required this.customerAge,
      required this.aadharCardPic,
      required this.checkinTime,
      required this.canDelete,
      required this.isDietAssigned,
      required this.clientType,
      required this.customerMembershipStatus,
      required this.customerStreetAddr2,
      required this.customerLandmark,
      required this.customerLevel,
      required this.customerEmergencyEmail,
      required this.panCardPic,
      required this.vegDays,
      required this.customerDaysOfWorkout,
      required this.customerSourceOfPromo,
      required this.lastBodyPartWorkoutId,
      required this.customerFirstName,
      required this.whatsAppMsg,
      required this.customerEmergencyRelation,
      required this.lastBodyPartWorkout,
      required this.customerUserId,
      required this.isPTFreeTrial,
      required this.isSessionStart,
      required this.customerEmergencyLastName,
      required this.customerMobile,
      required this.customerEmergencyFirstName,
      required this.checkinTimeFormated,
      required this.bMR,
      required this.dietPlanType,
      required this.motivationStatus,
      required this.appInviteMsg,
      required this.isRequestedButton,
      required this.waterTarget,
      required this.customerState,
      required this.customerStreetAddr1,
      required this.totalCheckins,
      required this.notes,
      required this.appLinkButton,
      required this.customerCity,
      required this.customerWeightKg,
      required this.yesterdayLogSteps,
      required this.excessWeight,
      required this.canSendLink,
      required this.customerProfileMeterPercentage,
      required this.customerDaysOfWeek,
      required this.chatId,
      required this.customerEmploymentStatus,
      required this.customerLastName,
      required this.clientLevel,
      required this.todaysWaterIntake,
      required this.customerPincode,
      required this.memberId,
      required this.rewardPoints,
      required this.customerIsdCode,
      required this.recommendedCalories,
      required this.customerGoal,
      required this.customerCountry,
      required this.isWorkoutAssigned,
      required this.bMI,
      required this.customerEmail});
  factory CustomerProfileModel.fromJson(Map<String, dynamic> json) => CustomerProfileModel(
        todayStep: json['TodayStep'] ?? '',
        customerDOB: json['CustomerDOB'] ?? '',
        checkedInId: json['CheckedInId'] ?? '',
        showClientNumber: json['ShowClientNumber'] ?? '',
        customerHeight: json['CustomerHeight'] ?? '',
        appInstallStatus: json['AppInstallStatus'] ?? '',
        customerOrganizationName: json['CustomerOrganizationName'] ?? '',
        todaySleepTracker: json['TodaySleepTracker'] ?? '',
        customerProfilePic: json['CustomerProfilePic'] ?? '',
        isGymFreeTrial: json['IsGymFreeTrial'] ?? '',
        stepsTarget: json['StepsTarget'] ?? '',
        isSessionAdded: json['isSessionAdded'] ?? '',
        bodyFat: json['BodyFat'] ?? '',
        activityLevel: json['ActivityLevel'] ?? '',
        customerProfileMeterMsg: json['CustomerProfileMeterMsg'] ?? '',
        customerEmergencyPhoneNo: json['CustomerEmergencyPhoneNo'] ?? '',
        customerGender: json['CustomerGender'] ?? '',
        customerCoverPic: json['CustomerCoverPic'] ?? '',
        appLinkMsg: json['AppLinkMsg'] ?? '',
        customerAge: json['CustomerAge'] ?? '',
        aadharCardPic: json['AadharCardPic'] ?? '',
        checkinTime: json['CheckinTime'] ?? '',
        canDelete: json['CanDelete'] ?? '',
        isDietAssigned: json['isDietAssigned'] ?? '',
        clientType: json['ClientType'] ?? '',
        customerMembershipStatus: json['CustomerMembershipStatus'] ?? '',
        customerStreetAddr2: json['CustomerStreetAddr2'] ?? '',
        customerLandmark: json['CustomerLandmark'] ?? '',
        customerLevel: json['CustomerLevel'] ?? '',
        customerEmergencyEmail: json['CustomerEmergencyEmail'] ?? '',
        panCardPic: json['PanCardPic'] ?? '',
        vegDays: json['VegDays'] ?? '',
        customerDaysOfWorkout: json['CustomerDaysOfWorkout'] ?? '',
        customerSourceOfPromo: json['CustomerSourceOfPromo'] ?? '',
        lastBodyPartWorkoutId: json['LastBodyPartWorkoutId'] ?? '',
        customerFirstName: json['CustomerFirstName'] ?? '',
        whatsAppMsg: json['WhatsAppMsg'] ?? '',
        customerEmergencyRelation: json['CustomerEmergencyRelation'] ?? '',
        lastBodyPartWorkout: json['LastBodyPartWorkout'] ?? '',
        customerUserId: json['CustomerUserId'] ?? '',
        isPTFreeTrial: json['IsPTFreeTrial'] ?? '',
        isSessionStart: json['is_session_start'] ?? '',
        customerEmergencyLastName: json['CustomerEmergencyLastName'] ?? '',
        customerMobile: json['CustomerMobile'] ?? '',
        customerEmergencyFirstName: json['CustomerEmergencyFirstName'] ?? '',
        checkinTimeFormated: json['CheckinTimeFormated'] ?? '',
        bMR: json['BMR'] ?? '',
        dietPlanType: json['DietPlanType'] ?? '',
        motivationStatus: json['MotivationStatus'] ?? '',
        appInviteMsg: json['AppInviteMsg'] ?? '',
        isRequestedButton: json['IsRequestedButton'] ?? '',
        waterTarget: json['WaterTarget'] ?? '',
        customerState: json['CustomerState'] ?? '',
        customerStreetAddr1: json['CustomerStreetAddr1'] ?? '',
        totalCheckins: json['TotalCheckins'] ?? '',
        notes: json['Notes'] ?? '',
        appLinkButton: json['AppLinkButton'] ?? '',
        customerCity: json['CustomerCity'] ?? '',
        customerWeightKg: json['CustomerWeightKg'] ?? '',
        yesterdayLogSteps: json['YesterdayLogSteps'] ?? '',
        excessWeight: json['ExcessWeight'] ?? '',
        canSendLink: json['CanSendLink'] ?? '',
        customerProfileMeterPercentage: json['CustomerProfileMeterPercentage'] ?? '',
        customerDaysOfWeek: json['CustomerDaysOfWeek'] ?? '',
        chatId: json['ChatId'] ?? '',
        customerEmploymentStatus: json['CustomerEmploymentStatus'] ?? '',
        customerLastName: json['CustomerLastName'] ?? '',
        clientLevel: json['ClientLevel'] ?? '',
        todaysWaterIntake: json['TodaysWaterIntake'] ?? '',
        customerPincode: json['CustomerPincode'] ?? '',
        memberId: json['MemberId'] ?? '',
        rewardPoints: json['RewardPoints'] ?? '',
        customerIsdCode: json['CustomerIsdCode'] ?? '',
        recommendedCalories: json['RecommendedCalories'] ?? '',
        customerGoal: json['CustomerGoal'] ?? '',
        customerCountry: json['CustomerCountry'] ?? '',
        isWorkoutAssigned: json['isWorkoutAssigned'] ?? '',
        bMI: json['BMI'] ?? '',
        customerEmail: json['CustomerEmail'] ?? '',
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TodayStep'] = todayStep;
    data['CustomerDOB'] = customerDOB;
    data['CheckedInId'] = checkedInId;
    data['ShowClientNumber'] = showClientNumber;
    data['CustomerHeight'] = customerHeight;
    data['AppInstallStatus'] = appInstallStatus;
    data['CustomerOrganizationName'] = customerOrganizationName;
    data['TodaySleepTracker'] = todaySleepTracker;
    data['CustomerProfilePic'] = customerProfilePic;
    data['IsGymFreeTrial'] = isGymFreeTrial;
    data['StepsTarget'] = stepsTarget;
    data['isSessionAdded'] = isSessionAdded;
    data['BodyFat'] = bodyFat;
    data['ActivityLevel'] = activityLevel;
    data['CustomerProfileMeterMsg'] = customerProfileMeterMsg;
    data['CustomerEmergencyPhoneNo'] = customerEmergencyPhoneNo;
    data['CustomerGender'] = customerGender;
    data['CustomerCoverPic'] = customerCoverPic;
    data['AppLinkMsg'] = appLinkMsg;
    data['CustomerAge'] = customerAge;
    data['AadharCardPic'] = aadharCardPic;
    data['CheckinTime'] = checkinTime;
    data['CanDelete'] = canDelete;
    data['isDietAssigned'] = isDietAssigned;
    data['ClientType'] = clientType;
    data['CustomerMembershipStatus'] = customerMembershipStatus;
    data['CustomerStreetAddr2'] = customerStreetAddr2;
    data['CustomerLandmark'] = customerLandmark;
    data['CustomerLevel'] = customerLevel;
    data['CustomerEmergencyEmail'] = customerEmergencyEmail;
    data['PanCardPic'] = panCardPic;
    data['VegDays'] = vegDays;
    data['CustomerDaysOfWorkout'] = customerDaysOfWorkout;
    data['CustomerSourceOfPromo'] = customerSourceOfPromo;
    data['LastBodyPartWorkoutId'] = lastBodyPartWorkoutId;
    data['CustomerFirstName'] = customerFirstName;
    data['WhatsAppMsg'] = whatsAppMsg;
    data['CustomerEmergencyRelation'] = customerEmergencyRelation;
    data['LastBodyPartWorkout'] = lastBodyPartWorkout;
    data['CustomerUserId'] = customerUserId;
    data['IsPTFreeTrial'] = isPTFreeTrial;
    data['is_session_start'] = isSessionStart;
    data['CustomerEmergencyLastName'] = customerEmergencyLastName;
    data['CustomerMobile'] = customerMobile;
    data['CustomerEmergencyFirstName'] = customerEmergencyFirstName;
    data['CheckinTimeFormated'] = checkinTimeFormated;
    data['BMR'] = bMR;
    data['DietPlanType'] = dietPlanType;
    data['MotivationStatus'] = motivationStatus;
    data['AppInviteMsg'] = appInviteMsg;
    data['IsRequestedButton'] = isRequestedButton;
    data['WaterTarget'] = waterTarget;
    data['CustomerState'] = customerState;
    data['CustomerStreetAddr1'] = customerStreetAddr1;
    data['TotalCheckins'] = totalCheckins;
    data['Notes'] = notes;
    data['AppLinkButton'] = appLinkButton;
    data['CustomerCity'] = customerCity;
    data['CustomerWeightKg'] = customerWeightKg;
    data['YesterdayLogSteps'] = yesterdayLogSteps;
    data['ExcessWeight'] = excessWeight;
    data['CanSendLink'] = canSendLink;
    data['CustomerProfileMeterPercentage'] = customerProfileMeterPercentage;
    data['CustomerDaysOfWeek'] = customerDaysOfWeek;
    data['ChatId'] = chatId;
    data['CustomerEmploymentStatus'] = customerEmploymentStatus;
    data['CustomerLastName'] = customerLastName;
    data['ClientLevel'] = clientLevel;
    data['TodaysWaterIntake'] = todaysWaterIntake;
    data['CustomerPincode'] = customerPincode;
    data['MemberId'] = memberId;
    data['RewardPoints'] = rewardPoints;
    data['CustomerIsdCode'] = customerIsdCode;
    data['RecommendedCalories'] = recommendedCalories;
    data['CustomerGoal'] = customerGoal;
    data['CustomerCountry'] = customerCountry;
    data['isWorkoutAssigned'] = isWorkoutAssigned;
    data['BMI'] = bMI;
    data['CustomerEmail'] = customerEmail;
    return data;
  }

  String get fullName {
    return "$customerFirstName $customerLastName";
  }

  String get fullMobile {
    return "$customerCountry $customerMobile";
  }
}

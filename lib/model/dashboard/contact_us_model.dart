// To parse this JSON data, do
//
//     final contactUsModel = contactUsModelFromJson(jsonString);

import 'dart:convert';

ContactUsModel contactUsModelFromJson(String str) => ContactUsModel.fromJson(json.decode(str));

String contactUsModelToJson(ContactUsModel data) => json.encode(data.toJson());

class ContactUsModel {
  String? fitnessCenterName;
  String? fitnessCenterFmMobile;
  String? fitnessCenterTagLine;
  String? fitnessCenterGstin;
  String? isReferenceCodeCompulsory;
  String? fitnessCenterFmName;
  String? fitnessCenterVideo;
  String? fitnessCenterFmEmail;
  String? getReferalCodeUrl;
  String? fitnessCenterLng;
  String? fitnessCenterLat;
  String? fitnessCenterSupMobile;
  String? loginType;
  String? fitnessCenterDescription;
  String? fitnessCenterCity;
  String? isWhtasAppReferenceCode;
  String? fitnessCenterStreet2;
  String? ydlTermsUrl;
  String? fitnessCenterDmName;
  String? fitnessCenterCover;
  String? showTransformations;
  List<FitnessCenterFacility>? fitnessCenterFacilities;
  String? fitnessCenterCountry;
  FitnessCenterOtpManager? fitnessCenterOtpManager;
  String? fitnessCenterDmEmail;
  String? fitnessCenterId;
  String? fitnessCenterEmail;
  String? fitnessCenterSubLocality2;
  String? fitnessCenterLandline;
  String? fitnessCenterTermsUserUrl;
  List<FitnessCenterSocialLink>? fitnessCenterSocialLinks;
  String? fitnessCenterAndroidLink;
  String? fitnessCenterSubLocality1;
  String? fitnessCenterStreet1;
  String? fitnessCenterWebsite;
  String? fitnessCenterLandmark;
  String? canSignUp;
  String? fitnessCenterPrivacyTermsUrl;
  String? fitnessCenterState;
  String? fitnessCenterDmMobile;
  String? fitnessCenterSupEmail;
  String? isAccepted;
  String? fitnessCenterLogo;
  String? fitnessCenterCategory;
  String? fitnessCenterPincode;
  List<FitnessCenterTimming>? fitnessCenterTimmings;
  String? termsMessage;
  String? fitnessCenterIosLink;
  String? fitnessCenterMobile;
  String? fitnessCenterSupTollFree;
  List<TodayGymOpenStatus>? todayGymOpenStatus;

  ContactUsModel({
    this.fitnessCenterName,
    this.fitnessCenterFmMobile,
    this.fitnessCenterTagLine,
    this.fitnessCenterGstin,
    this.isReferenceCodeCompulsory,
    this.fitnessCenterFmName,
    this.fitnessCenterVideo,
    this.fitnessCenterFmEmail,
    this.getReferalCodeUrl,
    this.fitnessCenterLng,
    this.fitnessCenterLat,
    this.fitnessCenterSupMobile,
    this.loginType,
    this.fitnessCenterDescription,
    this.fitnessCenterCity,
    this.isWhtasAppReferenceCode,
    this.fitnessCenterStreet2,
    this.ydlTermsUrl,
    this.fitnessCenterDmName,
    this.fitnessCenterCover,
    this.showTransformations,
    this.fitnessCenterFacilities,
    this.fitnessCenterCountry,
    this.fitnessCenterOtpManager,
    this.fitnessCenterDmEmail,
    this.fitnessCenterId,
    this.fitnessCenterEmail,
    this.fitnessCenterSubLocality2,
    this.fitnessCenterLandline,
    this.fitnessCenterTermsUserUrl,
    this.fitnessCenterSocialLinks,
    this.fitnessCenterAndroidLink,
    this.fitnessCenterSubLocality1,
    this.fitnessCenterStreet1,
    this.fitnessCenterWebsite,
    this.fitnessCenterLandmark,
    this.canSignUp,
    this.fitnessCenterPrivacyTermsUrl,
    this.fitnessCenterState,
    this.fitnessCenterDmMobile,
    this.fitnessCenterSupEmail,
    this.isAccepted,
    this.fitnessCenterLogo,
    this.fitnessCenterCategory,
    this.fitnessCenterPincode,
    this.fitnessCenterTimmings,
    this.termsMessage,
    this.fitnessCenterIosLink,
    this.fitnessCenterMobile,
    this.fitnessCenterSupTollFree,
    this.todayGymOpenStatus,
  });

  factory ContactUsModel.fromJson(Map<String, dynamic> json) => ContactUsModel(
    fitnessCenterName: json["FitnessCenterName"],
    fitnessCenterFmMobile: json["FitnessCenterFmMobile"],
    fitnessCenterTagLine: json["FitnessCenterTagLine"],
    fitnessCenterGstin: json["FitnessCenterGSTIN"],
    isReferenceCodeCompulsory: json["IsReferenceCodeCompulsory"],
    fitnessCenterFmName: json["FitnessCenterFmName"],
    fitnessCenterVideo: json["FitnessCenterVideo"],
    fitnessCenterFmEmail: json["FitnessCenterFmEmail"],
    getReferalCodeUrl: json["GetReferalCodeURL"],
    fitnessCenterLng: json["FitnessCenterLng"],
    fitnessCenterLat: json["FitnessCenterLat"],
    fitnessCenterSupMobile: json["FitnessCenterSupMobile"],
    loginType: json["LoginType"],
    fitnessCenterDescription: json["FitnessCenterDescription"],
    fitnessCenterCity: json["FitnessCenterCity"],
    isWhtasAppReferenceCode: json["IsWhtasAppReferenceCode"],
    fitnessCenterStreet2: json["FitnessCenterStreet2"],
    ydlTermsUrl: json["YDLTermsURL"],
    fitnessCenterDmName: json["FitnessCenterDmName"],
    fitnessCenterCover: json["FitnessCenterCover"],
    showTransformations: json["ShowTransformations"],
    fitnessCenterFacilities: json["FitnessCenterFacilities"] == null ? [] : List<FitnessCenterFacility>.from(json["FitnessCenterFacilities"]!.map((x) => FitnessCenterFacility.fromJson(x))),
    fitnessCenterCountry: json["FitnessCenterCountry"],
    fitnessCenterOtpManager: json["FitnessCenterOTPManager"] == null ? null : FitnessCenterOtpManager.fromJson(json["FitnessCenterOTPManager"]),
    fitnessCenterDmEmail: json["FitnessCenterDmEmail"],
    fitnessCenterId: json["FitnessCenterId"],
    fitnessCenterEmail: json["FitnessCenterEmail"],
    fitnessCenterSubLocality2: json["FitnessCenterSubLocality2"],
    fitnessCenterLandline: json["FitnessCenterLandline"],
    fitnessCenterTermsUserUrl: json["FitnessCenterTermsUserURL"],
    fitnessCenterSocialLinks: json["FitnessCenterSocialLinks"] == null ? [] : List<FitnessCenterSocialLink>.from(json["FitnessCenterSocialLinks"]!.map((x) => FitnessCenterSocialLink.fromJson(x))),
    fitnessCenterAndroidLink: json["FitnessCenterAndroidLink"],
    fitnessCenterSubLocality1: json["FitnessCenterSubLocality1"],
    fitnessCenterStreet1: json["FitnessCenterStreet1"],
    fitnessCenterWebsite: json["FitnessCenterWebsite"],
    fitnessCenterLandmark: json["FitnessCenterLandmark"],
    canSignUp: json["CanSignUp"],
    fitnessCenterPrivacyTermsUrl: json["FitnessCenterPrivacyTermsURL"],
    fitnessCenterState: json["FitnessCenterState"],
    fitnessCenterDmMobile: json["FitnessCenterDmMobile"],
    fitnessCenterSupEmail: json["FitnessCenterSupEmail"],
    isAccepted: json["isAccepted"],
    fitnessCenterLogo: json["FitnessCenterLogo"],
    fitnessCenterCategory: json["FitnessCenterCategory"],
    fitnessCenterPincode: json["FitnessCenterPincode"],
    fitnessCenterTimmings: json["FitnessCenterTimmings"] == null ? [] : List<FitnessCenterTimming>.from(json["FitnessCenterTimmings"]!.map((x) => FitnessCenterTimming.fromJson(x))),
    termsMessage: json["TermsMessage"],
    fitnessCenterIosLink: json["FitnessCenterIOSLink"],
    fitnessCenterMobile: json["FitnessCenterMobile"],
    fitnessCenterSupTollFree: json["FitnessCenterSupTollFree"],
    todayGymOpenStatus: json["TodayGymOpenStatus"] == null ? [] : List<TodayGymOpenStatus>.from(json["TodayGymOpenStatus"]!.map((x) => TodayGymOpenStatus.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "FitnessCenterName": fitnessCenterName,
    "FitnessCenterFmMobile": fitnessCenterFmMobile,
    "FitnessCenterTagLine": fitnessCenterTagLine,
    "FitnessCenterGSTIN": fitnessCenterGstin,
    "IsReferenceCodeCompulsory": isReferenceCodeCompulsory,
    "FitnessCenterFmName": fitnessCenterFmName,
    "FitnessCenterVideo": fitnessCenterVideo,
    "FitnessCenterFmEmail": fitnessCenterFmEmail,
    "GetReferalCodeURL": getReferalCodeUrl,
    "FitnessCenterLng": fitnessCenterLng,
    "FitnessCenterLat": fitnessCenterLat,
    "FitnessCenterSupMobile": fitnessCenterSupMobile,
    "LoginType": loginType,
    "FitnessCenterDescription": fitnessCenterDescription,
    "FitnessCenterCity": fitnessCenterCity,
    "IsWhtasAppReferenceCode": isWhtasAppReferenceCode,
    "FitnessCenterStreet2": fitnessCenterStreet2,
    "YDLTermsURL": ydlTermsUrl,
    "FitnessCenterDmName": fitnessCenterDmName,
    "FitnessCenterCover": fitnessCenterCover,
    "ShowTransformations": showTransformations,
    "FitnessCenterFacilities": fitnessCenterFacilities == null ? [] : List<dynamic>.from(fitnessCenterFacilities!.map((x) => x.toJson())),
    "FitnessCenterCountry": fitnessCenterCountry,
    "FitnessCenterOTPManager": fitnessCenterOtpManager?.toJson(),
    "FitnessCenterDmEmail": fitnessCenterDmEmail,
    "FitnessCenterId": fitnessCenterId,
    "FitnessCenterEmail": fitnessCenterEmail,
    "FitnessCenterSubLocality2": fitnessCenterSubLocality2,
    "FitnessCenterLandline": fitnessCenterLandline,
    "FitnessCenterTermsUserURL": fitnessCenterTermsUserUrl,
    "FitnessCenterSocialLinks": fitnessCenterSocialLinks == null ? [] : List<dynamic>.from(fitnessCenterSocialLinks!.map((x) => x.toJson())),
    "FitnessCenterAndroidLink": fitnessCenterAndroidLink,
    "FitnessCenterSubLocality1": fitnessCenterSubLocality1,
    "FitnessCenterStreet1": fitnessCenterStreet1,
    "FitnessCenterWebsite": fitnessCenterWebsite,
    "FitnessCenterLandmark": fitnessCenterLandmark,
    "CanSignUp": canSignUp,
    "FitnessCenterPrivacyTermsURL": fitnessCenterPrivacyTermsUrl,
    "FitnessCenterState": fitnessCenterState,
    "FitnessCenterDmMobile": fitnessCenterDmMobile,
    "FitnessCenterSupEmail": fitnessCenterSupEmail,
    "isAccepted": isAccepted,
    "FitnessCenterLogo": fitnessCenterLogo,
    "FitnessCenterCategory": fitnessCenterCategory,
    "FitnessCenterPincode": fitnessCenterPincode,
    "FitnessCenterTimmings": fitnessCenterTimmings == null ? [] : List<dynamic>.from(fitnessCenterTimmings!.map((x) => x.toJson())),
    "TermsMessage": termsMessage,
    "FitnessCenterIOSLink": fitnessCenterIosLink,
    "FitnessCenterMobile": fitnessCenterMobile,
    "FitnessCenterSupTollFree": fitnessCenterSupTollFree,
    "TodayGymOpenStatus": todayGymOpenStatus == null ? [] : List<dynamic>.from(todayGymOpenStatus!.map((x) => x.toJson())),
  };
}

class FitnessCenterFacility {
  String? facilityName;
  String? facilityImage;

  FitnessCenterFacility({
    this.facilityName,
    this.facilityImage,
  });

  factory FitnessCenterFacility.fromJson(Map<String, dynamic> json) => FitnessCenterFacility(
    facilityName: json["FacilityName"],
    facilityImage: json["FacilityImage"],
  );

  Map<String, dynamic> toJson() => {
    "FacilityName": facilityName,
    "FacilityImage": facilityImage,
  };
}

class FitnessCenterOtpManager {
  String? error;

  FitnessCenterOtpManager({
    this.error,
  });

  factory FitnessCenterOtpManager.fromJson(Map<String, dynamic> json) => FitnessCenterOtpManager(
    error: json["Error"],
  );

  Map<String, dynamic> toJson() => {
    "Error": error,
  };
}

class FitnessCenterSocialLink {
  String? socialName;
  String? socialImage;
  String? socialLink;

  FitnessCenterSocialLink({
    this.socialName,
    this.socialImage,
    this.socialLink,
  });

  factory FitnessCenterSocialLink.fromJson(Map<String, dynamic> json) => FitnessCenterSocialLink(
    socialName: json["SocialName"],
    socialImage: json["SocialImage"],
    socialLink: json["SocialLink"],
  );

  Map<String, dynamic> toJson() => {
    "SocialName": socialName,
    "SocialImage": socialImage,
    "SocialLink": socialLink,
  };
}

class FitnessCenterTimming {
  String? sessionSlotTo1;
  String? sessionAllowedGender1;
  String? sessionAllowedGender3;
  String? sessionSlotTo3;
  String? workingDays;
  String? sessionSlotTo2;
  String? sessionSlotFrom3;
  String? isOpen;
  String? sessionSlotFrom2;
  String? sessionAllowedGender2;
  String? sessionSlotFrom1;

  FitnessCenterTimming({
    this.sessionSlotTo1,
    this.sessionAllowedGender1,
    this.sessionAllowedGender3,
    this.sessionSlotTo3,
    this.workingDays,
    this.sessionSlotTo2,
    this.sessionSlotFrom3,
    this.isOpen,
    this.sessionSlotFrom2,
    this.sessionAllowedGender2,
    this.sessionSlotFrom1,
  });

  factory FitnessCenterTimming.fromJson(Map<String, dynamic> json) => FitnessCenterTimming(
    sessionSlotTo1: json["SessionSlotTo1"],
    sessionAllowedGender1: json["SessionAllowedGender1"],
    sessionAllowedGender3: json["SessionAllowedGender3"],
    sessionSlotTo3: json["SessionSlotTo3"],
    workingDays: json["WorkingDays"],
    sessionSlotTo2: json["SessionSlotTo2"],
    sessionSlotFrom3: json["SessionSlotFrom3"],
    isOpen: json["IsOpen"],
    sessionSlotFrom2: json["SessionSlotFrom2"],
    sessionAllowedGender2: json["SessionAllowedGender2"],
    sessionSlotFrom1: json["SessionSlotFrom1"],
  );

  Map<String, dynamic> toJson() => {
    "SessionSlotTo1": sessionSlotTo1,
    "SessionAllowedGender1": sessionAllowedGender1,
    "SessionAllowedGender3": sessionAllowedGender3,
    "SessionSlotTo3": sessionSlotTo3,
    "WorkingDays": workingDays,
    "SessionSlotTo2": sessionSlotTo2,
    "SessionSlotFrom3": sessionSlotFrom3,
    "IsOpen": isOpen,
    "SessionSlotFrom2": sessionSlotFrom2,
    "SessionAllowedGender2": sessionAllowedGender2,
    "SessionSlotFrom1": sessionSlotFrom1,
  };
}


class TodayGymOpenStatus {
  String? todayCloseTime;
  String? isOpen;
  String? todayOpenTime;
  String? todayDay;

  TodayGymOpenStatus({
    this.todayCloseTime,
    this.isOpen,
    this.todayOpenTime,
    this.todayDay,
  });

  factory TodayGymOpenStatus.fromJson(Map<String, dynamic> json) => TodayGymOpenStatus(
    todayCloseTime: json["TodayCloseTime"],
    isOpen: json["IsOpen"],
    todayOpenTime: json["TodayOpenTime"],
    todayDay: json["TodayDay"],
  );

  Map<String, dynamic> toJson() => {
    "TodayCloseTime": todayCloseTime,
    "IsOpen": isOpen,
    "TodayOpenTime": todayOpenTime,
    "TodayDay": todayDay,
  };
}


import 'dart:convert';

FitnessCenterInfoModel fitnessCenterInfoModelFromJson(String str) => FitnessCenterInfoModel.fromJson(json.decode(str));

String fitnessCenterInfoModelToJson(FitnessCenterInfoModel data) => json.encode(data.toJson());


class FitnessCenterInfoModel {
  String? isAccepted;
  String? canSignUp;
  String? fitnessCenterDmName;
  String? fitnessCenterSupEmail;
  String? fitnessCenterTagLine;
  String? fitnessCenterFmMobile;
  String? fitnessCenterCover;
  List<TodayGymOpenStatus>? todayGymOpenStatus;
  String? fitnessCenterSupTollFree;
  String? fitnessCenterAndroidLink;
  String? fitnessCenterSubLocality1;
  String? fitnessCenterDescription;
  String? fitnessCenterState;
  String? showTransformations;
  String? loginType;
  String? fitnessCenterDmMobile;
  String? fitnessCenterMobile;
  List<FitnessCenterTimmings>? fitnessCenterTimmings;
  String? fitnessCenterFmEmail;
  List<String>? fitnessCenterGallery;
  String? fitnessCenterSupMobile;
  String? fitnessCenterGSTIN;
  String? fitnessCenterLat;
  String? fitnessCenterLng;
  String? fitnessCenterStreet1;
  FitnessCenterOTPManager? fitnessCenterOTPManager;
  String? fitnessCenterLandmark;
  String? fitnessCenterFmName;
  String? isWhtasAppReferenceCode;
  String? fitnessCenterLogo;
  String? fitnessCenterCity;
  String? fitnessCenterPrivacyTermsURL;
  Offer? offer;
  String? fitnessCenterLandline;
  String? fitnessCenterStreet2;
  List<FitnessCenterFacilities>? fitnessCenterFacilities;
  List<IntroSliders>? introSliders;
  String? fitnessCenterEmail;
  String? fitnessCenterCountry;
  String? fitnessCenterIOSLink;
  String? yDLTermsURL;
  String? fitnessCenterTermsUserURL;
  String? termsMessage;
  String? fitnessCenterPincode;
  String? isReferenceCodeCompulsory;
  String? fitnessCenterSubLocality2;
  String? fitnessCenterCategory;
  String? getReferalCodeURL;
  String? fitnessCenterWebsite;
  String? fitnessCenterName;
  String? fitnessCenterId;
  String? fitnessCenterDmEmail;
  List<FitnessCenterSocialLinks>? fitnessCenterSocialLinks;
  String? fitnessCenterVideo;

  FitnessCenterInfoModel({this.isAccepted, this.canSignUp, this.fitnessCenterDmName, this.fitnessCenterSupEmail, this.fitnessCenterTagLine, this.fitnessCenterFmMobile, this.fitnessCenterCover, this.todayGymOpenStatus, this.fitnessCenterSupTollFree, this.fitnessCenterAndroidLink, this.fitnessCenterSubLocality1, this.fitnessCenterDescription, this.fitnessCenterState, this.showTransformations, this.loginType, this.fitnessCenterDmMobile, this.fitnessCenterMobile, this.fitnessCenterTimmings, this.fitnessCenterFmEmail, this.fitnessCenterGallery, this.fitnessCenterSupMobile, this.fitnessCenterGSTIN, this.fitnessCenterLat, this.fitnessCenterLng, this.fitnessCenterStreet1, this.fitnessCenterOTPManager, this.fitnessCenterLandmark, this.fitnessCenterFmName, this.isWhtasAppReferenceCode, this.fitnessCenterLogo, this.fitnessCenterCity, this.fitnessCenterPrivacyTermsURL, this.offer, this.fitnessCenterLandline, this.fitnessCenterStreet2, this.fitnessCenterFacilities, this.introSliders, this.fitnessCenterEmail, this.fitnessCenterCountry, this.fitnessCenterIOSLink, this.yDLTermsURL, this.fitnessCenterTermsUserURL, this.termsMessage, this.fitnessCenterPincode, this.isReferenceCodeCompulsory, this.fitnessCenterSubLocality2, this.fitnessCenterCategory, this.getReferalCodeURL, this.fitnessCenterWebsite, this.fitnessCenterName, this.fitnessCenterId, this.fitnessCenterDmEmail, this.fitnessCenterSocialLinks, this.fitnessCenterVideo});

  FitnessCenterInfoModel.fromJson(Map<String, dynamic> json) {
    isAccepted = json['isAccepted'];
    canSignUp = json['CanSignUp'];
    fitnessCenterDmName = json['FitnessCenterDmName'];
    fitnessCenterSupEmail = json['FitnessCenterSupEmail'];
    fitnessCenterTagLine = json['FitnessCenterTagLine'];
    fitnessCenterFmMobile = json['FitnessCenterFmMobile'];
    fitnessCenterCover = json['FitnessCenterCover'];
    if (json['TodayGymOpenStatus'] != null) {
      todayGymOpenStatus = <TodayGymOpenStatus>[];
      json['TodayGymOpenStatus'].forEach((v) { todayGymOpenStatus!.add(TodayGymOpenStatus.fromJson(v)); });
    }
    fitnessCenterSupTollFree = json['FitnessCenterSupTollFree'];
    fitnessCenterAndroidLink = json['FitnessCenterAndroidLink'];
    fitnessCenterSubLocality1 = json['FitnessCenterSubLocality1'];
    fitnessCenterDescription = json['FitnessCenterDescription'];
    fitnessCenterState = json['FitnessCenterState'];
    showTransformations = json['ShowTransformations'];
    loginType = json['LoginType'];
    fitnessCenterDmMobile = json['FitnessCenterDmMobile'];
    fitnessCenterMobile = json['FitnessCenterMobile'];
    if (json['FitnessCenterTimmings'] != null) {
      fitnessCenterTimmings = <FitnessCenterTimmings>[];
      json['FitnessCenterTimmings'].forEach((v) { fitnessCenterTimmings!.add(FitnessCenterTimmings.fromJson(v)); });
    }
    fitnessCenterFmEmail = json['FitnessCenterFmEmail'];
    fitnessCenterGallery = json['FitnessCenterGallery'].cast<String>();
    fitnessCenterSupMobile = json['FitnessCenterSupMobile'];
    fitnessCenterGSTIN = json['FitnessCenterGSTIN'];
    fitnessCenterLat = json['FitnessCenterLat'];
    fitnessCenterLng = json['FitnessCenterLng'];
    fitnessCenterStreet1 = json['FitnessCenterStreet1'];
    fitnessCenterOTPManager = json['FitnessCenterOTPManager'] != null ? FitnessCenterOTPManager.fromJson(json['FitnessCenterOTPManager']) : null;
    fitnessCenterLandmark = json['FitnessCenterLandmark'];
    fitnessCenterFmName = json['FitnessCenterFmName'];
    isWhtasAppReferenceCode = json['IsWhtasAppReferenceCode'];
    fitnessCenterLogo = json['FitnessCenterLogo'];
    fitnessCenterCity = json['FitnessCenterCity'];
    fitnessCenterPrivacyTermsURL = json['FitnessCenterPrivacyTermsURL'];
    offer = json['Offer'] != null ? Offer.fromJson(json['Offer']) : null;
    fitnessCenterLandline = json['FitnessCenterLandline'];
    fitnessCenterStreet2 = json['FitnessCenterStreet2'];
    if (json['FitnessCenterFacilities'] != null) {
      fitnessCenterFacilities = <FitnessCenterFacilities>[];
      json['FitnessCenterFacilities'].forEach((v) { fitnessCenterFacilities!.add(FitnessCenterFacilities.fromJson(v)); });
    }
    if (json['IntroSliders'] != null) {
      introSliders = <IntroSliders>[];
      json['IntroSliders'].forEach((v) { introSliders!.add(IntroSliders.fromJson(v)); });
    }
    fitnessCenterEmail = json['FitnessCenterEmail'];
    fitnessCenterCountry = json['FitnessCenterCountry'];
    fitnessCenterIOSLink = json['FitnessCenterIOSLink'];
    yDLTermsURL = json['YDLTermsURL'];
    fitnessCenterTermsUserURL = json['FitnessCenterTermsUserURL'];
    termsMessage = json['TermsMessage'];
    fitnessCenterPincode = json['FitnessCenterPincode'];
    isReferenceCodeCompulsory = json['IsReferenceCodeCompulsory'];
    fitnessCenterSubLocality2 = json['FitnessCenterSubLocality2'];
    fitnessCenterCategory = json['FitnessCenterCategory'];
    getReferalCodeURL = json['GetReferalCodeURL'];
    fitnessCenterWebsite = json['FitnessCenterWebsite'];
    fitnessCenterName = json['FitnessCenterName'];
    fitnessCenterId = json['FitnessCenterId'];
    fitnessCenterDmEmail = json['FitnessCenterDmEmail'];
    if (json['FitnessCenterSocialLinks'] != null) {
      fitnessCenterSocialLinks = <FitnessCenterSocialLinks>[];
      json['FitnessCenterSocialLinks'].forEach((v) { fitnessCenterSocialLinks!.add(FitnessCenterSocialLinks.fromJson(v)); });
    }
    fitnessCenterVideo = json['FitnessCenterVideo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isAccepted'] = isAccepted;
    data['CanSignUp'] = canSignUp;
    data['FitnessCenterDmName'] = fitnessCenterDmName;
    data['FitnessCenterSupEmail'] = fitnessCenterSupEmail;
    data['FitnessCenterTagLine'] = fitnessCenterTagLine;
    data['FitnessCenterFmMobile'] = fitnessCenterFmMobile;
    data['FitnessCenterCover'] = fitnessCenterCover;
    if (todayGymOpenStatus != null) {
      data['TodayGymOpenStatus'] = todayGymOpenStatus!.map((v) => v.toJson()).toList();
    }
    data['FitnessCenterSupTollFree'] = fitnessCenterSupTollFree;
    data['FitnessCenterAndroidLink'] = fitnessCenterAndroidLink;
    data['FitnessCenterSubLocality1'] = fitnessCenterSubLocality1;
    data['FitnessCenterDescription'] = fitnessCenterDescription;
    data['FitnessCenterState'] = fitnessCenterState;
    data['ShowTransformations'] = showTransformations;
    data['LoginType'] = loginType;
    data['FitnessCenterDmMobile'] = fitnessCenterDmMobile;
    data['FitnessCenterMobile'] = fitnessCenterMobile;
    if (fitnessCenterTimmings != null) {
      data['FitnessCenterTimmings'] = fitnessCenterTimmings!.map((v) => v.toJson()).toList();
    }
    data['FitnessCenterFmEmail'] = fitnessCenterFmEmail;
    data['FitnessCenterGallery'] = fitnessCenterGallery;
    data['FitnessCenterSupMobile'] = fitnessCenterSupMobile;
    data['FitnessCenterGSTIN'] = fitnessCenterGSTIN;
    data['FitnessCenterLat'] = fitnessCenterLat;
    data['FitnessCenterLng'] = fitnessCenterLng;
    data['FitnessCenterStreet1'] = fitnessCenterStreet1;
    if (fitnessCenterOTPManager != null) {
      data['FitnessCenterOTPManager'] = fitnessCenterOTPManager!.toJson();
    }
    data['FitnessCenterLandmark'] = fitnessCenterLandmark;
    data['FitnessCenterFmName'] = fitnessCenterFmName;
    data['IsWhtasAppReferenceCode'] = isWhtasAppReferenceCode;
    data['FitnessCenterLogo'] = fitnessCenterLogo;
    data['FitnessCenterCity'] = fitnessCenterCity;
    data['FitnessCenterPrivacyTermsURL'] = fitnessCenterPrivacyTermsURL;
    if (offer != null) {
      data['Offer'] = offer!.toJson();
    }
    data['FitnessCenterLandline'] = fitnessCenterLandline;
    data['FitnessCenterStreet2'] = fitnessCenterStreet2;
    if (fitnessCenterFacilities != null) {
      data['FitnessCenterFacilities'] = fitnessCenterFacilities!.map((v) => v.toJson()).toList();
    }
    if (introSliders != null) {
      data['IntroSliders'] = introSliders!.map((v) => v.toJson()).toList();
    }
    data['FitnessCenterEmail'] = fitnessCenterEmail;
    data['FitnessCenterCountry'] = fitnessCenterCountry;
    data['FitnessCenterIOSLink'] = fitnessCenterIOSLink;
    data['YDLTermsURL'] = yDLTermsURL;
    data['FitnessCenterTermsUserURL'] = fitnessCenterTermsUserURL;
    data['TermsMessage'] = termsMessage;
    data['FitnessCenterPincode'] = fitnessCenterPincode;
    data['IsReferenceCodeCompulsory'] = isReferenceCodeCompulsory;
    data['FitnessCenterSubLocality2'] = fitnessCenterSubLocality2;
    data['FitnessCenterCategory'] = fitnessCenterCategory;
    data['GetReferalCodeURL'] = getReferalCodeURL;
    data['FitnessCenterWebsite'] = fitnessCenterWebsite;
    data['FitnessCenterName'] = fitnessCenterName;
    data['FitnessCenterId'] = fitnessCenterId;
    data['FitnessCenterDmEmail'] = fitnessCenterDmEmail;
    if (fitnessCenterSocialLinks != null) {
      data['FitnessCenterSocialLinks'] = fitnessCenterSocialLinks!.map((v) => v.toJson()).toList();
    }
    data['FitnessCenterVideo'] = fitnessCenterVideo;
    return data;
  }
}

class TodayGymOpenStatus {
  String? todayCloseTime;
  String? todayDay;
  String? isOpen;
  String? todayOpenTime;

  TodayGymOpenStatus({this.todayCloseTime, this.todayDay, this.isOpen, this.todayOpenTime});

  TodayGymOpenStatus.fromJson(Map<String, dynamic> json) {
    todayCloseTime = json['TodayCloseTime'];
    todayDay = json['TodayDay'];
    isOpen = json['IsOpen'];
    todayOpenTime = json['TodayOpenTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TodayCloseTime'] = todayCloseTime;
    data['TodayDay'] = todayDay;
    data['IsOpen'] = isOpen;
    data['TodayOpenTime'] = todayOpenTime;
    return data;
  }
}

class FitnessCenterTimmings {
  String? workingDays;
  String? sessionAllowedGender3;
  String? sessionAllowedGender2;
  String? isOpen;
  String? sessionSlotTo1;
  String? sessionSlotFrom1;
  String? sessionAllowedGender1;
  String? sessionSlotTo3;
  String? sessionSlotFrom2;
  String? sessionSlotFrom3;
  String? sessionSlotTo2;

  FitnessCenterTimmings({this.workingDays, this.sessionAllowedGender3, this.sessionAllowedGender2, this.isOpen, this.sessionSlotTo1, this.sessionSlotFrom1, this.sessionAllowedGender1, this.sessionSlotTo3, this.sessionSlotFrom2, this.sessionSlotFrom3, this.sessionSlotTo2});

  FitnessCenterTimmings.fromJson(Map<String, dynamic> json) {
    workingDays = json['WorkingDays'];
    sessionAllowedGender3 = json['SessionAllowedGender3'];
    sessionAllowedGender2 = json['SessionAllowedGender2'];
    isOpen = json['IsOpen'];
    sessionSlotTo1 = json['SessionSlotTo1'];
    sessionSlotFrom1 = json['SessionSlotFrom1'];
    sessionAllowedGender1 = json['SessionAllowedGender1'];
    sessionSlotTo3 = json['SessionSlotTo3'];
    sessionSlotFrom2 = json['SessionSlotFrom2'];
    sessionSlotFrom3 = json['SessionSlotFrom3'];
    sessionSlotTo2 = json['SessionSlotTo2'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['WorkingDays'] = workingDays;
    data['SessionAllowedGender3'] = sessionAllowedGender3;
    data['SessionAllowedGender2'] = sessionAllowedGender2;
    data['IsOpen'] = isOpen;
    data['SessionSlotTo1'] = sessionSlotTo1;
    data['SessionSlotFrom1'] = sessionSlotFrom1;
    data['SessionAllowedGender1'] = sessionAllowedGender1;
    data['SessionSlotTo3'] = sessionSlotTo3;
    data['SessionSlotFrom2'] = sessionSlotFrom2;
    data['SessionSlotFrom3'] = sessionSlotFrom3;
    data['SessionSlotTo2'] = sessionSlotTo2;
    return data;
  }
}

class FitnessCenterOTPManager {
  String? vendorOTPTemplateId;
  String? customerAppName;
  String? trainerAppHash;
  String? baseURLSendOTP;
  String? baseURLVerifyOTP;
  String? whatsAppOTP;
  String? oTPLength;
  String? allowAbroadOTPs;
  String? firebase;
  String? customerAppHash;
  String? sMSHeaderID;
  String? baseURLReSendOTP;
  String? oTPExpiryMinutes;
  String? trainerAppName;
  String? trueCaller;
  String? vendorAPIKey;

  FitnessCenterOTPManager({this.vendorOTPTemplateId, this.customerAppName, this.trainerAppHash, this.baseURLSendOTP, this.baseURLVerifyOTP, this.whatsAppOTP, this.oTPLength, this.allowAbroadOTPs, this.firebase, this.customerAppHash, this.sMSHeaderID, this.baseURLReSendOTP, this.oTPExpiryMinutes, this.trainerAppName, this.trueCaller, this.vendorAPIKey});

  FitnessCenterOTPManager.fromJson(Map<String, dynamic> json) {
    vendorOTPTemplateId = json['VendorOTPTemplateId'];
    customerAppName = json['CustomerAppName'];
    trainerAppHash = json['TrainerAppHash'];
    baseURLSendOTP = json['BaseURLSendOTP'];
    baseURLVerifyOTP = json['BaseURLVerifyOTP'];
    whatsAppOTP = json['WhatsAppOTP'];
    oTPLength = json['OTPLength'];
    allowAbroadOTPs = json['AllowAbroadOTPs'];
    firebase = json['Firebase'];
    customerAppHash = json['CustomerAppHash'];
    sMSHeaderID = json['SMSHeaderID'];
    baseURLReSendOTP = json['BaseURLReSendOTP'];
    oTPExpiryMinutes = json['OTPExpiryMinutes'];
    trainerAppName = json['TrainerAppName'];
    trueCaller = json['TrueCaller'];
    vendorAPIKey = json['VendorAPIKey'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['VendorOTPTemplateId'] = vendorOTPTemplateId;
    data['CustomerAppName'] = customerAppName;
    data['TrainerAppHash'] = trainerAppHash;
    data['BaseURLSendOTP'] = baseURLSendOTP;
    data['BaseURLVerifyOTP'] = baseURLVerifyOTP;
    data['WhatsAppOTP'] = whatsAppOTP;
    data['OTPLength'] = oTPLength;
    data['AllowAbroadOTPs'] = allowAbroadOTPs;
    data['Firebase'] = firebase;
    data['CustomerAppHash'] = customerAppHash;
    data['SMSHeaderID'] = sMSHeaderID;
    data['BaseURLReSendOTP'] = baseURLReSendOTP;
    data['OTPExpiryMinutes'] = oTPExpiryMinutes;
    data['TrainerAppName'] = trainerAppName;
    data['TrueCaller'] = trueCaller;
    data['VendorAPIKey'] = vendorAPIKey;
    return data;
  }
}

class Offer {



Offer.fromJson(Map<String, dynamic> json);

Map<String, dynamic> toJson() {
final Map<String, dynamic> data = <String, dynamic>{};
return data;
}
}

class FitnessCenterFacilities {
String? facilityImage;
String? facilityName;

FitnessCenterFacilities({this.facilityImage, this.facilityName});

FitnessCenterFacilities.fromJson(Map<String, dynamic> json) {
facilityImage = json['FacilityImage'];
facilityName = json['FacilityName'];
}

Map<String, dynamic> toJson() {
final Map<String, dynamic> data = <String, dynamic>{};
data['FacilityImage'] = facilityImage;
data['FacilityName'] = facilityName;
return data;
}
}

class IntroSliders {
String? videoLink;
String? imageLink;

IntroSliders({this.videoLink, this.imageLink});

IntroSliders.fromJson(Map<String, dynamic> json) {
videoLink = json['VideoLink'];
imageLink = json['ImageLink'];
}

Map<String, dynamic> toJson() {
final Map<String, dynamic> data = <String, dynamic>{};
data['VideoLink'] = videoLink;
data['ImageLink'] = imageLink;
return data;
}
}

class FitnessCenterSocialLinks {
String? socialImage;
String? socialLink;
String? socialName;

FitnessCenterSocialLinks({this.socialImage, this.socialLink, this.socialName});

FitnessCenterSocialLinks.fromJson(Map<String, dynamic> json) {
socialImage = json['SocialImage'];
socialLink = json['SocialLink'];
socialName = json['SocialName'];
}

Map<String, dynamic> toJson() {
final Map<String, dynamic> data = <String, dynamic>{};
data['SocialImage'] = socialImage;
data['SocialLink'] = socialLink;
data['SocialName'] = socialName;
return data;
}
}
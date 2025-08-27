// To parse this JSON data, do
//
//     final communityProfileModel = communityProfileModelFromJson(jsonString);

import 'dart:convert';

import 'package:strong_kiddo/utils/app_extension_utils.dart';

CommunityProfileModel communityProfileModelFromJson(String str) => CommunityProfileModel.fromJson(json.decode(str));

String communityProfileModelToJson(CommunityProfileModel data) => json.encode(data.toJson());

class CommunityProfileModel {
  final String campaignPoints;
  final String vegDays;
  final String customerUserName;
  final String customerUserGender;
  final String customerWeight;
  final String totalRating;
  final String customerUserFollowingCount;
  final String customerMemberId;
  String customerUserProfilePic;
  final String customerProfileMeterMsg;
  final String customerUserCheckins;
  final String customerProfileMeterPercentage;
  final String customerUserId;
  final String customerGoal;
  final String campaignName;
  final String customerUserLevel;
  final String campaignId;
  final String customerUserFollowersCount;
  final String customerUserCoverPic;
  final String customerUserType;
  final String customerUserDOB;
  final String customerHeightInch;
  final String customerEmailId;
  final String customerPhoneNo;
  final String campaignRanks;
  final String customerHeightFeet;
  final String mutualStatus;

  CommunityProfileModel({
    this.campaignPoints = '',
    this.vegDays = '',
    this.customerUserName = '',
    this.customerUserGender = '',
    this.customerWeight = '',
    this.totalRating = '',
    this.customerUserFollowingCount = '',
    this.customerMemberId = '',
    this.customerUserProfilePic = '',
    this.customerProfileMeterMsg = '',
    this.customerUserCheckins = '',
    this.customerProfileMeterPercentage = '',
    this.customerUserId = '',
    this.customerGoal = '',
    this.campaignName = '',
    this.customerUserLevel = '',
    this.campaignId = '',
    this.customerUserFollowersCount = '',
    this.customerUserCoverPic = '',
    this.customerUserType = '',
    this.customerUserDOB = '',
    this.customerHeightInch = '',
    this.customerEmailId = '',
    this.customerPhoneNo = '',
    this.campaignRanks = '',
    this.customerHeightFeet = '',
    this.mutualStatus = '',
  });

  factory CommunityProfileModel.fromJson(Map<String, dynamic> json) {
    return CommunityProfileModel(
      campaignPoints: json['CampaignPoints'] ?? "",
      vegDays: json['VegDays'] ?? "",
      customerUserName: json['CustomerUserName'] ?? "",
      customerUserGender: json['CustomerUserGender'] ?? "",
      customerWeight: json['CustomerWeight'] ?? "",
      totalRating: json['TotalRating'] ?? "",
      customerUserFollowingCount: json['CustomerUserFollowingCount'] ?? "",
      customerMemberId: json['CustomerMemberId'] ?? "",
      customerUserProfilePic: json['CustomerUserProfilePic'] ?? "",
      customerProfileMeterMsg: json['CustomerProfileMeterMsg'] ?? "",
      customerUserCheckins: json['CustomerUserCheckins'] ?? "",
      customerProfileMeterPercentage: json['CustomerProfileMeterPercentage'] ?? "",
      customerUserId: json['CustomerUserId'] ?? "",
      customerGoal: json['CustomerGoal'] ?? "",
      campaignName: json['CampaignName'] ?? "",
      customerUserLevel: json['CustomerUserLevel'] ?? "",
      campaignId: json['CampaignId'] ?? "",
      customerUserFollowersCount: json['CustomerUserFollowersCount'] ?? "",
      customerUserCoverPic: json['CustomerUserCoverPic'] ?? "",
      customerUserType: json['CustomerUserType'] ?? "",
      customerUserDOB: json['CustomerUserDOB'] ?? "",
      customerHeightInch: json['CustomerHeightInch'] ?? "",
      customerEmailId: json['CustomerEmailId'] ?? "",
      customerPhoneNo: json['CustomerPhoneNo'] ?? "",
      campaignRanks: json['CampaignRanks'] ?? "",
      customerHeightFeet: json['CustomerHeightFeet'] ?? "",
      mutualStatus: json['MutualStatus'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CampaignPoints'] = campaignPoints;
    data['VegDays'] = vegDays;
    data['CustomerUserName'] = customerUserName;
    data['CustomerUserGender'] = customerUserGender;
    data['CustomerWeight'] = customerWeight;
    data['TotalRating'] = totalRating;
    data['CustomerUserFollowingCount'] = customerUserFollowingCount;
    data['CustomerMemberId'] = customerMemberId;
    data['CustomerUserProfilePic'] = customerUserProfilePic;
    data['CustomerProfileMeterMsg'] = customerProfileMeterMsg;
    data['CustomerUserCheckins'] = customerUserCheckins;
    data['CustomerProfileMeterPercentage'] = customerProfileMeterPercentage;
    data['CustomerUserId'] = customerUserId;
    data['CustomerGoal'] = customerGoal;
    data['CampaignName'] = campaignName;
    data['CustomerUserLevel'] = customerUserLevel;
    data['CampaignId'] = campaignId;
    data['CustomerUserFollowersCount'] = customerUserFollowersCount;
    data['CustomerUserCoverPic'] = customerUserCoverPic;
    data['CustomerUserType'] = customerUserType;
    data['CustomerUserDOB'] = customerUserDOB;
    data['CustomerHeightInch'] = customerHeightInch;
    data['CustomerEmailId'] = customerEmailId;
    data['CustomerPhoneNo'] = customerPhoneNo;
    data['CampaignRanks'] = campaignRanks;
    data['CustomerHeightFeet'] = customerHeightFeet;
    data['MutualStatus'] = mutualStatus;
    return data;
  }

  String get customerLevel {
    if (customerUserLevel.isNotEmpty) {
      return customerUserLevel;
    }
    return '-';
  }

  String get fullName {
    if (customerUserName.isNotEmpty) {
      return customerUserName.split(' ').toSet().toList().join(' ').nameCase;
    }
    return '-';
  }

  String get customerDob {
    if (customerUserDOB.isNotEmpty) {
      return customerUserDOB;
    }
    return '-';
  }

  String get emailId {
    if (customerEmailId.isNotEmpty) {
      return customerEmailId;
    }
    return '-';
  }
}

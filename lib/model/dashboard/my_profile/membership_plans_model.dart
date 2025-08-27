// To parse this JSON data, do
//
//     final membershipPlansModel = membershipPlansModelFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';

MembershipPlansModel membershipPlansModelFromJson(String str) => MembershipPlansModel.fromJson(json.decode(str));

String membershipPlansModelToJson(MembershipPlansModel data) => json.encode(data.toJson());

class MembershipPlansModel {
  String bannerImg;
  String bannerVideo;
  List<MembershipPlan> membershipPlans;
  String isPaymentEnabled;
  String paymentQrCode;
  String isHidePrice;

  MembershipPlansModel({
    required this.bannerImg,
    required this.bannerVideo,
    required this.membershipPlans,
    required this.isPaymentEnabled,
    required this.paymentQrCode,
    required this.isHidePrice,
  });

  factory MembershipPlansModel.fromJson(Map<String, dynamic> json) => MembershipPlansModel(
        bannerImg: json["BannerImg"] ?? '',
        bannerVideo: json["BannerVideo"] ?? "",
        membershipPlans: List<MembershipPlan>.from(json["MembershipPlans"].map((x) => MembershipPlan.fromJson(x))),
        isPaymentEnabled: json["IsPaymentEnabled"] ?? "",
        paymentQrCode: json["PaymentQRCode"] ?? "",
        isHidePrice: json["IsHidePrice"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "BannerImg": bannerImg,
        "BannerVideo": bannerVideo,
        "MembershipPlans": List<dynamic>.from(membershipPlans.map((x) => x.toJson())),
        "IsPaymentEnabled": isPaymentEnabled,
        "PaymentQRCode": paymentQrCode,
        "IsHidePrice": isHidePrice,
      };
}

class MembershipPlan {
  String membershipPlanId;
  String ptPlan;
  String otherText;
  String purchasePeriodEndDate;
  String pLanDescription;
  String categoryImage;
  String pgName;
  String discountPrice;
  String planPeriodLength;
  String noOfMemberships;
  String planImage;
  String fixedExpiryDate;
  String currencyUnicode;
  String gstText;
  String currencyStd;
  String guidelines;
  String shoppingList;
  String planPeriodUnits;
  String activities;
  String category;
  String dosAndDonts;
  String totalPrice;
  String purchasePeriodStartDate;
  String snackList;
  String planName;
  String planPrice;
  String planTermsConditions;
  String faQs;
  String isPaymentEnabled;
  String totalGst;
  bool couponIsValid;
  String couponDiscountPrice;
  String discountedPrice;
  String trainerId;
  String gatewayKey;
  String billPrice;
  String trainerName;
  String newBillPrice;
  String paymentStatus;
  String payablePrice;
  String couponCodeApplied;
  List<Installment> installments;
  String trainerProfilePic;
  String couponText;
  String stripePlanId;
  String stripeCustomerId;
  String batchStartTime;
  String endDate;
  String freezeStartDate;
  String batchEndTime;
  String membershipPlanName;
  String status;
  String displayPaymentStatus;
  String freezeEndDate;
  String displayStatus;
  String freezePrice;
  String freezeDaysLength;
  String freezeDaysUnits;
  String batchId;
  String subscriptionId;
  String startDate;
  String isOnGoingFreeze;
  String pendingDays;
  String onGoingFreezeDays;
  String clientNoShow;
  String clientShow;
  String backLogSupport;
  String totalPendingAmount;
  String totalPtSessions;
  String trainerPhoneNo;
  String pendingSessions;
  String lastPaidDate;
  String trainerUserId;
  String balanceDueDate;
  String totalPaidAmount;
  String lastPaidAmount;
  String termsAndConditions;

  MembershipPlan({
    required this.membershipPlanId,
    required this.ptPlan,
    required this.otherText,
    required this.purchasePeriodEndDate,
    required this.pLanDescription,
    required this.categoryImage,
    required this.pgName,
    required this.discountPrice,
    required this.planPeriodLength,
    required this.noOfMemberships,
    required this.planImage,
    required this.fixedExpiryDate,
    required this.currencyUnicode,
    required this.gstText,
    required this.currencyStd,
    required this.guidelines,
    required this.shoppingList,
    required this.planPeriodUnits,
    required this.activities,
    required this.category,
    required this.dosAndDonts,
    required this.totalPrice,
    required this.purchasePeriodStartDate,
    required this.snackList,
    required this.planName,
    required this.planPrice,
    required this.planTermsConditions,
    required this.faQs,
    required this.isPaymentEnabled,
    required this.totalGst,
    required this.couponIsValid,
    required this.couponDiscountPrice,
    required this.discountedPrice,
    required this.trainerId,
    required this.gatewayKey,
    required this.billPrice,
    required this.trainerName,
    required this.newBillPrice,
    required this.paymentStatus,
    required this.payablePrice,
    required this.couponCodeApplied,
    required this.installments,
    required this.trainerProfilePic,
    required this.couponText,
    required this.stripePlanId,
    required this.batchStartTime,
    required this.endDate,
    required this.freezeStartDate,
    required this.batchEndTime,
    required this.membershipPlanName,
    required this.status,
    required this.displayPaymentStatus,
    required this.freezeEndDate,
    required this.displayStatus,
    required this.freezePrice,
    required this.freezeDaysLength,
    required this.freezeDaysUnits,
    required this.batchId,
    required this.subscriptionId,
    required this.startDate,
    required this.isOnGoingFreeze,
    required this.pendingDays,
    required this.onGoingFreezeDays,
    required this.stripeCustomerId,
    required this.clientNoShow,
    required this.clientShow,
    required this.backLogSupport,
    required this.totalPendingAmount,
    required this.totalPtSessions,
    required this.trainerPhoneNo,
    required this.pendingSessions,
    required this.lastPaidDate,
    required this.trainerUserId,
    required this.balanceDueDate,
    required this.totalPaidAmount,
    required this.lastPaidAmount,
    required this.termsAndConditions,
  });

  factory MembershipPlan.fromJson(Map<String, dynamic> json) => MembershipPlan(
        membershipPlanId: json["MembershipPlanId"] ?? "",
        ptPlan: json["PT_Plan"] ?? "",
        otherText: json["OtherText"] ?? "",
        purchasePeriodEndDate: json["PurchasePeriodEndDate"] ?? "",
        pLanDescription: json["PLanDescription"] ?? "",
        categoryImage: json["CategoryImage"] ?? "",
        pgName: json["PGName"] ?? "",
        discountPrice: json["DiscountPrice"] ?? "",
        planPeriodLength: json["PlanPeriodLength"] ?? "",
        noOfMemberships: json["NoOfMemberships"] ?? "",
        planImage: json["PlanImage"] ?? "",
        fixedExpiryDate: json["FixedExpiryDate"] ?? "",
        currencyUnicode: json["CurrencyUnicode"] ?? "",
        gstText: json["GstText"] ?? "",
        currencyStd: json["CurrencyStd"] ?? "",
        guidelines: json["Guidelines"] ?? "",
        shoppingList: json["ShoppingList"] ?? "",
        planPeriodUnits: json["PlanPeriodUnits"] ?? "",
        activities: json["Activities"] ?? "",
        category: json["Category"] ?? "",
        dosAndDonts: json["DosAndDonts"] ?? "",
        totalPrice: json["TotalPrice"] ?? "",
        purchasePeriodStartDate: json["PurchasePeriodStartDate"] ?? "",
        snackList: json["SnackList"] ?? "",
        planName: json["PlanName"] ?? "",
        planPrice: json["PlanPrice"] ?? "",
        planTermsConditions: json["PlanTermsConditions"] ?? "",
        faQs: json["FAQs"] ?? "",
        isPaymentEnabled: json["IsPaymentEnabled"] ?? "",
        totalGst: json["TotalGST"] ?? "",
        couponIsValid: json["CouponIsValid"] == '1',
        couponDiscountPrice: json["CouponDiscountPrice"] ?? "",
        discountedPrice: json["DiscountedPrice"] ?? "",
        trainerId: json["TrainerId"] ?? "",
        gatewayKey: json["GatewayKey"] ?? "",
        billPrice: json["BillPrice"] ?? "",
        trainerName: json["TrainerName"] ?? "-",
        newBillPrice: json["NewBillPrice"] ?? "",
        paymentStatus: json["PaymentStatus"] ?? "",
        payablePrice: json["PayablePrice"] ?? "",
        couponCodeApplied: json["CouponCodeApplied"] ?? "",
        installments: json.containsKey("Installments") ? List<Installment>.from(json["Installments"].map((x) => Installment.fromJson(x))) : [],
        trainerProfilePic: json["TrainerProfilePic"] ?? "",
        couponText: json["CouponText"] ?? "",
        stripePlanId: json["StripePlanID"] ?? "",
        stripeCustomerId: json["StripeCustomerID"] ?? "",
        batchStartTime: json["BatchStartTime"] ?? "",
        endDate: json["EndDate"] ?? "",
        freezeStartDate: json["FreezeStartDate"] ?? "",
        batchEndTime: json["BatchEndTime"] ?? "",
        membershipPlanName: json["MembershipPlanName"] ?? "",
        status: json["Status"] ?? "",
        displayPaymentStatus: json["DisplayPaymentStatus"] ?? "",
        freezeEndDate: json["FreezeEndDate"] ?? "",
        displayStatus: json["DisplayStatus"] ?? "",
        freezePrice: json["FreezePrice"] ?? "",
        freezeDaysLength: json["FreezeDaysLength"] ?? "",
        freezeDaysUnits: json["FreezeDaysUnits"] ?? "",
        batchId: json["BatchId"] ?? "",
        subscriptionId: json["SubscriptionId"] ?? "",
        startDate: json["StartDate"] ?? "",
        isOnGoingFreeze: json["IsOnGoingFreeze"] ?? "",
        pendingDays: json["PendingDays"] ?? "",
        onGoingFreezeDays: json["OnGoingFreezeDays"] ?? "",
        clientNoShow: json["ClientNoShow"] ?? "",
        clientShow: json["ClientShow"] ?? "",
        backLogSupport: json["BackLogSupport"] ?? "",
        totalPendingAmount: json["TotalPendingAmount"] ?? "",
        totalPtSessions: json["TotalPTSessions"] ?? "",
        trainerPhoneNo: json["TrainerPhoneNo"] ?? "",
        pendingSessions: json["PendingSessions"] ?? "",
        lastPaidDate: json["LastPaidDate"] ?? "",
        trainerUserId: json["TrainerUserId"] ?? "",
        balanceDueDate: json["BalanceDueDate"] ?? "",
        totalPaidAmount: json["TotalPaidAmount"] ?? "",
        lastPaidAmount: json["LastPaidAmount"] ?? "",
        termsAndConditions: json["TermsAndConditions"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "MembershipPlanId": membershipPlanId,
        "PT_Plan": ptPlan,
        "OtherText": otherText,
        "PurchasePeriodEndDate": purchasePeriodEndDate,
        "PLanDescription": pLanDescription,
        "CategoryImage": categoryImage,
        "PGName": pgName,
        "DiscountPrice": discountPrice,
        "PlanPeriodLength": planPeriodLength,
        "NoOfMemberships": noOfMemberships,
        "PlanImage": planImage,
        "FixedExpiryDate": fixedExpiryDate,
        "CurrencyUnicode": currencyUnicode,
        "GstText": gstText,
        "CurrencyStd": currencyStd,
        "Guidelines": guidelines,
        "ShoppingList": shoppingList,
        "PlanPeriodUnits": planPeriodUnits,
        "Activities": activities,
        "Category": category,
        "DosAndDonts": dosAndDonts,
        "TotalPrice": totalPrice,
        "PurchasePeriodStartDate": purchasePeriodStartDate,
        "SnackList": snackList,
        "PlanName": planName,
        "PlanPrice": planPrice,
        "PlanTermsConditions": planTermsConditions,
        "FAQs": faQs,
        "IsPaymentEnabled": isPaymentEnabled,
        "TotalGST": totalGst,
        "CouponIsValid": couponIsValid,
        "CouponDiscountPrice": couponDiscountPrice,
        "DiscountedPrice": discountedPrice,
        "TrainerId": trainerId,
        "GatewayKey": gatewayKey,
        "BillPrice": billPrice,
        "TrainerName": trainerName,
        "NewBillPrice": newBillPrice,
        "PaymentStatus": paymentStatus,
        "PayablePrice": payablePrice,
        "CouponCodeApplied": couponCodeApplied,
        "Installments": List<dynamic>.from(installments.map((x) => x.toJson())),
        "TrainerProfilePic": trainerProfilePic,
        "CouponText": couponText,
        "StripePlanID": stripePlanId,
        "StripeCustomerID": stripeCustomerId,
        "BatchStartTime": batchStartTime,
        "EndDate": endDate,
        "FreezeStartDate": freezeStartDate,
        "BatchEndTime": batchEndTime,
        "MembershipPlanName": membershipPlanName,
        "Status": status,
        "DisplayPaymentStatus": displayPaymentStatus,
        "FreezeEndDate": freezeEndDate,
        "DisplayStatus": displayStatus,
        "FreezePrice": freezePrice,
        "FreezeDaysLength": freezeDaysLength,
        "FreezeDaysUnits": freezeDaysUnits,
        "BatchId": batchId,
        "SubscriptionId": subscriptionId,
        "StartDate": startDate,
        "IsOnGoingFreeze": isOnGoingFreeze,
        "PendingDays": pendingDays,
        "OnGoingFreezeDays": onGoingFreezeDays,
        "TermsAndConditions": termsAndConditions,
      };

  String get planValidity {
    return "$planPeriodUnits $planPeriodLength";
  }

  String get planPriceWithUnit {
    return "$currencyUnicode $planPrice";
  }

  String get payablePriceWithUnit {
    return "$currencyUnicode $payablePrice";
  }

  String get lastPaidAmountWithUnit {
    return "$currencyUnicode $lastPaidAmount";
  }

  String get billPriceWithUnit {
    return "$currencyUnicode $billPrice";
  }

  String get totalPriceWithUnit {
    return "$currencyUnicode ${(double.tryParse(totalPrice) ?? 0.0).toStringAsFixed(2)}";
  }

  String get discountWithUnit {
    var d = 0.0;
    if (couponDiscountPrice.toLowerCase().trim() == 'none') {
      d = 0.0;
    } else {
      d = double.tryParse(couponDiscountPrice) ?? 0.0;
    }
    return "$currencyUnicode $d";
  }

  String get formattedGSTAmount {
    var d = 0.0;
    if (totalGst.toLowerCase().trim() == 'none' || totalGst.isEmpty) {
      d = 0.0;
    } else {
      d = double.tryParse(totalGst) ?? 0.0;
    }
    return "$currencyUnicode ${d.toStringAsFixed(2)}";
  }

  Color get displayColor {
    switch (status) {
      case "AC":
        return Colors.green;
      case "EX":
        return Colors.red;
    }
    return Colors.green;
  }

  String get recordedSession {
    if (pendingSessions.isNotEmpty && totalPtSessions.isNotEmpty) {
      final t = int.tryParse(totalPtSessions) ?? 0;
      final p = int.tryParse(pendingSessions) ?? 0;
      return "${t - p}";
    }
    return "0";
  }

  String get paidAmount {
    double amt = 0.0;
    installments.forEach((e) {
      if (e.paymentStatus == "PI") {
        double d = double.tryParse(e.installmentPrice) ?? 0.0;
        amt = amt + d;
      }
    });
    return "$currencyUnicode $amt";
  }

  String get balanceAmount {
    double amt = 0.0;
    installments.forEach((e) {
      if (e.paymentStatus == "PD") {
        double d = double.tryParse(e.installmentPrice) ?? 0.0;
        amt = amt + d;
      }
    });
    return "$currencyUnicode $amt";
  }

  bool get isPaymentAllowed {
    return isPaymentEnabled == "1";
  }
}

class Installment {
  String schedulePayments;
  String transactionNo;
  String installmentPrice;
  String paymentDate;
  String subscriptionId;
  String currencyStd;
  String pgName;
  String installmentTranxId;
  String currencyUnicode;
  String paymentStatus;

  Installment({
    required this.schedulePayments,
    required this.transactionNo,
    required this.installmentPrice,
    required this.paymentDate,
    required this.subscriptionId,
    required this.currencyStd,
    required this.pgName,
    required this.installmentTranxId,
    required this.currencyUnicode,
    required this.paymentStatus,
  });

  factory Installment.fromJson(Map<String, dynamic> json) => Installment(
        schedulePayments: json["SchedulePayments"] ?? "",
        transactionNo: json["TransactionNo"] ?? "",
        installmentPrice: json["InstallmentPrice"] ?? "",
        paymentDate: json["PaymentDate"] ?? "",
        subscriptionId: json["SubscriptionId"] ?? "",
        currencyStd: json["CurrencyStd"] ?? "",
        pgName: json["PGName"] ?? "",
        installmentTranxId: json["InstallmentTranxId"] ?? "",
        currencyUnicode: json["CurrencyUnicode"] ?? "",
        paymentStatus: json["PaymentStatus"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "SchedulePayments": schedulePayments,
        "TransactionNo": transactionNo,
        "InstallmentPrice": installmentPrice,
        "PaymentDate": paymentDate,
        "SubscriptionId": subscriptionId,
        "CurrencyStd": currencyStd,
        "PGName": pgName,
        "InstallmentTranxId": installmentTranxId,
        "CurrencyUnicode": currencyUnicode,
        "PaymentStatus": paymentStatus,
      };

  (String, Color) get status {
    switch (paymentStatus) {
      case "PD":
        return ("Pending", AppColors.orangeColor);
      case "PI":
        return ("Paid", AppColors.greenColor);
    }
    return ("Paid", AppColors.greenColor);
  }
}

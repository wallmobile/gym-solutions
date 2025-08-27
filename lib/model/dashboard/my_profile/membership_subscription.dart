import 'dart:convert';

MembershipSubscription membershipSubscriptionFromJson(String str) => MembershipSubscription.fromJson(json.decode(str));

String membershipSubscriptionToJson(MembershipSubscription data) => json.encode(data.toJson());

class MembershipSubscription {
  String membershipName;
  String transactionNo;
  String receiptLink;
  String currencyStd;
  String installmentTranxId;
  String customerMail;
  String startDate;
  String currencyName;
  String phonePeSaltKey;
  String gatewayKey;
  String currencyUnicode;
  String phonePeMerchantId;
  String price;
  String sms;
  String endDate;
  String subscriptionId;
  String phonePeSaltIndex;
  String gatewayName;

  MembershipSubscription({
    required this.membershipName,
    required this.transactionNo,
    required this.receiptLink,
    required this.currencyStd,
    required this.installmentTranxId,
    required this.customerMail,
    required this.startDate,
    required this.currencyName,
    required this.phonePeSaltKey,
    required this.gatewayKey,
    required this.currencyUnicode,
    required this.phonePeMerchantId,
    required this.price,
    required this.sms,
    required this.endDate,
    required this.subscriptionId,
    required this.phonePeSaltIndex,
    required this.gatewayName,
  });

  factory MembershipSubscription.fromJson(Map<String, dynamic> json) => MembershipSubscription(
        membershipName: json["MembershipName"] ?? "",
        transactionNo: json["TransactionNo"] ?? "",
        receiptLink: json["ReceiptLink"] ?? "",
        currencyStd: json["CurrencyStd"] ?? "",
        installmentTranxId: json["InstallmentTranxId"] ?? "",
        customerMail: json["CustomerMail"] ?? "",
        startDate: json["StartDate"] ?? "",
        currencyName: json["CurrencyName"] ?? "",
        phonePeSaltKey: json["PhonePeSaltKey"] ?? "",
        gatewayKey: json["GatewayKey"] ?? "",
        currencyUnicode: json["CurrencyUnicode"] ?? "",
        phonePeMerchantId: json["PhonePeMerchantID"] ?? "",
        price: json["Price"] ?? "",
        sms: json["SMS"] ?? "",
        endDate: json["EndDate"] ?? "",
        subscriptionId: json["SubscriptionId"] ?? "",
        phonePeSaltIndex: json["PhonePeSaltIndex"] ?? "",
        gatewayName: json["GatewayName"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "MembershipName": membershipName,
        "TransactionNo": transactionNo,
        "ReceiptLink": receiptLink,
        "CurrencyStd": currencyStd,
        "InstallmentTranxId": installmentTranxId,
        "CustomerMail": customerMail,
        "StartDate": startDate,
        "CurrencyName": currencyName,
        "PhonePeSaltKey": phonePeSaltKey,
        "GatewayKey": gatewayKey,
        "CurrencyUnicode": currencyUnicode,
        "PhonePeMerchantID": phonePeMerchantId,
        "Price": price,
        "SMS": sms,
        "EndDate": endDate,
        "SubscriptionId": subscriptionId,
        "PhonePeSaltIndex": phonePeSaltIndex,
        "GatewayName": gatewayName,
      };
}

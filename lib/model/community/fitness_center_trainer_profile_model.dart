import 'dart:convert';

FitnessCenterTrainerProfileModel fitnessCenterTrainerProfileModelFromJson(String str) => FitnessCenterTrainerProfileModel.fromJson(json.decode(str));

String fitnessCenterTrainerProfileModelToJson(FitnessCenterTrainerProfileModel data) => json.encode(data.toJson());

class FitnessCenterTrainerProfileModel {
  String trainerCountry;
  String trainerState;
  String trainerAge;
  String trainerType;
  String branchName;
  String trainerExperienceUnits;
  String canBookAppointment;
  List<Trainer> trainerCerts;
  String trainerRatingsCount;
  List<Trainer> trainerAwards;
  String trainerUserId;
  String trainerPhoneNo;
  String trainerPinCode;
  String isPersonalTraining;
  String trainerProfilePic;
  String trainerId;
  String paymentLink;
  String refernceCode;
  String trainerCity;
  String trainerGender;
  String trainerStreetAddress2;
  String bankName;
  String trainerRatings;
  String certifiedImage;
  String beneficiaryName;
  String chatId;
  String showTrainerPaymentDetails;
  String trainerMotivationMsg;
  String trainerExperience;
  String personalTrainingMsg;
  String isfc;
  String trainerLandmark;
  List<FitnessCenterCategory> fitnessCenterCategory;
  String trainerName;
  String upiId;
  String trainerStreetAddress1;
  String trainerSpecialisation;
  String trainerCoverPic;
  String accountNumber;
  Offer offer;
  String showTransformations;
  String trainerEmailId;
  String isSubscribed;
  String trainertiming;

  FitnessCenterTrainerProfileModel({
    required this.trainerCountry,
    required this.trainerState,
    required this.trainerAge,
    required this.trainerType,
    required this.branchName,
    required this.trainerExperienceUnits,
    required this.canBookAppointment,
    required this.trainerCerts,
    required this.trainerRatingsCount,
    required this.trainerAwards,
    required this.trainerUserId,
    required this.trainerPhoneNo,
    required this.trainerPinCode,
    required this.isPersonalTraining,
    required this.trainerProfilePic,
    required this.trainerId,
    required this.paymentLink,
    required this.refernceCode,
    required this.trainerCity,
    required this.trainerGender,
    required this.trainerStreetAddress2,
    required this.bankName,
    required this.trainerRatings,
    required this.certifiedImage,
    required this.beneficiaryName,
    required this.chatId,
    required this.showTrainerPaymentDetails,
    required this.trainerMotivationMsg,
    required this.trainerExperience,
    required this.personalTrainingMsg,
    required this.isfc,
    required this.trainerLandmark,
    required this.fitnessCenterCategory,
    required this.trainerName,
    required this.upiId,
    required this.trainerStreetAddress1,
    required this.trainerSpecialisation,
    required this.trainerCoverPic,
    required this.accountNumber,
    required this.offer,
    required this.showTransformations,
    required this.trainerEmailId,
    required this.isSubscribed,
    required this.trainertiming,
  });

  factory FitnessCenterTrainerProfileModel.fromJson(Map<String, dynamic> json) => FitnessCenterTrainerProfileModel(
    trainerCountry: json["TrainerCountry"] ?? '',
    trainerState: json["TrainerState"] ?? '',
    trainerAge: json["TrainerAge"] ?? '',
    trainerType: json["TrainerType"] ?? '',
    branchName: json["BranchName"] ?? '',
    trainerExperienceUnits: json["TrainerExperienceUnits"] ?? '',
    canBookAppointment: json["CanBookAppointment"] ?? '',
    trainerCerts: json["TrainerCerts"] != null
        ? List<Trainer>.from(json["TrainerCerts"].map((x) => Trainer.fromJson(x)))
        : [],
    trainerRatingsCount: json["TrainerRatingsCount"] ?? '',
    trainerAwards: json["TrainerAwards"] != null
        ? List<Trainer>.from(json["TrainerAwards"].map((x) => Trainer.fromJson(x)))
        : [],
    trainerUserId: json["TrainerUserId"] ?? '',
    trainerPhoneNo: json["TrainerPhoneNo"] ?? '',
    trainerPinCode: json["TrainerPinCode"] ?? '',
    isPersonalTraining: json["IsPersonalTraining"] ?? '',
    trainerProfilePic: json["TrainerProfilePic"] ?? '',
    trainerId: json["TrainerId"] ?? '',
    paymentLink: json["PaymentLink"] ?? '',
    refernceCode: json["RefernceCode"] ?? '',
    trainerCity: json["TrainerCity"] ?? '',
    trainerGender: json["TrainerGender"] ?? '',
    trainerStreetAddress2: json["TrainerStreetAddress2"] ?? '',
    bankName: json["BankName"] ?? '',
    trainerRatings: json["TrainerRatings"] ?? '',
    certifiedImage: json["CertifiedImage"] ?? '',
    beneficiaryName: json["BeneficiaryName"] ?? '',
    chatId: json["ChatId"] ?? '',
    showTrainerPaymentDetails: json["ShowTrainerPaymentDetails"] ?? '',
    trainerMotivationMsg: json["TrainerMotivationMsg"] ?? '',
    trainerExperience: json["TrainerExperience"] ?? '',
    personalTrainingMsg: json["PersonalTrainingMsg"] ?? '',
    isfc: json["Isfc"] ?? '',
    trainerLandmark: json["TrainerLandmark"] ?? '',
    fitnessCenterCategory: json["FitnessCenterCategory"] != null
        ? List<FitnessCenterCategory>.from(json["FitnessCenterCategory"].map((x) => FitnessCenterCategory.fromJson(x)))
        : [],
    trainerName: json["TrainerName"] ?? '',
    upiId: json["UPIId"] ?? '',
    trainerStreetAddress1: json["TrainerStreetAddress1"] ?? '',
    trainerSpecialisation: json["TrainerSpecialisation"] ?? '',
    trainerCoverPic: json["TrainerCoverPic"] ?? '',
    accountNumber: json["AccountNumber"] ?? '',
    offer: json["Offer"] != null ? Offer.fromJson(json["Offer"]) : Offer(),
    showTransformations: json["ShowTransformations"] ?? '',
    trainerEmailId: json["TrainerEmailId"] ?? '',
    isSubscribed: json["IsSubscribed"] ?? '',
    trainertiming: json["Trainertiming"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "TrainerCountry": trainerCountry,
    "TrainerState": trainerState,
    "TrainerAge": trainerAge,
    "TrainerType": trainerType,
    "BranchName": branchName,
    "TrainerExperienceUnits": trainerExperienceUnits,
    "CanBookAppointment": canBookAppointment,
    "TrainerCerts": List<dynamic>.from(trainerCerts.map((x) => x.toJson())),
    "TrainerRatingsCount": trainerRatingsCount,
    "TrainerAwards": List<dynamic>.from(trainerAwards.map((x) => x.toJson())),
    "TrainerUserId": trainerUserId,
    "TrainerPhoneNo": trainerPhoneNo,
    "TrainerPinCode": trainerPinCode,
    "IsPersonalTraining": isPersonalTraining,
    "TrainerProfilePic": trainerProfilePic,
    "TrainerId": trainerId,
    "PaymentLink": paymentLink,
    "RefernceCode": refernceCode,
    "TrainerCity": trainerCity,
    "TrainerGender": trainerGender,
    "TrainerStreetAddress2": trainerStreetAddress2,
    "BankName": bankName,
    "TrainerRatings": trainerRatings,
    "CertifiedImage": certifiedImage,
    "BeneficiaryName": beneficiaryName,
    "ChatId": chatId,
    "ShowTrainerPaymentDetails": showTrainerPaymentDetails,
    "TrainerMotivationMsg": trainerMotivationMsg,
    "TrainerExperience": trainerExperience,
    "PersonalTrainingMsg": personalTrainingMsg,
    "Isfc": isfc,
    "TrainerLandmark": trainerLandmark,
    "FitnessCenterCategory": List<dynamic>.from(fitnessCenterCategory.map((x) => x.toJson())),
    "TrainerName": trainerName,
    "UPIId": upiId,
    "TrainerStreetAddress1": trainerStreetAddress1,
    "TrainerSpecialisation": trainerSpecialisation,
    "TrainerCoverPic": trainerCoverPic,
    "AccountNumber": accountNumber,
    "Offer": offer.toJson(),
    "ShowTransformations": showTransformations,
    "TrainerEmailId": trainerEmailId,
    "IsSubscribed": isSubscribed,
    "Trainertiming": trainertiming,
  };

  double get trainerRating {
    try {
      double d = 0.0;
      if(trainerRatings.isNotEmpty){
        d = double.tryParse(trainerRatings) ?? 0.0;
      }
      return d;
    }catch (_) {
     return 0.0;
    }
  }

  String  get experience {
    try {
      String s = '-';
      if(trainerExperience.isNotEmpty){
        s = "$trainerExperience $trainerExperienceUnits";
      }
      return s;
    }catch (_) {
     return '-';
    }
  }
}

class FitnessCenterCategory {
  String serviceId;
  String serviceName;

  FitnessCenterCategory({
    required this.serviceId,
    required this.serviceName,
  });

  factory FitnessCenterCategory.fromJson(Map<String, dynamic> json) => FitnessCenterCategory(
    serviceId: json["ServiceId"] ?? '',
    serviceName: json["ServiceName"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "ServiceId": serviceId,
    "ServiceName": serviceName,
  };
}

class Offer {
  Offer();

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
  );

  Map<String, dynamic> toJson() => {
  };
}

class Trainer {
  String title;
  String image;
  String id;

  Trainer({
    required this.title,
    required this.image,
    required this.id,
  });

  factory Trainer.fromJson(Map<String, dynamic> json) => Trainer(
    title: json["Title"] ?? '',
    image: json["Image"] ?? '',
    id: json["Id"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Title": title,
    "Image": image,
    "Id": id,
  };
}

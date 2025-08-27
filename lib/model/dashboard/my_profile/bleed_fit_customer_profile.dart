import 'dart:convert';

BleedFitCustomerProfile bleedFitCustomerProfileFromJson(String str) => BleedFitCustomerProfile.fromJson(json.decode(str));
String bleedFitCustomerProfileToJson(BleedFitCustomerProfile data) => json.encode(data.toJson());


class BleedFitCustomerProfile {
  String? doctorPrescritionForBP;
  String? customerLastName;
  String? customerEmail;
  String? isPTFreeTrial;
  String? isGymFreeTrial;
  String? customerWaist;
  String? customerHeight;
  String? smoking;
  String? motivationStatus;
  String? customerWeightKg;
  String? lastBodyPartWorkout;
  String? customerCoverPic;
  String? customerDaysOfWorkout;
  String? checkedInId;
  String? memberId;
  String? otherReasonPhysicalActivity;
  String? anyJointProblem;
  String? customerProfileMeterPercentage;
  String? anySurgery;
  String? customerGoal;
  String? pregnancy;
  String? nonPhysicalActivityPain;
  String? checkinTime;
  String? totalCheckins;
  String? isSessionStart;
  String? isRequestedButton;
  String? lastBodyPartWorkoutId;
  String? checkinTimeFormated;
  String? customerGender;
  String? customerProfilePic;
  String? customerFirstName;
  String? customerAge;
  String? anyDizziness;
  String? isDietAssigned;
  String? physicalActivityPain;
  String? isWorkoutAssigned;
  String? customerDaysOfWeek;
  String? customerDOB;
  String? anyMedicine;
  String? heartCondition;
  String? dietDetails;
  String? customerLevel;
  String? anyPreExisitingInjury;
  String? takingAnyDrugPrescriptions;
  String? customerUserId;
  String? customerProfileMeterMsg;
  String? isSessionAdded;
  String? clientType;
  String? alcohol;
  String? customerMobile;
  String? exerciseRoutine;

  BleedFitCustomerProfile(
      {this.doctorPrescritionForBP,
        this.customerLastName,
        this.customerEmail,
        this.isPTFreeTrial,
        this.isGymFreeTrial,
        this.customerWaist,
        this.customerHeight,
        this.smoking,
        this.motivationStatus,
        this.customerWeightKg,
        this.lastBodyPartWorkout,
        this.customerCoverPic,
        this.customerDaysOfWorkout,
        this.checkedInId,
        this.memberId,
        this.otherReasonPhysicalActivity,
        this.anyJointProblem,
        this.customerProfileMeterPercentage,
        this.anySurgery,
        this.customerGoal,
        this.pregnancy,
        this.nonPhysicalActivityPain,
        this.checkinTime,
        this.totalCheckins,
        this.isSessionStart,
        this.isRequestedButton,
        this.lastBodyPartWorkoutId,
        this.checkinTimeFormated,
        this.customerGender,
        this.customerProfilePic,
        this.customerFirstName,
        this.customerAge,
        this.anyDizziness,
        this.isDietAssigned,
        this.physicalActivityPain,
        this.isWorkoutAssigned,
        this.customerDaysOfWeek,
        this.customerDOB,
        this.anyMedicine,
        this.heartCondition,
        this.dietDetails,
        this.customerLevel,
        this.anyPreExisitingInjury,
        this.takingAnyDrugPrescriptions,
        this.customerUserId,
        this.customerProfileMeterMsg,
        this.isSessionAdded,
        this.clientType,
        this.alcohol,
        this.customerMobile,
        this.exerciseRoutine});

  BleedFitCustomerProfile.fromJson(Map<String, dynamic> json) {
    doctorPrescritionForBP = json['DoctorPrescritionForBP'];
    customerLastName = json['CustomerLastName'];
    customerEmail = json['CustomerEmail'];
    isPTFreeTrial = json['IsPTFreeTrial'];
    isGymFreeTrial = json['IsGymFreeTrial'];
    customerWaist = json['CustomerWaist'];
    customerHeight = json['CustomerHeight'];
    smoking = json['Smoking'];
    motivationStatus = json['MotivationStatus'];
    customerWeightKg = json['CustomerWeightKg'];
    lastBodyPartWorkout = json['LastBodyPartWorkout'];
    customerCoverPic = json['CustomerCoverPic'];
    customerDaysOfWorkout = json['CustomerDaysOfWorkout'];
    checkedInId = json['CheckedInId'];
    memberId = json['MemberId'];
    otherReasonPhysicalActivity = json['OtherReasonPhysicalActivity'];
    anyJointProblem = json['AnyJointProblem'];
    customerProfileMeterPercentage = json['CustomerProfileMeterPercentage'];
    anySurgery = json['AnySurgery'];
    customerGoal = json['CustomerGoal'];
    pregnancy = json['Pregnancy'];
    nonPhysicalActivityPain = json['NonPhysicalActivityPain'];
    checkinTime = json['CheckinTime'];
    totalCheckins = json['TotalCheckins'];
    isSessionStart = json['is_session_start'];
    isRequestedButton = json['IsRequestedButton'];
    lastBodyPartWorkoutId = json['LastBodyPartWorkoutId'];
    checkinTimeFormated = json['CheckinTimeFormated'];
    customerGender = json['CustomerGender'];
    customerProfilePic = json['CustomerProfilePic'];
    customerFirstName = json['CustomerFirstName'];
    customerAge = json['CustomerAge'];
    anyDizziness = json['AnyDizziness'];
    isDietAssigned = json['isDietAssigned'];
    physicalActivityPain = json['PhysicalActivityPain'];
    isWorkoutAssigned = json['isWorkoutAssigned'];
    customerDaysOfWeek = json['CustomerDaysOfWeek'];
    customerDOB = json['CustomerDOB'];
    anyMedicine = json['AnyMedicine'];
    heartCondition = json['HeartCondition'];
    dietDetails = json['DietDetails'];
    customerLevel = json['CustomerLevel'];
    anyPreExisitingInjury = json['AnyPreExisitingInjury'];
    takingAnyDrugPrescriptions = json['TakingAnyDrugPrescriptions'];
    customerUserId = json['CustomerUserId'];
    customerProfileMeterMsg = json['CustomerProfileMeterMsg'];
    isSessionAdded = json['isSessionAdded'];
    clientType = json['ClientType'];
    alcohol = json['Alcohol'];
    customerMobile = json['CustomerMobile'];
    exerciseRoutine = json['ExerciseRoutine'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DoctorPrescritionForBP'] = doctorPrescritionForBP;
    data['CustomerLastName'] = customerLastName;
    data['CustomerEmail'] = customerEmail;
    data['IsPTFreeTrial'] = isPTFreeTrial;
    data['IsGymFreeTrial'] = isGymFreeTrial;
    data['CustomerWaist'] = customerWaist;
    data['CustomerHeight'] = customerHeight;
    data['Smoking'] = smoking;
    data['MotivationStatus'] = motivationStatus;
    data['CustomerWeightKg'] = customerWeightKg;
    data['LastBodyPartWorkout'] = lastBodyPartWorkout;
    data['CustomerCoverPic'] = customerCoverPic;
    data['CustomerDaysOfWorkout'] = customerDaysOfWorkout;
    data['CheckedInId'] = checkedInId;
    data['MemberId'] = memberId;
    data['OtherReasonPhysicalActivity'] = otherReasonPhysicalActivity;
    data['AnyJointProblem'] = anyJointProblem;
    data['CustomerProfileMeterPercentage'] =
        customerProfileMeterPercentage;
    data['AnySurgery'] = anySurgery;
    data['CustomerGoal'] = customerGoal;
    data['Pregnancy'] = pregnancy;
    data['NonPhysicalActivityPain'] = nonPhysicalActivityPain;
    data['CheckinTime'] = checkinTime;
    data['TotalCheckins'] = totalCheckins;
    data['is_session_start'] = isSessionStart;
    data['IsRequestedButton'] = isRequestedButton;
    data['LastBodyPartWorkoutId'] = lastBodyPartWorkoutId;
    data['CheckinTimeFormated'] = checkinTimeFormated;
    data['CustomerGender'] = customerGender;
    data['CustomerProfilePic'] = customerProfilePic;
    data['CustomerFirstName'] = customerFirstName;
    data['CustomerAge'] = customerAge;
    data['AnyDizziness'] = anyDizziness;
    data['isDietAssigned'] = isDietAssigned;
    data['PhysicalActivityPain'] = physicalActivityPain;
    data['isWorkoutAssigned'] = isWorkoutAssigned;
    data['CustomerDaysOfWeek'] = customerDaysOfWeek;
    data['CustomerDOB'] = customerDOB;
    data['AnyMedicine'] = anyMedicine;
    data['HeartCondition'] = heartCondition;
    data['DietDetails'] = dietDetails;
    data['CustomerLevel'] = customerLevel;
    data['AnyPreExisitingInjury'] = anyPreExisitingInjury;
    data['TakingAnyDrugPrescriptions'] = takingAnyDrugPrescriptions;
    data['CustomerUserId'] = customerUserId;
    data['CustomerProfileMeterMsg'] = customerProfileMeterMsg;
    data['isSessionAdded'] = isSessionAdded;
    data['ClientType'] = clientType;
    data['Alcohol'] = alcohol;
    data['CustomerMobile'] = customerMobile;
    data['ExerciseRoutine'] = exerciseRoutine;
    return data;
  }
}

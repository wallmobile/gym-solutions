// To parse this JSON data, do
//
//     final checkTrainerFeaturesModel = checkTrainerFeaturesModelFromJson(jsonString);

import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';

ClientMeasurementsModel clientMeasurementsModelFromJson(String str) => ClientMeasurementsModel.fromJson(json.decode(str));

String clientMeasurementsModelToJson(ClientMeasurementsModel data) => json.encode(data.toJson());

class ClientMeasurementsModel {
  String? totalCount;
  List<ClientMeasurements>? clientMeasurements;
  String? pageNo;

  ClientMeasurementsModel({this.totalCount, this.clientMeasurements, this.pageNo});

  ClientMeasurementsModel.fromJson(Map<String, dynamic> json) {
    totalCount = json['TotalCount'];
    if (json['ClientMeasurements'] != null) {
      clientMeasurements = <ClientMeasurements>[];
      json['ClientMeasurements'].forEach((v) {
        clientMeasurements!.add(ClientMeasurements.fromJson(v));
      });
    }
    pageNo = json['PageNo'];
  }

  ClientMeasurementsModel.withError(String errorMessage) {
    errorMessage = errorMessage;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TotalCount'] = totalCount;
    if (clientMeasurements != null) {
      data['ClientMeasurements'] = clientMeasurements!.map((v) => v.toJson()).toList();
    }
    data['PageNo'] = pageNo;
    return data;
  }
}

class ClientMeasurements {
  String? ankleRight;
  String? calves;
  String? hips;
  String? wristLeft;
  String? recordedBy;
  String? chest;
  String? excessWeight;
  String? heightFeet;
  String? bodyMetabolicAge;
  String? middleMeasurement;
  String? thighLeft;
  String? wristRight;
  String? upperAbdomen;
  String? weeklyImage;
  String? neck;
  String? muscleMass;
  String? thighs;
  String? measureUnit;
  String? bodyFat;
  String? kneeLeft;
  String? isAllowed;
  String? weightKG;
  String? bloodPressure;
  String? bMR;
  String? heightInch;
  String? bMI;
  String? knees;
  String? imageTwo;
  String? calfRight;
  String? waist;
  String? heartRate;
  String? thighRight;
  String? lowerAbdomen;
  String? upperArm;
  String? measurementId;
  String? ankleLeft;
  String? calfLeft;
  String? subCutaneousFat;
  String? cmsLoss;
  String? shoulder;
  String? forearm;
  String? recordDate;
  String? wrist;
  String? weightLoss;
  String? lowerMeasurement;
  String? visceralFat;
  String? upperMeasurement;
  String? kneeRight;
  String? midway;
  String? deviationNote;
  String? imageThree;
  String? bust;
  String? foodPPBS1;
  String? foodPPBS2;
  String? foodPPBS3;
  String? ppbs1;
  String? ppbs2;
  String? ppbs3;
  String? rbs1;
  String? rbs2;
  String? fbs;

  ClientMeasurements({
    this.ankleRight,
    this.calves,
    this.hips,
    this.wristLeft,
    this.recordedBy,
    this.chest,
    this.excessWeight,
    this.heightFeet,
    this.bodyMetabolicAge,
    this.middleMeasurement,
    this.thighLeft,
    this.wristRight,
    this.upperAbdomen,
    this.weeklyImage,
    this.neck,
    this.muscleMass,
    this.thighs,
    this.measureUnit,
    this.bodyFat,
    this.kneeLeft,
    this.isAllowed,
    this.weightKG,
    this.bloodPressure,
    this.bMR,
    this.heightInch,
    this.bMI,
    this.knees,
    this.imageTwo,
    this.calfRight,
    this.waist,
    this.heartRate,
    this.thighRight,
    this.lowerAbdomen,
    this.upperArm,
    this.measurementId,
    this.ankleLeft,
    this.calfLeft,
    this.subCutaneousFat,
    this.cmsLoss,
    this.shoulder,
    this.forearm,
    this.recordDate,
    this.wrist,
    this.weightLoss,
    this.lowerMeasurement,
    this.visceralFat,
    this.upperMeasurement,
    this.kneeRight,
    this.midway,
    this.deviationNote,
    this.imageThree,
    this.bust,
    this.foodPPBS1,
    this.foodPPBS2,
    this.foodPPBS3,
    this.ppbs1,
    this.ppbs2,
    this.ppbs3,
    this.rbs1,
    this.rbs2,
    this.fbs,
  });

  ClientMeasurements.fromJson(Map<String, dynamic> json) {
    ankleRight = json['AnkleRight'];
    calves = json['Calves'];
    hips = json['Hips'];
    wristLeft = json['WristLeft'];
    recordedBy = json['RecordedBy'];
    chest = json['Chest'];
    excessWeight = json['ExcessWeight'];
    heightFeet = json['HeightFeet'];
    bodyMetabolicAge = json['BodyMetabolicAge'];
    middleMeasurement = json['MiddleMeasurement'];
    thighLeft = json['ThighLeft'];
    wristRight = json['WristRight'];
    upperAbdomen = json['UpperAbdomen'];
    weeklyImage = json['WeeklyImage'];
    neck = json['Neck'];
    muscleMass = json['MuscleMass'];
    thighs = json['Thighs'];
    measureUnit = json['MeasureUnit'];
    bodyFat = json['BodyFat'];
    kneeLeft = json['KneeLeft'];
    isAllowed = json['IsAllowed'];
    weightKG = json['WeightKG'];
    bloodPressure = json['BloodPressure'];
    bMR = json['BMR'];
    heightInch = json['HeightInch'];
    bMI = json['BMI'];
    knees = json['Knees'];
    imageTwo = json['ImageTwo'];
    calfRight = json['CalfRight'];
    waist = json['Waist'];
    heartRate = json['HeartRate'];
    thighRight = json['ThighRight'];
    lowerAbdomen = json['LowerAbdomen'];
    upperArm = json['UpperArm'];
    measurementId = json['MeasurementId'];
    ankleLeft = json['AnkleLeft'];
    calfLeft = json['CalfLeft'];
    subCutaneousFat = json['SubCutaneousFat'];
    cmsLoss = json['CmsLoss'];
    shoulder = json['Shoulder'];
    forearm = json['Forearm'];
    recordDate = json['RecordDate'];
    wrist = json['Wrist'];
    weightLoss = json['WeightLoss'];
    lowerMeasurement = json['LowerMeasurement'];
    visceralFat = json['VisceralFat'];
    upperMeasurement = json['UpperMeasurement'];
    kneeRight = json['KneeRight'];
    midway = json['Midway'];
    deviationNote = json['DeviationNote'];
    imageThree = json['ImageThree'];
    bust = json['Bust'];
    foodPPBS1 = json['FOOD_PPBS1'];
    foodPPBS2 = json['FOOD_PPBS2'];
    foodPPBS3 = json['FOOD_PPBS3'];
    ppbs1 = json['PPBS1'];
    ppbs2 = json['PPBS2'];
    ppbs3 = json['PPBS3'];
    rbs1 = json['RBS1'];
    rbs2 = json['RBS2'];
    fbs = json['FBS'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AnkleRight'] = ankleRight;
    data['Calves'] = calves;
    data['Hips'] = hips;
    data['WristLeft'] = wristLeft;
    data['RecordedBy'] = recordedBy;
    data['Chest'] = chest;
    data['ExcessWeight'] = excessWeight;
    data['HeightFeet'] = heightFeet;
    data['BodyMetabolicAge'] = bodyMetabolicAge;
    data['MiddleMeasurement'] = middleMeasurement;
    data['ThighLeft'] = thighLeft;
    data['WristRight'] = wristRight;
    data['UpperAbdomen'] = upperAbdomen;
    data['WeeklyImage'] = weeklyImage;
    data['Neck'] = neck;
    data['MuscleMass'] = muscleMass;
    data['Thighs'] = thighs;
    data['MeasureUnit'] = measureUnit;
    data['BodyFat'] = bodyFat;
    data['KneeLeft'] = kneeLeft;
    data['IsAllowed'] = isAllowed;
    data['WeightKG'] = weightKG;
    data['BloodPressure'] = bloodPressure;
    data['BMR'] = bMR;
    data['HeightInch'] = heightInch;
    data['BMI'] = bMI;
    data['Knees'] = knees;
    data['ImageTwo'] = imageTwo;
    data['CalfRight'] = calfRight;
    data['Waist'] = waist;
    data['HeartRate'] = heartRate;
    data['ThighRight'] = thighRight;
    data['LowerAbdomen'] = lowerAbdomen;
    data['UpperArm'] = upperArm;
    data['MeasurementId'] = measurementId;
    data['AnkleLeft'] = ankleLeft;
    data['CalfLeft'] = calfLeft;
    data['SubCutaneousFat'] = subCutaneousFat;
    data['CmsLoss'] = cmsLoss;
    data['Shoulder'] = shoulder;
    data['Forearm'] = forearm;
    data['RecordDate'] = recordDate;
    data['Wrist'] = wrist;
    data['WeightLoss'] = weightLoss;
    data['LowerMeasurement'] = lowerMeasurement;
    data['VisceralFat'] = visceralFat;
    data['UpperMeasurement'] = upperMeasurement;
    data['KneeRight'] = kneeRight;
    data['Midway'] = midway;
    data['DeviationNote'] = deviationNote;
    data['ImageThree'] = imageThree;
    data['Bust'] = bust;
    data['FOOD_PPBS1'] = foodPPBS1;
    data['FOOD_PPBS2'] = foodPPBS2;
    data['FOOD_PPBS3'] = foodPPBS3;
    data['PPBS1'] = ppbs1;
    data['PPBS2'] = ppbs2;
    data['PPBS3'] = ppbs3;
    data['RBS1'] = rbs1;
    data['RBS2'] = rbs2;
    data['FBS'] = fbs;
    return data;
  }

  String get unit {
    if (measureUnit != null && measureUnit!.trim().toUpperCase() == "CM") {
      return AppString.cm;
    } else if (measureUnit != null && measureUnit!.trim().toUpperCase() == "INCHES") {
      return AppString.inWord;
    }
    return '';
  }
  String get recordDateFormatted {
    if (recordDate != null && recordDate!.trim().isNotEmpty) {
      try {
        final date = DateFormat("dd/MM/yyyy").parse(recordDate!);
        debugPrint("error ==>$date");
        return DateFormat("dd MMM yyyy").format(date);
      } on Exception catch (e) {
        debugPrint("error ==>$e");
      }

      return recordDate!;
    }
    return '-';
  }
}

import 'dart:convert';

FitnessCenter fitnessCenterFromJson(String str) => FitnessCenter.fromJson(json.decode(str));

String fitnessCenterToJson(FitnessCenter data) => json.encode(data.toJson());

class FitnessCenter {
  String fitnessLocality;
  String payload;
  String fitnessCenterLogo;
  String fcid;
  String fitnessCenterName;
  bool isSelected;

  FitnessCenter({
    required this.fitnessLocality,
    required this.payload,
    required this.fitnessCenterLogo,
    required this.fcid,
    required this.fitnessCenterName,
    this.isSelected = false,
  });

  factory FitnessCenter.fromJson(Map<String, dynamic> json) => FitnessCenter(
    fitnessLocality: json["FitnessLocality"] ?? '',
    payload: json["Payload"] ?? '',
    fitnessCenterLogo: json["FitnessCenterLogo"] ?? '',
    fcid: json["FCID"] ?? '',
    fitnessCenterName: json["FitnessCenterName"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "FitnessLocality": fitnessLocality,
    "Payload": payload,
    "FitnessCenterLogo": fitnessCenterLogo,
    "FCID": fcid,
    "FitnessCenterName": fitnessCenterName,
  };
}

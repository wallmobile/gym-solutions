class BodyFatModel {
  String? maleTitle;
  int? maleFatPercentage;
  String? maleImg;
  String? femaleTitle;
  int? femaleFatPercentage;
  String? femaleImg;
  bool isSelected = false;

  BodyFatModel({
    this.maleTitle,
    this.maleFatPercentage,
    this.maleImg,
    this.femaleTitle,
    this.femaleFatPercentage,
    this.femaleImg,
  });

  BodyFatModel.fromJson(Map<String, dynamic> json) {
    maleTitle = json['maleTitle'];
    maleFatPercentage = json['maleFatPercentage'];
    maleImg = json['maleImg'];
    femaleTitle = json['femaleTitle'];
    femaleFatPercentage = json['femaleFatPercentage'];
    femaleImg = json['femaleImg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['maleTitle'] = maleTitle;
    data['maleFatPercentage'] = maleFatPercentage;
    data['maleImg'] = maleImg;
    data['femaleTitle'] = femaleTitle;
    data['femaleFatPercentage'] = femaleFatPercentage;
    data['femaleImg'] = femaleImg;
    return data;
  }
}

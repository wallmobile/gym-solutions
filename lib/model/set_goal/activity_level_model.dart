class ActivityLevelModel {
  String? title;
  String? subTitle;
  String? value;
  double? itemValue;
  bool isSelected = false;

  ActivityLevelModel({this.title, this.subTitle, this.value, this.itemValue});

  ActivityLevelModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    subTitle = json['subTitle'];
    value = json['value'];
    itemValue = json['itemValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['subTitle'] = subTitle;
    data['value'] = value;
    data['itemValue'] = itemValue;
    return data;
  }
}

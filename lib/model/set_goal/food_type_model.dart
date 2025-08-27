class FoodTypeModel {
  String? title;
  String? value;
  bool isSelected = false;

  FoodTypeModel({this.title, this.value});

  FoodTypeModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['value'] = value;
    return data;
  }
}

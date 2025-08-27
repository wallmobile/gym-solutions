class PaceModel {
  String? title;
  double? value;
  bool isSelected = false;

  PaceModel({this.title, this.value});

  PaceModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    if (json['value'] is int) {
      value = double.parse(json['value'].toString());
    } else {
      value = json['value'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['value'] = value;
    return data;
  }
}

class GenderModel {
  String? title;
  String? value;
  String? image;
  bool isSelected = false;

  GenderModel({this.title, this.image, this.value});

  GenderModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    value = json['value'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['value'] = value;
    data['image'] = image;
    return data;
  }
}

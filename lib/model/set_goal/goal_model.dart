class GoalModel {
  String? title;
  String? value;
  bool isSelected = false;

  GoalModel({this.title, this.value});

  GoalModel.fromJson(Map<String, dynamic> json) {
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

// To parse this JSON data, do
//
//     final question = questionFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/cupertino.dart';

Question questionFromJson(String str) => Question.fromJson(json.decode(str));

String questionToJson(Question data) => json.encode(data.toJson());

class Question {
  String inputId;
  String label;
  String type;
  String isQuestionActive;
  String value;
  bool required;
  bool isValidate;
  List<Options> options;
  Options? selectedOption;
  TextEditingController controller;

  Question({
    required this.inputId,
    required this.label,
    required this.type,
    required this.isQuestionActive,
    required this.value,
    required this.required,
    this.isValidate = false,
    required this.options,
    required this.controller,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        inputId: json["InputId"] ?? "",
        label: json["Label"] ?? "",
        type: json["Type"] ?? "",
        isQuestionActive: json["IsQuestionActive"] ?? "0",
        value: json["Value"] ?? "",
        required: json["Required"] == "1",
        options: json.containsKey('Options') ? List<Options>.from(json["Options"].map((x) => Options.fromJson(x))) : [],
        controller: TextEditingController(),
      );

  Map<String, dynamic> toJson() => {
        "InputId": inputId,
        "Label": label,
        "Type": type,
        "IsQuestionActive": isQuestionActive,
        "Value": value,
        "Required": required ? "1" : "0",
        "Options": List<dynamic>.from(options.map((x) => x)),
      };

  void setValues() {
    switch (type) {
      case 'TEXT':
        controller.text = value;
      // case 'SINGLE_SELECT':
      //   selectedOption =  Options.fromJson(jsonDecode(value));
      // case 'MULTI_SELECT':
    }
  }

  dynamic get upload {
    switch (type) {
      case 'TEXT':
        var t = {
          "InputId": inputId,
          "InputValue": controller.text,
        };
        return (t);
      case 'SINGLE_SELECT':
        return selectedOption != null ? (selectedOption!.toAnswer()) : "";
    }
    return {"empty":"empty"};
  }
}

class Options {
  String optionId;
  String optionLabel;
  String optionValue;
  bool isSelected;

  Options({
    required this.optionId,
    required this.optionLabel,
    required this.optionValue,
    this.isSelected = false,
  });

  factory Options.fromJson(Map<String, dynamic> json) => Options(
    optionId: json["OptionId"],
    optionLabel: json["OptionLabel"],
    optionValue: json["OptionValue"],
  );

  Map<String, dynamic> toJson() => {
    "OptionId": optionId,
    "OptionLabel": optionLabel,
    "OptionValue": optionValue,
  };

  Map<String, dynamic> toAnswer() => {
    "InputId": optionId,
    "InputValue": optionValue,
  };
}

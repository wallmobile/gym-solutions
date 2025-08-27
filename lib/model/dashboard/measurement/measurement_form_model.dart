import 'dart:convert';

MeasurementFormModel measurementFormModelFromJson(String str) => MeasurementFormModel.fromJson(json.decode(str));
String measurementFormModelToJson(MeasurementFormModel data) => json.encode(data.toJson());

class MeasurementFormModel {
  List<MeasurementForm>? measurementForm;

  MeasurementFormModel({this.measurementForm});

  MeasurementFormModel.fromJson(Map<String, dynamic> json) {
    if (json['MeasurementForm'] != null) {
      measurementForm = <MeasurementForm>[];
      json['MeasurementForm'].forEach((v) {
        measurementForm!.add(MeasurementForm.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (measurementForm != null) {
      data['MeasurementForm'] =
          measurementForm!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MeasurementForm {
  String? aPIParamName;
  String? inputType;
  int? fieldId;
  String? fieldName;
  String? isAdditionalInfo;
  int? order;

  MeasurementForm(
      {this.aPIParamName,
        this.inputType,
        this.fieldId,
        this.fieldName,
        this.isAdditionalInfo,
        this.order});

  MeasurementForm.fromJson(Map<String, dynamic> json) {
    aPIParamName = json['APIParamName'];
    inputType = json['InputType'];
    fieldId = json['FieldId'];
    fieldName = json['FieldName'];
    isAdditionalInfo = json['IsAdditionalInfo'];
    order = json['Order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['APIParamName'] = aPIParamName;
    data['InputType'] = inputType;
    data['FieldId'] = fieldId;
    data['FieldName'] = fieldName;
    data['IsAdditionalInfo'] = isAdditionalInfo;
    data['Order'] = order;
    return data;
  }
}

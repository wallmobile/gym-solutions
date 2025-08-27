import 'dart:convert';

NewWorkoutPlan newWorkoutPlanFromJson(String str) => NewWorkoutPlan.fromJson(json.decode(str));

String newWorkoutPlanToJson(NewWorkoutPlan data) => json.encode(data.toJson());

class NewWorkoutPlan {
  String checkinTime;
  String planName;
  String checkinTimeFormated;
  String canNotify;
  String pdfUrl;
  String notes;
  String createdBy;
  List<CustomerWorkoutDatum> customerWorkoutData;
  String assignedDate;

  NewWorkoutPlan({
    required this.checkinTime,
    required this.planName,
    required this.checkinTimeFormated,
    required this.canNotify,
    required this.pdfUrl,
    required this.notes,
    required this.createdBy,
    required this.customerWorkoutData,
    required this.assignedDate,
  });

  factory NewWorkoutPlan.fromJson(Map<String, dynamic> json) => NewWorkoutPlan(
        checkinTime: json["CheckinTime"] ?? '',
        planName: json["PlanName"] ?? '',
        checkinTimeFormated: json["CheckinTimeFormated"] ?? '',
        canNotify: json["CanNotify "] ?? '',
        pdfUrl: json["PDFUrl"] ?? '',
        notes: json["Notes"] ?? '',
        createdBy: json["CreatedBy"] ?? '',
        customerWorkoutData: json["CustomerWorkoutData"] == null ? [] : List<CustomerWorkoutDatum>.from(json["CustomerWorkoutData"].map((x) => CustomerWorkoutDatum.fromJson(x))),
        assignedDate: json["AssignedDate"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "CheckinTime": checkinTime,
        "PlanName": planName,
        "CheckinTimeFormated": checkinTimeFormated,
        "CanNotify ": canNotify,
        "PDFUrl": pdfUrl,
        "Notes": notes,
        "CreatedBy": createdBy,
        "CustomerWorkoutData": List<dynamic>.from(customerWorkoutData.map((x) => x.toJson())),
        "AssignedDate": assignedDate,
      };
}

class CustomerWorkoutDatum {
  String dayNotes;
  String dayOfWeek;
  String daysCount;
  String dayOfWeekValue;
  String customerWorkoutNames;
  bool isSelected;

  CustomerWorkoutDatum({
    required this.dayNotes,
    required this.dayOfWeek,
    required this.daysCount,
    required this.dayOfWeekValue,
    required this.customerWorkoutNames,
    this.isSelected = false,
  });

  factory CustomerWorkoutDatum.fromJson(Map<String, dynamic> json) => CustomerWorkoutDatum(
        dayNotes: json["DayNotes"] ?? '',
        dayOfWeek: json["DayOfWeek"] ?? '',
        daysCount: json["DaysCount"] ?? '',
        dayOfWeekValue: json["DayOfWeekValue"] ?? '',
        customerWorkoutNames: json["CustomerWorkoutNames"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "DayNotes": dayNotes,
        "DayOfWeek": dayOfWeek,
        "DaysCount": daysCount,
        "DayOfWeekValue": dayOfWeekValue,
        "CustomerWorkoutNames": customerWorkoutNames,
      };
}

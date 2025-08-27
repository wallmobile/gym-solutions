// To parse this JSON data, do
//
//     final programsModel = programsModelFromJson(jsonString);

import 'dart:convert';

ProgramsModel programsModelFromJson(String str) => ProgramsModel.fromJson(json.decode(str));

String programsModelToJson(ProgramsModel data) => json.encode(data.toJson());

class ProgramsModel {
  List<Program>? program;

  ProgramsModel({
    this.program,
  });

  factory ProgramsModel.fromJson(Map<String, dynamic> json) => ProgramsModel(
    program: json["Program"] == null ? [] : List<Program>.from(json["Program"]!.map((x) => Program.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Program": program == null ? [] : List<dynamic>.from(program!.map((x) => x.toJson())),
  };
}

class Program {
  String? programName;
  String? endTimeStamp;
  String? programEndTime;
  String? startTimeStamp;
  String? isProgramActive;
  String? programType;
  String? programId;
  String? meetingLink;
  String? programStartTime;

  Program({
    this.programName,
    this.endTimeStamp,
    this.programEndTime,
    this.startTimeStamp,
    this.isProgramActive,
    this.programType,
    this.programId,
    this.meetingLink,
    this.programStartTime,
  });

  factory Program.fromJson(Map<String, dynamic> json) => Program(
    programName: json["ProgramName"],
    endTimeStamp: json["EndTimeStamp"],
    programEndTime: json["ProgramEndTime"],
    startTimeStamp: json["StartTimeStamp"],
    isProgramActive: json["IsProgramActive"],
    programType: json["ProgramType"],
    programId: json["ProgramId"],
    meetingLink: json["MeetingLink"],
    programStartTime: json["ProgramStartTime"],
  );

  Map<String, dynamic> toJson() => {
    "ProgramName": programName,
    "EndTimeStamp": endTimeStamp,
    "ProgramEndTime": programEndTime,
    "StartTimeStamp": startTimeStamp,
    "IsProgramActive": isProgramActive,
    "ProgramType": programType,
    "ProgramId": programId,
    "MeetingLink": meetingLink,
    "ProgramStartTime": programStartTime,
  };
}

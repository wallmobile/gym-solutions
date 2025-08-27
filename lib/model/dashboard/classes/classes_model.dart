// To parse this JSON data, do
//
//     final classesModel = classesModelFromJson(jsonString);

import 'dart:convert';

ClassesModel classesModelFromJson(String str) => ClassesModel.fromJson(json.decode(str));

String classesModelToJson(ClassesModel data) => json.encode(data.toJson());

class ClassesModel {
  List<ClassList>? classList;
  String? startDate;
  String? day;
  List<ClassList>? bookedClassList;
  String? year;
  List<dynamic>? incDateList;
  String? currentDay;
  List<dynamic>? pendingSession;
  String? month;

  ClassesModel({
    this.classList,
    this.startDate,
    this.day,
    this.bookedClassList,
    this.year,
    this.incDateList,
    this.currentDay,
    this.pendingSession,
    this.month,
  });

  factory ClassesModel.fromJson(Map<String, dynamic> json) => ClassesModel(
    classList: json["ClassList"] == null ? [] : List<ClassList>.from(json["ClassList"]!.map((x) => ClassList.fromJson(x))),
    startDate: json["start_date"],
    day: json["day"],
    bookedClassList: json["BookedClassList"] == null ? [] : List<ClassList>.from(json["BookedClassList"]!.map((x) => ClassList.fromJson(x))),
    year: json["year"],
    incDateList: json["inc_date_list"] == null ? [] : List<dynamic>.from(json["inc_date_list"]!.map((x) => x)),
    currentDay: json["current_day"],
    pendingSession: json["PendingSession"] == null ? [] : List<dynamic>.from(json["PendingSession"]!.map((x) => x)),
    month: json["month"],
  );

  Map<String, dynamic> toJson() => {
    "ClassList": classList == null ? [] : List<dynamic>.from(classList!.map((x) => x.toJson())),
    "start_date": startDate,
    "day": day,
    "BookedClassList": bookedClassList == null ? [] : List<dynamic>.from(bookedClassList!.map((x) => x.toJson())),
    "year": year,
    "inc_date_list": incDateList == null ? [] : List<dynamic>.from(incDateList!.map((x) => x)),
    "current_day": currentDay,
    "PendingSession": pendingSession == null ? [] : List<dynamic>.from(pendingSession!.map((x) => x)),
    "month": month,
  };
}

class ClassList {
  String? isCanceled;
  String? classSessionType;
  String? isBooked;
  String? startTime;
  String? showCancel;
  String? membershipImage;
  String? classImage;
  String? subscriptionMembershipId;
  String? description;
  String? canBook;
  String? className;
  String? usePendingSession;
  String? membershipName;
  String? rawStartTime;
  String? classId;
  String? requestStatus;
  String? subscriptionId;
  String? membershipId;
  String? subscriptionMembershipName;
  String? isRequested;
  String? isAttended;
  String? showBook;
  String? totalCapacity;
  List<Trainer>? trainer;
  String? showCancelAttended;
  String? showAttended;
  String? endTime;
  String? totalEnrolled;
  String? classLimiter;

  ClassList({
    this.isCanceled,
    this.classSessionType,
    this.isBooked,
    this.startTime,
    this.showCancel,
    this.membershipImage,
    this.classImage,
    this.subscriptionMembershipId,
    this.description,
    this.canBook,
    this.className,
    this.usePendingSession,
    this.membershipName,
    this.rawStartTime,
    this.classId,
    this.requestStatus,
    this.subscriptionId,
    this.membershipId,
    this.subscriptionMembershipName,
    this.isRequested,
    this.isAttended,
    this.showBook,
    this.totalCapacity,
    this.trainer,
    this.showCancelAttended,
    this.showAttended,
    this.endTime,
    this.totalEnrolled,
    this.classLimiter,
  });

  factory ClassList.fromJson(Map<String, dynamic> json) => ClassList(
    isCanceled: json["IsCanceled"],
    classSessionType: json["ClassSessionType"],
    isBooked: json["IsBooked"],
    startTime: json["StartTime"],
    showCancel: json["ShowCancel"],
    membershipImage: json["MembershipImage"],
    classImage: json["ClassImage"],
    subscriptionMembershipId: json["SubscriptionMembershipId"],
    description: json["Description"],
    canBook: json["CanBook"],
    className: json["ClassName"],
    usePendingSession: json["UsePendingSession"],
    membershipName: json["MembershipName"],
    rawStartTime: json["Raw_StartTime"],
    classId: json["ClassId"],
    requestStatus: json["RequestStatus"],
    subscriptionId: json["SubscriptionId"],
    membershipId: json["MembershipId"],
    subscriptionMembershipName: json["SubscriptionMembershipName"],
    isRequested: json["isRequested"],
    isAttended: json["isAttended"],
    showBook: json["ShowBook"],
    totalCapacity: json["TotalCapacity"],
    trainer: json["Trainer"] == null ? [] : List<Trainer>.from(json["Trainer"]!.map((x) => Trainer.fromJson(x))),
    showCancelAttended: json["ShowCancelAttended"],
    showAttended: json["ShowAttended"],
    endTime: json["EndTime"],
    totalEnrolled: json["TotalEnrolled"],
    classLimiter: json["ClassLimiter"],
  );

  Map<String, dynamic> toJson() => {
    "IsCanceled": isCanceled,
    "ClassSessionType": classSessionType,
    "IsBooked": isBooked,
    "StartTime": startTime,
    "ShowCancel": showCancel,
    "MembershipImage": membershipImage,
    "ClassImage": classImage,
    "SubscriptionMembershipId": subscriptionMembershipId,
    "Description": description,
    "CanBook": canBook,
    "ClassName": className,
    "UsePendingSession": usePendingSession,
    "MembershipName": membershipName,
    "Raw_StartTime": rawStartTime,
    "ClassId": classId,
    "RequestStatus": requestStatus,
    "SubscriptionId": subscriptionId,
    "MembershipId": membershipId,
    "SubscriptionMembershipName": subscriptionMembershipName,
    "isRequested": isRequested,
    "isAttended": isAttended,
    "ShowBook": showBook,
    "TotalCapacity": totalCapacity,
    "Trainer": trainer == null ? [] : List<dynamic>.from(trainer!.map((x) => x.toJson())),
    "ShowCancelAttended": showCancelAttended,
    "ShowAttended": showAttended,
    "EndTime": endTime,
    "TotalEnrolled": totalEnrolled,
    "ClassLimiter": classLimiter,
  };

  int get available {
    double total = double.tryParse(totalCapacity ?? "0.0") ?? 0.0;
    double enrolled = double.tryParse(totalEnrolled ?? "0.0") ?? 0.0;
    return (total - enrolled).clamp(0, double.infinity).toInt();
  }
}

class Trainer {
  String? trainerName;
  String? trainerId;
  String? trainerUserId;
  String? trainerProfilePic;

  Trainer({
    this.trainerName,
    this.trainerId,
    this.trainerUserId,
    this.trainerProfilePic,
  });

  factory Trainer.fromJson(Map<String, dynamic> json) => Trainer(
    trainerName: json["TrainerName"],
    trainerId: json["TrainerId"],
    trainerUserId: json["TrainerUserId"],
    trainerProfilePic: json["TrainerProfilePic"],
  );

  Map<String, dynamic> toJson() => {
    "TrainerName": trainerName,
    "TrainerId": trainerId,
    "TrainerUserId": trainerUserId,
    "TrainerProfilePic": trainerProfilePic,
  };
}

//
// import 'dart:convert';
//
// ClassesModel classesModelFromJson(String str) => ClassesModel.fromJson(json.decode(str));
//
// String classesModelToJson(ClassesModel data) => json.encode(data.toJson());
//
// class ClassesModel {
//   // List<Null>? bookedClassList;
//   List<ClassList>? classList;
//   // List<Null>? pendingSession;
//   String? month;
//   // List<Null>? incDateList;
//   String? year;
//   String? currentDay;
//   String? day;
//   String? startDate;
//
//   ClassesModel(
//       {
//         // this.bookedClassList,
//         this.classList,
//         // this.pendingSession,
//         this.month,
//         // this.incDateList,
//         this.year,
//         this.currentDay,
//         this.day,
//         this.startDate});
//
//   ClassesModel.fromJson(Map<String, dynamic> json) {
//     // if (json['BookedClassList'] != null) {
//     //   bookedClassList = <Null>[];
//     //   json['BookedClassList'].forEach((v) {
//     //     bookedClassList!.add(new Null.fromJson(v));
//     //   });
//     // }
//     if (json['ClassList'] != null) {
//       classList = <ClassList>[];
//       json['ClassList'].forEach((v) {
//         classList!.add(new ClassList.fromJson(v));
//       });
//     }
//     // if (json['PendingSession'] != null) {
//     //   pendingSession = <Null>[];
//     //   json['PendingSession'].forEach((v) {
//     //     pendingSession!.add(new Null.fromJson(v));
//     //   });
//     // }
//     month = json['month'];
//     // if (json['inc_date_list'] != null) {
//     //   incDateList = <Null>[];
//     //   json['inc_date_list'].forEach((v) {
//     //     incDateList!.add(new Null.fromJson(v));
//     //   });
//     // }
//     year = json['year'];
//     currentDay = json['current_day'];
//     day = json['day'];
//     startDate = json['start_date'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     // if (this.bookedClassList != null) {
//     //   data['BookedClassList'] =
//     //       this.bookedClassList!.map((v) => v.toJson()).toList();
//     // }
//     if (this.classList != null) {
//       data['ClassList'] = this.classList!.map((v) => v.toJson()).toList();
//     }
//     // if (this.pendingSession != null) {
//     //   data['PendingSession'] =
//     //       this.pendingSession!.map((v) => v.toJson()).toList();
//     // }
//     data['month'] = this.month;
//     // if (this.incDateList != null) {
//     //   data['inc_date_list'] = this.incDateList!.map((v) => v.toJson()).toList();
//     // }
//     data['year'] = this.year;
//     data['current_day'] = this.currentDay;
//     data['day'] = this.day;
//     data['start_date'] = this.startDate;
//     return data;
//   }
// }
//
// class ClassList {
//   String? rawStartTime;
//   String? showAttended;
//   String? isAttended;
//   String? classId;
//   String? classLimiter;
//   String? canBook;
//   String? classImage;
//   String? membershipName;
//   List<Trainer>? trainer;
//   String? totalEnrolled;
//   String? showBook;
//   String? subscriptionMembershipName;
//   String? showCancelAttended;
//   String? classSessionType;
//   String? showCancel;
//   String? membershipImage;
//   String? usePendingSession;
//   String? startTime;
//   String? endTime;
//   String? isBooked;
//   String? membershipId;
//   String? className;
//   String? description;
//   String? subscriptionMembershipId;
//   String? subscriptionId;
//   String? isCanceled;
//   String? totalCapacity;
//
//   ClassList(
//       {this.rawStartTime,
//         this.showAttended,
//         this.isAttended,
//         this.classId,
//         this.classLimiter,
//         this.canBook,
//         this.classImage,
//         this.membershipName,
//         this.trainer,
//         this.totalEnrolled,
//         this.showBook,
//         this.subscriptionMembershipName,
//         this.showCancelAttended,
//         this.classSessionType,
//         this.showCancel,
//         this.membershipImage,
//         this.usePendingSession,
//         this.startTime,
//         this.endTime,
//         this.isBooked,
//         this.membershipId,
//         this.className,
//         this.description,
//         this.subscriptionMembershipId,
//         this.subscriptionId,
//         this.isCanceled,
//         this.totalCapacity});
//
//   ClassList.fromJson(Map<String, dynamic> json) {
//     rawStartTime = json['Raw_StartTime'];
//     showAttended = json['ShowAttended'];
//     isAttended = json['isAttended'];
//     classId = json['ClassId'];
//     classLimiter = json['ClassLimiter'];
//     canBook = json['CanBook'];
//     classImage = json['ClassImage'];
//     membershipName = json['MembershipName'];
//     if (json['Trainer'] != null) {
//       trainer = <Trainer>[];
//       json['Trainer'].forEach((v) {
//         trainer!.add(new Trainer.fromJson(v));
//       });
//     }
//     totalEnrolled = json['TotalEnrolled'];
//     showBook = json['ShowBook'];
//     subscriptionMembershipName = json['SubscriptionMembershipName'];
//     showCancelAttended = json['ShowCancelAttended'];
//     classSessionType = json['ClassSessionType'];
//     showCancel = json['ShowCancel'];
//     membershipImage = json['MembershipImage'];
//     usePendingSession = json['UsePendingSession'];
//     startTime = json['StartTime'];
//     endTime = json['EndTime'];
//     isBooked = json['IsBooked'];
//     membershipId = json['MembershipId'];
//     className = json['ClassName'];
//     description = json['Description'];
//     subscriptionMembershipId = json['SubscriptionMembershipId'];
//     subscriptionId = json['SubscriptionId'];
//     isCanceled = json['IsCanceled'];
//     totalCapacity = json['TotalCapacity'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Raw_StartTime'] = this.rawStartTime;
//     data['ShowAttended'] = this.showAttended;
//     data['isAttended'] = this.isAttended;
//     data['ClassId'] = this.classId;
//     data['ClassLimiter'] = this.classLimiter;
//     data['CanBook'] = this.canBook;
//     data['ClassImage'] = this.classImage;
//     data['MembershipName'] = this.membershipName;
//     if (this.trainer != null) {
//       data['Trainer'] = this.trainer!.map((v) => v.toJson()).toList();
//     }
//     data['TotalEnrolled'] = this.totalEnrolled;
//     data['ShowBook'] = this.showBook;
//     data['SubscriptionMembershipName'] = this.subscriptionMembershipName;
//     data['ShowCancelAttended'] = this.showCancelAttended;
//     data['ClassSessionType'] = this.classSessionType;
//     data['ShowCancel'] = this.showCancel;
//     data['MembershipImage'] = this.membershipImage;
//     data['UsePendingSession'] = this.usePendingSession;
//     data['StartTime'] = this.startTime;
//     data['EndTime'] = this.endTime;
//     data['IsBooked'] = this.isBooked;
//     data['MembershipId'] = this.membershipId;
//     data['ClassName'] = this.className;
//     data['Description'] = this.description;
//     data['SubscriptionMembershipId'] = this.subscriptionMembershipId;
//     data['SubscriptionId'] = this.subscriptionId;
//     data['IsCanceled'] = this.isCanceled;
//     data['TotalCapacity'] = this.totalCapacity;
//     return data;
//   }
// }
//
// class Trainer {
//   String? trainerUserId;
//   String? trainerName;
//   String? trainerProfilePic;
//   String? trainerId;
//
//   Trainer(
//       {this.trainerUserId,
//         this.trainerName,
//         this.trainerProfilePic,
//         this.trainerId});
//
//   Trainer.fromJson(Map<String, dynamic> json) {
//     trainerUserId = json['TrainerUserId'];
//     trainerName = json['TrainerName'];
//     trainerProfilePic = json['TrainerProfilePic'];
//     trainerId = json['TrainerId'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['TrainerUserId'] = this.trainerUserId;
//     data['TrainerName'] = this.trainerName;
//     data['TrainerProfilePic'] = this.trainerProfilePic;
//     data['TrainerId'] = this.trainerId;
//     return data;
//   }
// }
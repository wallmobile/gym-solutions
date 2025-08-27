import 'dart:convert';

ClientDiaryModel clientDiaryModelFromJson(String str) => ClientDiaryModel.fromJson(json.decode(str));
String clientDiaryModelToJson(ClientDiaryModel data) => json.encode(data.toJson());


class ClientDiaryModel {
  String? totalCount;
  List<Diary>? diary;
  String errorMessage = '';

  ClientDiaryModel({this.totalCount, this.diary});

  ClientDiaryModel.fromJson(Map<String, dynamic> json) {
    totalCount = json['TotalCount'];
    if (json['Diary'] != null) {
      diary = <Diary>[];
      json['Diary'].forEach((v) {
        diary!.add(Diary.fromJson(v));
      });
    }
  }

  ClientDiaryModel.withError(String errorMessage)
  {
    errorMessage = errorMessage;
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TotalCount'] = totalCount;
    if (diary != null) {
      data['Diary'] = diary!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Diary {
  String? foodAllowedOrNot;
  String? miscellaneousNotes;
  String? videoLink;
  String? pDFLink;
  List<Notes>? notes;
  String? type;
  String? imageLink;
  String? date;
  String? checkInId;
  String? medicalReport;
  String? diaryId;
  String? name;
  String? dietActivityRecall;
  String? signSymtoms;

  Diary(
      {this.foodAllowedOrNot,
        this.miscellaneousNotes,
        this.videoLink,
        this.pDFLink,
        this.notes,
        this.type,
        this.imageLink,
        this.date,
        this.checkInId,
        this.medicalReport,
        this.diaryId,
        this.name,
        this.dietActivityRecall,
        this.signSymtoms});

  Diary.fromJson(Map<String, dynamic> json) {
    foodAllowedOrNot = json['FoodAllowedOrNot'];
    miscellaneousNotes = json['MiscellaneousNotes'];
    videoLink = json['VideoLink'];
    if (json['Notes'] != null) {
      notes = <Notes>[];
      json['Notes'].forEach((v) {
        notes!.add(Notes.fromJson(v));
      });
    }
    type = json['Type'];
    imageLink = json['ImageLink'];
    pDFLink = json['PDFLink'];
    date = json['Date'];
    checkInId = json['CheckInId'];
    medicalReport = json['MedicalReport'];
    diaryId = json['DiaryId'];
    name = json['Name'];
    dietActivityRecall = json['DietActivityRecall'];
    signSymtoms = json['SignSymtoms'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FoodAllowedOrNot'] = foodAllowedOrNot;
    data['MiscellaneousNotes'] = miscellaneousNotes;
    data['VideoLink'] = videoLink;
    if (notes != null) {
      data['Notes'] = notes!.map((v) => v.toJson()).toList();
    }
    data['Type'] = type;
    data['ImageLink'] = imageLink;
    data['PDFLink'] = pDFLink;
    data['Date'] = date;
    data['CheckInId'] = checkInId;
    data['MedicalReport'] = medicalReport;
    data['DiaryId'] = diaryId;
    data['Name'] = name;
    data['DietActivityRecall'] = dietActivityRecall;
    data['SignSymtoms'] = signSymtoms;
    return data;
  }
}

class Notes {
  String? userType;
  String? note;
  String? userProfielPic;
  String? userName;
  String? userId;

  Notes(
      {this.userType,
        this.note,
        this.userProfielPic,
        this.userName,
        this.userId});

  Notes.fromJson(Map<String, dynamic> json) {
    userType = json['UserType'];
    note = json['Note'];
    userProfielPic = json['UserProfielPic'];
    userName = json['UserName'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserType'] = userType;
    data['Note'] = note;
    data['UserProfielPic'] = userProfielPic;
    data['UserName'] = userName;
    data['UserId'] = userId;
    return data;
  }
}

// To parse this JSON data, do
//
//     final customerTestimonialModel = customerTestimonialModelFromJson(jsonString);

import 'dart:convert';

CustomerTestimonialModel customerTestimonialModelFromJson(String str) => CustomerTestimonialModel.fromJson(json.decode(str));

String customerTestimonialModelToJson(CustomerTestimonialModel data) => json.encode(data.toJson());

class CustomerTestimonialModel {
  List<ClientTestimonial>? clientTestimonial;

  CustomerTestimonialModel({
    this.clientTestimonial,
  });

  factory CustomerTestimonialModel.fromJson(Map<String, dynamic> json) => CustomerTestimonialModel(
    clientTestimonial: json["ClientTestimonial"] == null ? [] : List<ClientTestimonial>.from(json["ClientTestimonial"]!.map((x) => ClientTestimonial.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "ClientTestimonial": clientTestimonial == null ? [] : List<dynamic>.from(clientTestimonial!.map((x) => x.toJson())),
  };
}

class ClientTestimonial {
  String? clientName;
  String? isExternalLink;
  String? subTitle;
  String? gif;
  String? trainerImage;
  String? id;
  String? appendData;
  String? tranValue;
  String? shortDescription;
  String? trainerId;
  String? link;
  String? title;
  String? tranUnit;
  String? image;
  String? webUrl;
  String? categoryId;
  String? customerUserId;

  ClientTestimonial({
    this.clientName,
    this.isExternalLink,
    this.subTitle,
    this.gif,
    this.trainerImage,
    this.id,
    this.appendData,
    this.tranValue,
    this.shortDescription,
    this.trainerId,
    this.link,
    this.title,
    this.tranUnit,
    this.image,
    this.webUrl,
    this.categoryId,
    this.customerUserId,
  });

  factory ClientTestimonial.fromJson(Map<String, dynamic> json) => ClientTestimonial(
    clientName: json["ClientName"],
    isExternalLink: json["IsExternalLink"],
    subTitle: json["SubTitle"],
    gif: json["Gif"],
    trainerImage: json["TrainerImage"],
    id: json["Id"],
    appendData: json["AppendData"],
    tranValue: json["TranValue"],
    shortDescription: json["ShortDescription"],
    trainerId: json["TrainerId"],
    link: json["Link"],
    title: json["Title"],
    tranUnit: json["TranUnit"],
    image: json["Image"],
    webUrl: json["WebURL"],
    categoryId: json["CategoryId"],
    customerUserId: json["CustomerUserId"],
  );

  Map<String, dynamic> toJson() => {
    "ClientName": clientName,
    "IsExternalLink": isExternalLink,
    "SubTitle": subTitle,
    "Gif": gif,
    "TrainerImage": trainerImage,
    "Id": id,
    "AppendData": appendData,
    "TranValue": tranValue,
    "ShortDescription": shortDescription,
    "TrainerId": trainerId,
    "Link": link,
    "Title": title,
    "TranUnit": tranUnit,
    "Image": image,
    "WebURL": webUrl,
    "CategoryId": categoryId,
    "CustomerUserId": customerUserId,
  };
}

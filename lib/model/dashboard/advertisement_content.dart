import 'dart:convert';

import 'package:video_player/video_player.dart';

AdvertisementContent advertisementContentFromJson(String str) => AdvertisementContent.fromJson(json.decode(str));

String advertisementContentToJson(AdvertisementContent data) => json.encode(data.toJson());

class AdvertisementContent {
  List<Content> scrollingTopContent;
  List<Content> carouselContent;

  AdvertisementContent({
    this.scrollingTopContent = const [],
    this.carouselContent = const [],
  });

  factory AdvertisementContent.fromJson(Map<String, dynamic> json) => AdvertisementContent(
        scrollingTopContent: json.containsKey("ScrollingTopContent") ? List<Content>.from(json["ScrollingTopContent"].map((x) => Content.fromJson(x))) : [],
        carouselContent: json.containsKey("CarouselContent") ? List<Content>.from(json["CarouselContent"].map((x) => Content.fromJson(x))) : [],
      );

  Map<String, dynamic> toJson() => {
        "ScrollingTopContent": List<dynamic>.from(scrollingTopContent.map((x) => x.toJson())),
        "CarouselContent": List<dynamic>.from(carouselContent.map((x) => x.toJson())),
      };
}

class Content {
  String video;
  String link;
  String metadata;
  String url;
  String image;
  String id;
  String brand;
  String smallImage;
  late VideoPlayerController videoController;

  Content({
    required this.video,
    required this.link,
    required this.metadata,
    required this.url,
    required this.image,
    required this.id,
    required this.brand,
    required this.smallImage,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
        video: json["Video"] ?? "",
        link: json["LINK"] ?? "",
        metadata: json["METADATA"] ?? "",
        url: json["URL"] ?? "",
        image: json["Image"] ?? "",
        id: json["ID"] ?? "",
        brand: json["Brand"] ?? "",
        smallImage: json["SmallImage"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "Video": video,
        "LINK": link,
        "METADATA": metadata,
        "URL": url,
        "Image": image,
        "ID": id,
        "Brand": brand,
        "SmallImage": smallImage,
      };

  void initialize() {
    videoController =  VideoPlayerController.networkUrl(
      Uri.parse(video),
      videoPlayerOptions: VideoPlayerOptions(
        allowBackgroundPlayback: false,
        mixWithOthers: false,
        webOptions: VideoPlayerWebOptions(
          allowContextMenu: false,
          allowRemotePlayback: false,
          controls: VideoPlayerWebOptionsControls.disabled(),
        ),
      ),
    )..initialize().then(
        (value) {
          videoController.play();
          videoController.setVolume(0.0);
        },
      );
  }
}

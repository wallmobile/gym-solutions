import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../utils/app_colors.dart';

class YoutubeVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final double height;
  final double width;

  const YoutubeVideoPlayer({super.key, required this.videoUrl, required this.height, required this.width,});

  @override
  State<YoutubeVideoPlayer> createState() => _YoutubeVideoPlayerState();
}

class _YoutubeVideoPlayerState extends State<YoutubeVideoPlayer> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();
    if (widget.videoUrl != "") {
      controller = YoutubePlayerController.fromVideoId(
        videoId: widget.videoUrl.youtubeID ?? "",
        autoPlay: false,
        params: YoutubePlayerParams(showFullscreenButton: true,color: AppColors.primaryLightColor.value.toRadixString(16).substring(2)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayer(
      controller: controller,
      aspectRatio: widget.width/widget.height,
    );
  }
}

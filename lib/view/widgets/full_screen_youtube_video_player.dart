import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/utils.dart';
import '../../utils/app_colors.dart';
import '../../utils/common_widgets.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class FullScreenYouTubeVideoPlayer extends StatefulWidget {
  final String youTubeLink;
  const FullScreenYouTubeVideoPlayer({super.key, required this.youTubeLink});

  @override
  State<FullScreenYouTubeVideoPlayer> createState() => _FullScreenYouTubeVideoPlayerState();
}

class _FullScreenYouTubeVideoPlayerState extends State<FullScreenYouTubeVideoPlayer> {
  YoutubePlayerController? _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }
  String hexColor = AppColors.primaryLightColor.value.toRadixString(16).substring(2);

  Future initCall() async {
    if (widget.youTubeLink.isNotEmpty) {
      _controller = YoutubePlayerController.fromVideoId(
        videoId: widget.youTubeLink.youtubeID ?? "",
        autoPlay: true,
        params: YoutubePlayerParams(showFullscreenButton: true,color: hexColor),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDarkColor,
      appBar: appBarWidget(
        context: context,
        mainWidget: textWidget(title: "", fontSize: screenWidth(context) * 0.04, color: AppColors.blackColor,fontWeight: FontWeight.w600),
        elevation: 0,
        icon: Icons.arrow_back_ios,
        centerTitle: true,
        onPressed: () {
          navigateToPreviousScreen(context);
        },
      ),
      body: Center(
        child: Container(
          child: _controller == null ? Container() : YoutubePlayer(
            backgroundColor: AppColors.primaryLightColor,
            key: ObjectKey(_controller),
            enableFullScreenOnVerticalDrag: false,
            controller: _controller!,
          ),
        ),
      ),
    );
  }
}

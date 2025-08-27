import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:video_player/video_player.dart';


class FullScreenVideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  const FullScreenVideoPlayerWidget({super.key,required this.videoUrl});

  @override
  State<FullScreenVideoPlayerWidget> createState() => _FullScreenVideoPlayerWidgetState();
}

class _FullScreenVideoPlayerWidgetState extends State<FullScreenVideoPlayerWidget> with SingleTickerProviderStateMixin {
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;

  @override
  void initState() {
    // Video Player: https://youtu.be/d6f3jElOy4w
    // Video Player: https://youtu.be/d6f3jElOy4w
    super.initState();
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
    videoPlayerController.initialize().then(
          (_) => setState(
            () => chewieController = ChewieController(
              videoPlayerController: videoPlayerController,
              aspectRatio: videoPlayerController.value.aspectRatio,
              autoPlay: true,
            ),
          ),
        );
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.primaryDarkColor,
      appBar: appBarWidget(
        context: context,
        mainWidget: textWidget(title: AppString.video, fontSize: screenWidth * 0.04, color: AppColors.blackColor,fontWeight: FontWeight.w600),
        elevation: 0,
        icon: Icons.arrow_back_ios,
        centerTitle: true,
        onPressed: () {
          navigateToPreviousScreen(context);
        },
      ),
      body: Stack(
        children: [
          if (videoPlayerController.value.isInitialized)
            Chewie(controller: chewieController),
          if (!videoPlayerController.value.isInitialized)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
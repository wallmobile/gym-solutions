import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:video_player/video_player.dart';

import '../../utils/app_colors.dart';
import '../../view_model/dashboard/home_screen_view_model.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  final double height;
  final double width;

  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
    required this.height,
    required this.width,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  bool isCompleted = true;
  late VideoPlayerController videoPlayerController;

  @override
  void initState() {
    super.initState();
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
    videoPlayerController.initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: videoPlayerController.value.isInitialized
          ? Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: AspectRatio(
                    aspectRatio: widget.width / widget.height,
                    child: VideoPlayer(videoPlayerController),
                  ),
                ),
                if (isCompleted) ...[
                  Align(
                    alignment: Alignment.center,
                    child: GestureDetector(
                      onTap: () {
                        videoPlayerController.value.isPlaying ? videoPlayerController.pause() : videoPlayerController.play();
                        isCompleted = false;
                        videoPlayerController.addListener(
                          () {
                            setState(() {
                              isCompleted = videoPlayerController.value.isCompleted;
                            });
                          },
                        );
                        setState(() {});
                      },
                      child: Icon(
                        isCompleted ? Icons.play_circle : Icons.pause,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ]
              ],
            )
          : Container(),
    );
  }
}

class HomePageVideoPlayer extends StatefulWidget {
  const HomePageVideoPlayer({super.key});

  @override
  State<HomePageVideoPlayer> createState() => _HomePageVideoPlayerState();
}

class _HomePageVideoPlayerState extends State<HomePageVideoPlayer> {
  @override
  void initState() {
    super.initState();
  }

  // @override
  // void dispose() {
  //   Future.delayed(Duration(seconds: 2), () {
  //     final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
  //     homeScreenViewModel.videoController.pause();
  //     homeScreenViewModel.videoController.dispose();
  //     super.dispose();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return Center(
      child: homeScreenViewModel.videoController.value.isInitialized
          ? AspectRatio(
              aspectRatio: PlatformUtils.isMobile ? .77 : .72,
              child: Stack(
                children: [
                  VideoPlayer(
                    homeScreenViewModel.videoController,
                  ),
                  Container(
                    width: double.maxFinite,
                    height: double.maxFinite,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Colors.transparent, Colors.transparent, AppColors.instance.scaffoldBack],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  )
                ],
              ),
            )
          : AspectRatio(
              aspectRatio: PlatformUtils.isMobile ? .77 : .72,
              child: Container(
                alignment: Alignment.center,
                child: CircularProgressIndicator(),
              ),
            ),
    );
  }
}

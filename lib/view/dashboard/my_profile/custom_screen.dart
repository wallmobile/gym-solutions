import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/network/api_constants.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/widgets/full_screen_youtube_video_player.dart';

import '../../../network/network_manager.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../home/webview_screen.dart';

class CustomScreen extends StatefulWidget {
  final String customerUserId, trainerId, screenName;
  final List<String> routes;
  const CustomScreen({super.key, required this.customerUserId, required this.trainerId, required this.screenName, required this.routes});

  @override
  State<CustomScreen> createState() => _CustomScreenState();
}

class _CustomScreenState extends State<CustomScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    // await homeScreenViewModel.getSponsoredFeeds(customerUserId: widget.customerUserId,screenName: ApiConstants().customScreen, context: context);
    mujjafarLog("SCREEN NAME : ${widget.screenName}");
    await homeScreenViewModel.getSponsoredFeeds(
        customerUserId: widget.customerUserId, screenName: widget.screenName == 'CUSTOM_SCREEN' ? ApiConstants().customScreen : widget.screenName, context: context);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
      if (constraints.maxWidth >= 600) {
        return const Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Custom Screen"),
                Text("This page is coming soon! For now, please visit this page on a mobile device"),
              ],
            ),
          ),
        );
      } else {
        return Scaffold(
          appBar: appBarWidget(
            context: context,
            mainWidget: textWidget(title: "", fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
            elevation: 0,
            centerTitle: true,
            icon: Icons.arrow_back_ios_new_outlined,
            onPressed: () {
              /* if (widget.routes.last.isNotEmpty) {
                mujjafarLog("WIDGET --- ${widget.routes.last}");
                List<String> myList = widget.routes;
                navigateToScreen(context, CustomScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, screenName: widget.routes.last, routes: myList));
                myList.removeAt(widget.routes.length - 1);
              } else {
                navigateToScreen(
                    context,
                    NormalBottomNavigationBar(
                      customerUserId: widget.customerUserId,
                      trainerId: widget.trainerId,
                    ));
              }*/
              navigateToPreviousScreen(context);
            },
          ),
          body: homeScreenViewModel.loading
              ? const ChallengeDescriptionWidget()
              : homeScreenViewModel.soponsoredFeedModel == null || homeScreenViewModel.soponsoredFeedModel!.sponsoredFeed == null || homeScreenViewModel.soponsoredFeedModel!.sponsoredFeed!.isEmpty
                  ? EmptyWidget(title: AppString.noDataFound)
                  : ListView.builder(
                      itemCount: homeScreenViewModel.soponsoredFeedModel!.sponsoredFeed?.length ?? 0,
                      itemBuilder: (context, index) {
                        final sponsoredFeedDetails = homeScreenViewModel.soponsoredFeedModel!.sponsoredFeed![index];
                        return GestureDetector(
                          onTap: () {
                            navigateToDifferentScreen(
                                link: sponsoredFeedDetails.type!,
                                linkId: sponsoredFeedDetails.blogId!,
                                customerUserId: widget.customerUserId,
                                trainerId: widget.trainerId,
                                context: context,
                                webURL: sponsoredFeedDetails.webUrl!);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                            child: CachedNetworkImage(
                              fit: BoxFit.fill,
                              width: screenWidth(context),
                              imageUrl: sponsoredFeedDetails.blogImage!,
                              placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context) * 0.9, heightRatio: 150),
                              errorWidget: (context, url, error) => Image.asset(AppString.noImageFound),
                            ),
                          ),
                        );
                      },
                    ),
        );
      }
    });
  }

  Future navigateToDifferentScreen(
      {required String link, required String linkId, required String customerUserId, required String trainerId, required BuildContext context, required String webURL}) async {
    mujjafarLog("navigateToDifferentScreen link: $link");
    mujjafarLog("navigateToDifferentScreen linkId: $linkId");
    switch (link) {
      case "CUSTOM_SCREEN_1":
      case "CUSTOM_SCREEN_2":
      case "CUSTOM_SCREEN_3":
      case "CUSTOM_SCREEN_4":
      case "CUSTOM_SCREEN_5":
      case "CUSTOM_SCREEN":
      case "Custom Screen":
        navigateToScreen(context, CustomScreen(customerUserId: customerUserId, trainerId: trainerId, screenName: linkId.isEmpty ? link : linkId, routes: widget.routes + [widget.screenName]));
        break;

      case "WEB":
        mujjafarLog("MY ID : $webURL");
        if (validateYouTubeVideoURL(url: webURL)) {
          navigateToScreen(context, FullScreenYouTubeVideoPlayer(youTubeLink: webURL));
        } else {
          navigateToScreen(context, WebViewScreen(link: webURL));
        }
        break;

      default:
        final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
        homeScreenViewModel.navigateToDifferentScreen(link: link, linkId: linkId, customerUserId: customerUserId, trainerId: trainerId, context: context);
        break;
    }
  }

  static const String youtubeRegex = r'^((?:https?:)?\/\/)?((?:www|m)\.)?((?:youtube(-nocookie)?\.com|youtu.be))(\/(?:[\w\-]+\?v=|embed\/|v\/)?)([\w\-]+)(\S+)?$';
  static bool validateYouTubeVideoURL({required String url}) {
    final RegExp pattern = RegExp(youtubeRegex);
    final bool match = pattern.hasMatch(url);
    return match;
  }
}

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/homework/homework_view_model.dart';
import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';

class HomeWorkDetailsScreen extends StatefulWidget {
  final String challengeId, customerUserId,trainerId;
  const HomeWorkDetailsScreen({super.key, required this.challengeId,required this.customerUserId,required this.trainerId});
  @override
  State<HomeWorkDetailsScreen> createState() => _HomeWorkDetailsScreenState();
}

class _HomeWorkDetailsScreenState extends State<HomeWorkDetailsScreen> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final homeworkViewModel = Provider.of<HomeWorkViewModel>(context, listen: false);
    homeworkViewModel.context = context;
    await homeworkViewModel.fetchChallengesDetails(customerUserId: widget.customerUserId,challengeId: widget.challengeId);
    if (homeworkViewModel.videoUrl != "") {
      controller = YoutubePlayerController.fromVideoId(
        videoId: homeworkViewModel.videoUrl.youtubeID ?? "",
        autoPlay: true,
        params: YoutubePlayerParams(showFullscreenButton: true,color: AppColors.primaryLightColor.value.toRadixString(16).substring(2)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final homeWorkViewModel = context.watch<HomeWorkViewModel>();

    return LayoutBuilder(
        builder: (BuildContext ctx, BoxConstraints constraints) {
      if (constraints.maxWidth >= 600) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lottie.asset(AppString.comingSoonAnimation,width: 100),
                const Text("HomeWork Details Screen"),
                const Text("This page is coming soon! For now, please visit this page on a mobile device"),
              ],
            ),
          ),
        );
      }else{
        return Scaffold(
          appBar: AppBar(
            leading:  GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_ios,color: AppColors.blackColor,)
            ),
            title: textWidget(title: AppString.challengeDescription, fontSize: screenWidth(context) * 0.04,color: AppColors.blackColor,fontWeight: FontWeight.w600),
            centerTitle: true,
          ),
          body:
          homeWorkViewModel.loading ? const ChallengeDescriptionWidget() :
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        (homeWorkViewModel.homeWorkDetailsModel?.video ?? "").isEmpty ?
                        (homeWorkViewModel.homeWorkDetailsModel?.image ?? "").isEmpty ? Container() :
                        cachedNetworkImageWidget(imageUrl: homeWorkViewModel.homeWorkDetailsModel?.image ?? "", context: context) :
                        YoutubePlayer(
                          controller: controller,
                        ),
                        const SizedBox(height: 10),
                        textWidget(title: homeWorkViewModel.homeWorkDetailsModel?.name ?? "", fontSize: width * 0.045,color: AppColors.blackColor,fontWeight: FontWeight.w600),
                        const Divider(),
                        textWidget(title: AppString.termsAndConditions, fontSize: width * 0.038,color: AppColors.blackColor,fontWeight: FontWeight.w600),
                        const SizedBox(height: 6),
                        textWidget(title: homeWorkViewModel.homeWorkDetailsModel?.termsConditions ?? "", fontSize: width * 0.035,color: AppColors.blackColor,fontWeight: FontWeight.normal),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                width: screenWidth(context),
                height: 45,
                margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                child: customElevatedButton(
                    label: AppString.viewChallenge,
                    context: context,
                    backgroundColor: AppColors.primaryLightColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)
                    ),
                    fontWeight: FontWeight.w600,
                    onPressed: (){
                      Navigator.pop(context);
                    }
                ),
              ),
            ],
          ),
        );
      }
      });
  }
}

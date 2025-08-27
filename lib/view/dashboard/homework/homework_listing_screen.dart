import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/homework/homework_screen.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/homework/homework_view_model.dart';
import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';

class HomeWorkListingScreen extends StatefulWidget {
  final String customerUserId,trainerId;
  const HomeWorkListingScreen({super.key,required this.customerUserId,required this.trainerId});

  @override
  State<HomeWorkListingScreen> createState() => _HomeWorkListingScreenState();
}

class _HomeWorkListingScreenState extends State<HomeWorkListingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final homeworkViewModel = Provider.of<HomeWorkViewModel>(context, listen: false);
    await homeworkViewModel.fetchChallengesList(customerUserId: widget.customerUserId);
  }

  @override
  Widget build(BuildContext context) {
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
                const Text("HomeWork Listing Screen"),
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
            title: textWidget(title: AppString.challenges, fontSize: screenWidth(context) * 0.04,color: AppColors.blackColor,fontWeight: FontWeight.w600),
            centerTitle: true,
          ),
          body:
          homeWorkViewModel.loading ? const ChallengeDescriptionWidget() :
          Container(
            margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: homeWorkViewModel.homeWorkListModel?.challenges.length,
              itemBuilder: (context, index){
                final homeWorkList = homeWorkViewModel.homeWorkListModel?.challenges[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: (){
                      navigateToScreen(context, HomeWorkScreen(challengeId: homeWorkList?.id ?? "", customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                    }, child: cachedNetworkImageWidget(imageUrl: homeWorkList?.image ?? "",context: context)
                  ),
                );
              },
            ),
          )
        );
      }}
    );
  }
}

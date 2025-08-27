import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/utils.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/shimmer_widgets/profile_shimmer_widget.dart';

class ContactUsScreen extends StatefulWidget {
  final String trainerId, customerUserId;
  const ContactUsScreen({
    super.key,
    required this.trainerId,
    required this.customerUserId,
  });

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.fetchContactUsDetails(customerUserId: widget.customerUserId,context: context);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();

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
                    const Text("Contact Us Screen"),
                    const Text("This page is coming soon! For now, please visit this page on a mobile device"),
                  ],
                ),
              ),
            );
          }else{
            return Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                leading:  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back_ios,color: AppColors.blackColor,)
                ),
                title: textWidget(title: AppString.contactUs, fontSize: screenWidth(context) * 0.04,color: AppColors.blackColor,fontWeight: FontWeight.w600),
                centerTitle: true,
              ),
              body:
              homeScreenViewModel.loading ? Container(
                margin: EdgeInsets.only(top: screenHeight(context) * 0.09),
                child: ProfileShimmerWidget(
                    widthRatio: screenWidth(context), heightRatio: 45
                ),
              ) :
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      cachedNetworkImageWidget(imageUrl: homeScreenViewModel.contactUsModel?.fitnessCenterCover ?? "",context: context),
                      const SizedBox(height: 10),

                      customReadMoreText(
                        text: AppString.contactUsDescription,
                        trimCollapsedText: AppString.readMore,
                        trimExpandedText: AppString.readLess,
                        trimLines: 3,
                        fontSize: screenWidth(context) * 0.044,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                        moreStyle:  TextStyle(color: AppColors.primaryLightColor),
                        lessStyle: TextStyle(color: AppColors.primaryLightColor),
                      ),
                      const SizedBox(height: 15),
                      ListTile(
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -3),
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 0,
                        minVerticalPadding: 0,
                        leading:  FaIcon(FontAwesomeIcons.phone,size: 20,color: Theme.of(context).primaryColor),
                        title: textWidget(title: homeScreenViewModel.contactUsModel?.fitnessCenterMobile, fontSize: screenWidth(context) * 0.038,color: AppColors.blackColor,fontWeight: FontWeight.normal,overflow: TextOverflow.ellipsis),
                        onTap: (){
                          Utils.makingPhoneCall(homeScreenViewModel.contactUsModel!.fitnessCenterMobile!,context);
                        },
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 0,
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -3),
                        leading:  FaIcon(FontAwesomeIcons.envelope,size: 25,color: Theme.of(context).primaryColor),
                        title: textWidget(title: homeScreenViewModel.contactUsModel?.fitnessCenterEmail, fontSize: screenWidth(context) * 0.038,color: AppColors.blackColor,fontWeight: FontWeight.normal,overflow: TextOverflow.ellipsis),
                        onTap: (){
                          Utils.sendMail(homeScreenViewModel.contactUsModel!.fitnessCenterEmail!,context);
                        },
                      ),
                      const SizedBox(height: 20),
                      textWidget(title: AppString.letsGoSocial, fontSize: screenWidth(context) * 0.043,color: AppColors.blackColor,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 7),
                      homeScreenViewModel.contactUsModel!.fitnessCenterSocialLinks!.isEmpty ? Container() :
                      SizedBox(
                        width: screenWidth(context),
                        height: 50,
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: homeScreenViewModel.contactUsModel?.fitnessCenterSocialLinks!.length,
                            itemBuilder: (context, index){
                              final contactUsDetails = homeScreenViewModel.contactUsModel?.fitnessCenterSocialLinks![index];
                              return Container(
                                margin: const EdgeInsets.only(right: 5),
                                child: GestureDetector(
                                    onTap: (){
                                      Utils.launchUrlUtils(contactUsDetails.socialLink!);
                                    },
                                    child: Image.network(contactUsDetails!.socialImage!,)
                                ),
                              );
                            }),
                      )
                    ],
                  ),
                ),
              ),
            );
          }}
    );
  }
}

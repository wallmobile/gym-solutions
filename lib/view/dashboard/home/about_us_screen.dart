import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/profile_shimmer_widget.dart';

class AboutUsScreen extends StatefulWidget {
  final String trainerId, customerUserId;
  const AboutUsScreen({
    super.key,
    required this.trainerId,
    required this.customerUserId,
  });
  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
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
    return LayoutWidget(
      child: Scaffold(
        body: homeScreenViewModel.loading ?
        Container(
          margin: EdgeInsets.only(top: screenHeight(context) * 0.09),
          child: ProfileShimmerWidget(
              widthRatio: screenWidth(context), heightRatio: 45
          ),
        ):
        SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: screenWidth(context),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 240,
                        child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          width: screenWidth(context),
                          imageUrl: homeScreenViewModel.contactUsModel!.fitnessCenterCover!,
                          placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: screenHeight(context) * 0.28),
                          errorWidget: (context, url, error) =>
                              Image.asset(AppString.noImageFound),
                        ),
                      ),
                      Container(
                        color: AppColors.blackColor.withValues(alpha:0.2),
                        padding: const EdgeInsets.only(left: 5,top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconButton(
                                onPressed: () {
                                  navigateToPreviousScreen(context);
                                },
                                icon: const Icon(Icons.arrow_back_ios_new_outlined,size: 20,color: AppColors.whiteColor,)
                            ),
                            const SizedBox(width: 5,),
                            textWidget(title: AppString.aboutUs, fontSize: screenWidth(context) * 0.045,fontWeight: FontWeight.w600,color: AppColors.whiteColor),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: -40,
                        left: 8,
                        child:  Container(
                          width: 130,
                          decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(5),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.hintLabelTextColor,
                                  offset: const Offset(0, 2),
                                  blurRadius: 3,
                                )
                              ]
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: CachedNetworkImage(
                              fit: BoxFit.cover,
                              width: screenWidth(context),
                              imageUrl: homeScreenViewModel.contactUsModel!.fitnessCenterLogo!,
                              placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: screenHeight(context) * 0.28),
                              errorWidget: (context, url, error) =>
                                  Image.asset(AppString.noImageFound,width: 50,),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 55,left: 10,right: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget(title: homeScreenViewModel.contactUsModel!.fitnessCenterDescription!, fontSize: screenWidth(context) * 0.043,fontWeight: FontWeight.normal),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Column(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         textWidget(title: homeScreenViewModel.contactUsModel!.fitnessCenterName, fontSize: screenWidth(context) * 0.05,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      //         textWidget(title: homeScreenViewModel.contactUsModel!.fitnessCenterTagLine, fontSize: screenWidth(context) * 0.038,fontWeight: FontWeight.normal,overflow: TextOverflow.ellipsis),
                      //       ],
                      //     ),
                      //     Column(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         textWidget(title: homeScreenViewModel.contactUsModel!.fitnessCenterCity, fontSize: screenWidth(context) * 0.045,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      //         SizedBox(
                      //           height: 30,
                      //           width: 60,
                      //           child: ListView.builder(
                      //             shrinkWrap: true,
                      //             physics: const BouncingScrollPhysics(),
                      //             itemCount: 1,
                      //             itemBuilder: (context, index) {
                      //               final timingDetails =  homeScreenViewModel.contactUsModel?.todayGymOpenStatus![index];
                      //               return textWidget(title: timingDetails!.isOpen == "True" ? AppString.open : AppString.closed, fontSize: screenWidth(context) * 0.038,color:  timingDetails.isOpen == "True" ? AppColors.greenColor : AppColors.redColor ,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis);
                      //             },
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ],
                      // ),
                      // const SizedBox(height: 20),
                      // textWidget(title: AppString.socialLinks, fontSize: screenWidth(context) * 0.043,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      // const SizedBox(height: 7),
                      // homeScreenViewModel.contactUsModel?.fitnessCenterSocialLinks!.length == 0 ? Container() :
                      // SizedBox(
                      //   width: screenWidth(context),
                      //   height: 50,
                      //   child: ListView.builder(
                      //       scrollDirection: Axis.horizontal,
                      //       itemCount: homeScreenViewModel.contactUsModel?.fitnessCenterSocialLinks!.length,
                      //       itemBuilder: (context, index){
                      //         final contactUsDetails = homeScreenViewModel.contactUsModel?.fitnessCenterSocialLinks![index];
                      //         return Container(
                      //           margin: const EdgeInsets.only(right: 5),
                      //           child: GestureDetector(
                      //               onTap: (){
                      //                 Utils.launchUrlUtils(contactUsDetails.socialLink!);
                      //               },
                      //               child: Image.network(contactUsDetails!.socialImage!,)
                      //           ),
                      //         );
                      //       }),
                      // ),
                      // const SizedBox(height: 20),
                      // textWidget(title: AppString.facilities, fontSize: screenWidth(context) * 0.043,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      // const SizedBox(height: 10),
                      // SizedBox(
                      //   width: screenWidth(context),
                      //   height: 50,
                      //   child: ListView.builder(
                      //       scrollDirection: Axis.horizontal,
                      //       itemCount: homeScreenViewModel.contactUsModel?.fitnessCenterFacilities!.length,
                      //       itemBuilder: (context, index){
                      //         final fitnessCenterFacilities = homeScreenViewModel.contactUsModel?.fitnessCenterFacilities![index];
                      //         return Container(
                      //           margin: const EdgeInsets.only(right: 5),
                      //           child: Column(
                      //             children: [
                      //               Image.network(fitnessCenterFacilities!.facilityImage!,width: 20),
                      //               const SizedBox(height: 3),
                      //               textWidget(title: fitnessCenterFacilities.facilityName, fontSize: screenWidth(context) * 0.037,fontWeight: FontWeight.w400,overflow: TextOverflow.ellipsis),
                      //             ],
                      //           ),
                      //         );
                      //       }),
                      // ),
                      // const SizedBox(height: 20),
                      // textWidget(title: AppString.address, fontSize: screenWidth(context) * 0.043,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      // GestureDetector(
                      //   onTap: (){
                      //     Utils.searchAddressInGoogleMap(lat: homeScreenViewModel.contactUsModel!.fitnessCenterLat!,lng: homeScreenViewModel.contactUsModel!.fitnessCenterLng!,context: context );
                      //   },
                      //   child: SizedBox(
                      //     width: screenWidth(context),
                      //     child: Card(
                      //       child: Container(
                      //         padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                      //         child: Column(
                      //           crossAxisAlignment: CrossAxisAlignment.start,
                      //           children: [
                      //             Row(
                      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //               children: [
                      //                 textWidget(title: homeScreenViewModel.contactUsModel!.fitnessCenterName, fontSize: screenWidth(context) * 0.041,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      //                 textWidget(title: AppString.direction, fontSize: screenWidth(context) * 0.037,color: AppColors.greenColor,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis),
                      //               ],
                      //             ),
                      //             const SizedBox(height: 10,),
                      //             customReadMoreText(
                      //               text: "${homeScreenViewModel.contactUsModel?.fitnessCenterStreet1} ${homeScreenViewModel.contactUsModel?.fitnessCenterStreet2} ${homeScreenViewModel.contactUsModel?.fitnessCenterCity} - ${homeScreenViewModel.contactUsModel?.fitnessCenterPincode} ${homeScreenViewModel.contactUsModel?.fitnessCenterState} ${homeScreenViewModel.contactUsModel?.fitnessCenterCountry}",
                      //               trimCollapsedText: AppString.readMore,
                      //               trimExpandedText: AppString.readLess,
                      //               trimLines: 5,
                      //               fontSize: screenWidth(context) * 0.038,
                      //               fontWeight: FontWeight.normal,
                      //               moreStyle:  TextStyle(color: AppColors.primaryLightColor),
                      //               lessStyle: TextStyle(color: AppColors.primaryLightColor),
                      //             ),
                      //             const Divider(),
                      //             SizedBox(
                      //               height: 30,
                      //               width: screenWidth(context),
                      //               child: ListView.builder(
                      //                 shrinkWrap: true,
                      //                 physics: const BouncingScrollPhysics(),
                      //                 itemCount: 1,
                      //                 itemBuilder: (context, index) {
                      //                   final timingDetails =  homeScreenViewModel.contactUsModel?.todayGymOpenStatus![index];
                      //                   return textWidget(title: "${timingDetails!.isOpen == "True" ? AppString.openNow : AppString.closed} - ${AppString.closesAt} ${timingDetails.todayCloseTime}", fontSize: screenWidth(context) * 0.038,color:  timingDetails.isOpen == "True" ? AppColors.greenColor : AppColors.redColor ,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis);
                      //                 },
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

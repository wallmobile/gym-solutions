import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../widgets/full_screen_image_view_widget.dart';
import '../../widgets/shimmer_widgets/block_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';

class TransformationScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  const TransformationScreen({
    super.key,
    required this.customerUserId,
    required this.trainerId,
  });
  @override
  State<TransformationScreen> createState() => _TransformationScreenState();
}

class _TransformationScreenState extends State<TransformationScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }
  Future initCall() async{
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.fetchCustomerTransformation(customerUserId: widget.customerUserId,context: context);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context);

    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.transformations, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: homeScreenViewModel.loading ?
        Center(child: BlockShimmerWidget(widthRatio: screenWidth(context),)) :
        homeScreenViewModel.customerTestimonialModel != null && homeScreenViewModel.customerTestimonialModel!.clientTestimonial!.isEmpty ?
        Center(
          child: textWidget(title: AppString.noTransformations, fontSize: screenWidth(context) * 0.045, fontWeight: FontWeight.normal),
        ) :
        Column(
          children: [
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: homeScreenViewModel.customerTestimonialModel?.clientTestimonial!.length ?? 0,
                itemBuilder: (context,index){
                  final trainerTestimonialList = homeScreenViewModel.customerTestimonialModel?.clientTestimonial![index];
                  return Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
                        border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor)
                    ),
                    margin: const EdgeInsets.only(bottom: 8,right: 10,left: 10),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: GestureDetector(
                                onTap: (){
                                  navigateToScreen(context, FullScreenImageViewWidget(imageUrl:  trainerTestimonialList.image!));
                                },
                                child: CachedNetworkImage(
                                  fit: BoxFit.fill,
                                  width: screenWidth(context),
                                  imageUrl: trainerTestimonialList!.image!,
                                  placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context) * 0.9, heightRatio: 200),
                                  errorWidget: (context, url, error) => Image.asset(AppString.noImageFound),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              left: -3,
                              child: Container(
                                  width: screenWidth(context),
                                  color: AppColors.blackColor.withValues(alpha:0.5),
                                  child: Center(
                                      child: Container(
                                          margin: const EdgeInsets.only(right: 16),
                                          child: textWidget(title: trainerTestimonialList.clientName , fontSize: screenWidth(context) * 0.045, color: AppColors.whiteColor, fontWeight: FontWeight.w600)
                                      )
                                  )
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 5,),
                        Column(
                          children: [
                            Column(
                              children: [
                                trainerTestimonialList.subTitle!.isEmpty ? Container() :
                                textWidget(title: trainerTestimonialList.subTitle, fontSize: screenWidth(context) * 0.036,fontWeight: FontWeight.w600,textAlign: TextAlign.center),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Divider(),
                                ),
                                textWidget(title: trainerTestimonialList.title , fontSize: screenWidth(context) * 0.038, color: AppColors.secondaryColor, fontWeight: FontWeight.w600,textAlign: TextAlign.center),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

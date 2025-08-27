import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view_model/dashboard/homework/homework_view_model.dart';

import '../../../network/network_manager.dart';

class AddNewChallengePostScreen extends StatefulWidget {
  final String customerUserId;
  final String taskId;
  final String challengeId;
  final String challengeLinkType;
  const AddNewChallengePostScreen({
    super.key,
    required this.customerUserId,
    required this.taskId,
    required this.challengeId,
    required this.challengeLinkType,
  });

  @override
  State<AddNewChallengePostScreen> createState() => _AddNewChallengePostScreenState();
}

class _AddNewChallengePostScreenState extends State<AddNewChallengePostScreen>  with WidgetsBindingObserver{

  @override
  void initState() {
    super.initState();
    initCall();
  }

  Future<void> initCall() async {
    mujjafarLog("Add New Challenge Post Screen: challengeLinkType: ${widget.challengeLinkType} taskId: ${widget.taskId} challengeId: ${widget.challengeId}");
    final homeWorkViewModel = Provider.of<HomeWorkViewModel>(context, listen: false);
    homeWorkViewModel.resetValues();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final homeWorkViewModel = context.watch<HomeWorkViewModel>();

    return LayoutBuilder(
        builder: (BuildContext ctx, BoxConstraints constraints) {
          if (constraints.maxWidth >= 600) {
            return const Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Add New Post Screen"),
                    Text("This page is coming soon! For now, please visit this page on a mobile device"),
                  ],
                ),
              ),
            );
          } else {
            return Scaffold(
              appBar: appBarWidget(
                context: context,
                mainWidget: textWidget(title: AppString.addNewPost, fontSize: screenWidth * 0.04,fontWeight: FontWeight.w600),
                elevation: 0,
                centerTitle: true,
                icon: Icons.arrow_back_ios_new_outlined,
                onPressed: () {
                  navigateToPreviousScreen(context);
                },
              ),
              body: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: homeWorkViewModel.isImageDisplay ? Center(child: Text(AppString.loading)) :
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          child: homeWorkViewModel.selectedFileInBytes == null ?
                          Row(
                            children: [
                              widget.challengeLinkType == "UPLOAD_VIDEO" || widget.challengeLinkType == "ADD_CHALLENGE_POST_VIA_CAMERA" ? Container():
                              Expanded(
                                child:
                                InkWell(
                                  onTap: () => homeWorkViewModel.selectImageFromGalleryOrCamera(challengeLinkType: widget.challengeLinkType,context:context),
                                  child: Card(
                                      elevation: 1,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                      child:
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 20),
                                        child: Column(
                                          children: [
                                            SvgPicture.asset(
                                              AppString.photoSvg,
                                              colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn),
                                            ),
                                            const SizedBox(height: 15),
                                            textWidget(title: AppString.addPhoto, fontSize: screenWidth * 0.038, color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor, fontWeight: FontWeight.w600),
                                          ],
                                        ),
                                      )
                                  ),
                                ),
                              ),
                              widget.challengeLinkType ==  "UPLOAD_VIDEO" || widget.challengeLinkType == "ADD_CHALLENGE_POST_VIA_CAMERA" ?
                              homeWorkViewModel.selectedVideoInBytes != null ? Container() :
                              Expanded(
                                child: InkWell(
                                  onTap: (){
                                    widget.challengeLinkType == "ADD_CHALLENGE_POST_VIA_CAMERA" ?
                                    homeWorkViewModel.selectVideoFromGalleryOrCamera(selectedFileOption:AppString.camera, context:context):
                                    // widget.challengeLinkType ==  "UPLOAD_VIDEO" ||
                                    cupertinoDialogWidget(
                                        title: AppString.uploadVideo,
                                        description: AppString.uploadVideoQuestion,
                                        icon: FontAwesomeIcons.video,
                                        screenWidth: screenWidth,
                                        onYesTap: (){
                                          homeWorkViewModel.selectVideoFromGalleryOrCamera(selectedFileOption:AppString.gallery, context:context);
                                          navigateToPreviousScreen(context);
                                          },
                                        onNoTap: (){
                                          homeWorkViewModel.selectVideoFromGalleryOrCamera(selectedFileOption:AppString.camera, context:context);
                                          navigateToPreviousScreen(context);
                                          },
                                        noTapTitle: AppString.camera, yesTapTitle: AppString.gallery,
                                        context: context
                                    );
                                  },
                                  child: Card(
                                      elevation: 1,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 20),
                                        child: Column(
                                          children: [
                                            SvgPicture.asset(
                                              AppString.videoSvg,
                                              colorFilter: ColorFilter.mode(isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, BlendMode.srcIn),
                                            ),
                                            const SizedBox(height: 15,),
                                            textWidget(title: AppString.addVideo, fontSize: screenWidth * 0.038,fontWeight: FontWeight.w600),
                                          ],
                                        ),
                                      )
                                  ),
                                ),
                              ) : Container()
                            ],
                          )
                              : Container()
                      ),
                      homeWorkViewModel.selectedFileInBytes != null ?
                      Stack(
                        children: [
                          homeWorkViewModel.selectedFileInBytes != null ?
                          Image.memory(homeWorkViewModel.selectedFileInBytes!, width: screenWidth,): Container(),
                          Positioned(
                            right: 5,
                            bottom: 5,
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: AppColors.blackColor.withValues(alpha:0.4),
                              child: IconButton(
                                onPressed: () => homeWorkViewModel.selectImageFromGalleryOrCamera(challengeLinkType: widget.challengeLinkType,context:context),
                                icon: const FaIcon(FontAwesomeIcons.penToSquare,size: 20,),
                              ),
                            ),
                          )
                        ],
                      ): Container(),

                      homeWorkViewModel.selectedVideoInBytes != null ?
                      Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                  flex: 2,
                                  child: textWidget(title: homeWorkViewModel.selectedVideoFileName, fontSize: screenWidth * 0.037,fontWeight: FontWeight.normal,overflow: TextOverflow.fade)
                              ),
                              Expanded(
                                flex: 1,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor: AppColors.blackColor.withValues(alpha:0.4),
                                      child: IconButton(
                                        onPressed: (){
                                          cupertinoDialogWidget(
                                              title: AppString.uploadVideo,
                                              description: AppString.uploadVideoQuestion,
                                              icon: FontAwesomeIcons.video,
                                              screenWidth: screenWidth,
                                              onYesTap: (){
                                                homeWorkViewModel.selectVideoFromGalleryOrCamera(selectedFileOption:AppString.gallery, context:context);
                                                navigateToPreviousScreen(context);
                                              },
                                              onNoTap: (){
                                                homeWorkViewModel.selectVideoFromGalleryOrCamera(selectedFileOption:AppString.camera, context:context);
                                                navigateToPreviousScreen(context);
                                              },
                                              noTapTitle: AppString.camera, yesTapTitle: AppString.gallery,
                                              context: context
                                          );
                                        },
                                        icon: const FaIcon(FontAwesomeIcons.penToSquare,size: 18),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ]
                      ): Container(),

                      const SizedBox(
                        height: 20,
                      ),
                      textWidget(title: AppString.description, fontSize: screenWidth * 0.042,fontWeight: FontWeight.w600),
                      const SizedBox(height: 10),
                      Container(
                        child: textFormFieldBorderWidget(
                          context: context,
                          labelText: AppString.somethingToShare,
                          fontSize: screenWidth * 0.034,
                          textEditingController: homeWorkViewModel.textPostTextController,
                          keyboardType: TextInputType.text,
                          maxLines: 5,
                        ),
                      ),
                      const SizedBox(height: 20,),
                      homeWorkViewModel.isImageUpload ?
                      Column(
                        children: [
                          SizedBox(
                            width: screenWidth* 0.5,
                            child: textWidget(title: AppString.quote, fontSize: screenWidth * 0.037,fontWeight: FontWeight.normal,textAlign: TextAlign.center),
                          ),
                          const SizedBox(height: 5),
                          textWidget(title: AppString.quoteAuth, fontSize: screenWidth * 0.032,color: AppColors.greyColor.withValues(alpha:0.5),fontWeight: FontWeight.normal,textAlign: TextAlign.center),
                          const SizedBox(height: 5),
                          LinearPercentIndicator(
                            center: textWidget(title:"${homeWorkViewModel.progressBarValue.toString().substring(2)}%", fontSize: screenWidth * 0.03,color: AppColors.whiteColor,fontWeight: FontWeight.w600),
                            lineHeight: 16,
                            percent: homeWorkViewModel.progressBarValue,
                            animation: true,
                            animationDuration: 1000,
                            alignment: MainAxisAlignment.center,
                            backgroundColor: AppColors.primaryLightColor.withValues(alpha:0.4),
                            barRadius: const Radius.circular(50),
                            linearGradient: LinearGradient(colors: [ AppColors.primaryLightColor, AppColors.primaryLightColor.withValues(alpha:0.8),AppColors.primaryLightColor.withValues(alpha:0.3)]),
                          ),
                        ],
                      ): Container(),
                      Center(
                        child: Container(
                          width: screenWidth * 0.5,
                          height: 40,
                          margin: const EdgeInsets.only(bottom: 50),
                          child: homeWorkViewModel.isImageUpload ?
                          Container() :
                          customElevatedButtonIcon(
                            context: context,
                            label: AppString.uploadPost,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            fontWeight: FontWeight.normal,
                            icon: Icons.file_upload,
                            onPressed: () {
                              homeWorkViewModel.uploadChallengePost(customerUserId: widget.customerUserId,taskId: widget.taskId,challengeId: widget.challengeId,context: context);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }}
    );
  }


}

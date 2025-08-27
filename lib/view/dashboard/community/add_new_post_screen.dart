import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view_model/community/community_view_model.dart';

class AddNewPostScreen extends StatefulWidget {
  final String customerUserId, taskId, challengeId;
  const AddNewPostScreen({
    super.key,
    required this.customerUserId,
    required this.taskId,
    required this.challengeId,
  });

  @override
  State<AddNewPostScreen> createState() => _AddNewPostScreenState();
}

class _AddNewPostScreenState extends State<AddNewPostScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    initCall();
  }

  Future<void> initCall() async {
    WidgetsBinding.instance.addObserver(this);
    final communityViewModel = Provider.of<CommunityViewModel>(context, listen: false);
    communityViewModel.resetCommunityViewModelValues();
  }

  @override
  Widget build(BuildContext context) {
    final communityViewModel = context.watch<CommunityViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.addNewPost, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                communityViewModel.selectedImageExtension != null || communityViewModel.selectedVideoExtension != null
                    ? Container()
                    : Center(
                  child: textWidget(
                    title: AppString.selectOption,
                    fontSize: screenWidth(context) * 0.035,
                    color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: communityViewModel.selectedImageExtension == "" && communityViewModel.selectedVideoExtension == null
                        ? Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              cupertinoDialogWidget(
                                  title: AppString.uploadPhoto,
                                  description: AppString.uploadPhotoQuestion,
                                  icon: FontAwesomeIcons.photoFilm,
                                  screenWidth: screenWidth(context),
                                  onYesTap: () {
                                    communityViewModel.selectImageFromGalleryOrCamera(selectedFileOption: AppString.gallery, context: context);
                                    navigateToPreviousScreen(context);
                                  },
                                  onNoTap: () {
                                    communityViewModel.selectImageFromGalleryOrCamera(selectedFileOption: AppString.camera, context: context);
                                    navigateToPreviousScreen(context);
                                  },
                                  noTapTitle: AppString.camera,
                                  yesTapTitle: AppString.gallery,
                                  context: context);
                            },
                            child: Card(
                                elevation: 1,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 20),
                                  child: Column(children: [
                                    SvgPicture.asset(
                                      AppString.photoSvg,
                                      colorFilter: ColorFilter.mode(isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, BlendMode.srcIn),
                                    ),
                                    const SizedBox(height: 15),
                                    textWidget(title: AppString.addPhoto, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
                                  ]),
                                )),
                          ),
                        ),
                        kIsWeb ? Container() : const SizedBox(width: 15),
                        kIsWeb
                            ? Container()
                            : Expanded(
                          child: InkWell(
                            onTap: () {
                              cupertinoDialogWidget(
                                  title: AppString.uploadVideo,
                                  description: AppString.uploadVideoQuestion,
                                  icon: FontAwesomeIcons.video,
                                  screenWidth: screenWidth(context),
                                  onYesTap: () {
                                    communityViewModel.selectVideoFromGalleryOrCamera(selectedFileOption: AppString.gallery, context: context);
                                    navigateToPreviousScreen(context);
                                  },
                                  onNoTap: () {
                                    communityViewModel.selectVideoFromGalleryOrCamera(selectedFileOption: AppString.camera, context: context);
                                    navigateToPreviousScreen(context);
                                  },
                                  noTapTitle: AppString.camera,
                                  yesTapTitle: AppString.gallery,
                                  context: context);
                            },
                            child: Card(
                                elevation: 1,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 20),
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(
                                        AppString.videoSvg,
                                        colorFilter: ColorFilter.mode(isLightMode(context) ? AppColors.primaryLightColor : AppColors.whiteColor, BlendMode.srcIn),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      textWidget(title: AppString.addVideo, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
                                    ],
                                  ),
                                )
                              // : Container()
                            ),
                          ),
                        ),
                      ],
                    )
                        : Container()),
                communityViewModel.selectedVideoExtension != null
                    ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        flex: 2, child: textWidget(title: communityViewModel.selectedVideoFileName, fontSize: screenWidth(context) * 0.037, fontWeight: FontWeight.normal, overflow: TextOverflow.fade)),
                    Expanded(
                      flex: 1,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.blackColor.withValues(alpha: .4),
                            child: IconButton(
                              onPressed: () {
                                cupertinoDialogWidget(
                                    title: AppString.uploadVideo,
                                    description: AppString.uploadVideoQuestion,
                                    icon: FontAwesomeIcons.video,
                                    screenWidth: screenWidth(context),
                                    onYesTap: () {
                                      communityViewModel.selectVideoFromGalleryOrCamera(selectedFileOption: AppString.gallery, context: context);
                                      navigateToPreviousScreen(context);
                                    },
                                    onNoTap: () {
                                      communityViewModel.selectVideoFromGalleryOrCamera(selectedFileOption: AppString.camera, context: context);
                                      navigateToPreviousScreen(context);
                                    },
                                    noTapTitle: AppString.camera,
                                    yesTapTitle: AppString.gallery,
                                    context: context);
                              },
                              icon: const FaIcon(FontAwesomeIcons.penToSquare, size: 18),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                )
                    : Container(),
                communityViewModel.selectedImageExtension != ""
                    ? Stack(
                  children: [
                    Image.memory(
                      communityViewModel.selectedImageInBytes!,
                      width: screenWidth(context),
                    ),
                    Positioned(
                      right: 5,
                      bottom: 5,
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: AppColors.blackColor.withValues(alpha: .4),
                        child: IconButton(
                          onPressed: () {
                            cupertinoDialogWidget(
                                title: AppString.uploadPhoto,
                                description: AppString.uploadPhotoQuestion,
                                icon: FontAwesomeIcons.photoFilm,
                                screenWidth: screenWidth(context),
                                onYesTap: () {
                                  communityViewModel.selectImageFromGalleryOrCamera(selectedFileOption: AppString.gallery, context: context);
                                  navigateToPreviousScreen(context);
                                },
                                onNoTap: () {
                                  communityViewModel.selectImageFromGalleryOrCamera(selectedFileOption: AppString.camera, context: context);
                                  navigateToPreviousScreen(context);
                                },
                                noTapTitle: AppString.camera,
                                yesTapTitle: AppString.gallery,
                                context: context);
                          },
                          icon: const FaIcon(
                            FontAwesomeIcons.penToSquare,
                            size: 20,
                          ),
                        ),
                      ),
                    )
                  ],
                )
                    : Container(),
                const SizedBox(height: 20),
                textWidget(title: AppString.description, fontSize: screenWidth(context) * 0.042, fontWeight: FontWeight.w600),
                const SizedBox(height: 10),
                Container(
                  child: textFormFieldBorderWidget(
                    context: context,
                    labelText: AppString.somethingToShare,
                    fontSize: screenWidth(context) * 0.039,
                    textEditingController: communityViewModel.textPostTextController,
                    keyboardType: TextInputType.text,
                    maxLines: 5,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    width: screenWidth(context) * 0.5,
                    height: 40,
                    margin: const EdgeInsets.only(bottom: 50),
                    child: communityViewModel.loading
                        ? loadingWidgetMaker(height: 80)
                        : customElevatedButtonIcon(
                      context: context,
                      label: AppString.uploadPost,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      fontWeight: FontWeight.normal,
                      icon: Icons.file_upload,
                      onPressed: () {
                        communityViewModel.selectedVideoInBytes != null
                            ? communityViewModel.uploadVideoPost(widget.customerUserId, context)
                            : communityViewModel.uploadPost(widget.customerUserId, context);
                      },
                    ),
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

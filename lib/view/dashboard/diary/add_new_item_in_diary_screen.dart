import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/diary/client_diary_view_model.dart';
import '../../widgets/shimmer_widgets/container_shimmer_widget.dart';

class AddNewItemInDiaryScreen extends StatefulWidget {
  final String diaryId, title, imageLink, videoLink, pdfLink, dietActivityReCall, signSymtoms, foodAllowedOrNot, medicalReport, miscellaneousNotes, customerUserId, trainerId;

  const AddNewItemInDiaryScreen({
    super.key,
    required this.diaryId,
    required this.title,
    required this.imageLink,
    required this.videoLink,
    required this.pdfLink,
    required this.dietActivityReCall,
    required this.signSymtoms,
    required this.foodAllowedOrNot,
    required this.medicalReport,
    required this.miscellaneousNotes,
    required this.customerUserId,
    required this.trainerId,
  });

  @override
  State<AddNewItemInDiaryScreen> createState() => _AddNewItemInDiaryScreenState();
}

class _AddNewItemInDiaryScreenState extends State<AddNewItemInDiaryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final clientDiaryViewModel = Provider.of<ClientDiaryViewModel>(context, listen: false);
    await clientDiaryViewModel.initCall(
      diaryId: widget.diaryId,
      title: widget.title,
      imageLink: widget.imageLink,
      videoLink: widget.videoLink,
      pdfLink: widget.pdfLink,
      dietActivityReCall: widget.dietActivityReCall,
      signSymtoms: widget.signSymtoms,
      foodAllowedOrNot: widget.foodAllowedOrNot,
      medicalReport: widget.medicalReport,
      miscellaneousNotes: widget.miscellaneousNotes,
      trainerId: widget.trainerId,
      customerUserId: widget.customerUserId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final clientDiaryViewModel = context.watch<ClientDiaryViewModel>();

    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(
            title: widget.diaryId.isEmpty ? AppString.addDiary : AppString.editDiary,
            fontSize: screenWidth(context) * 0.04,
            fontWeight: FontWeight.w600,
          ),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //  File Section Start
                      widget.diaryId.isNotEmpty
                          ? InkWell(
                        onTap: () => clientDiaryViewModel.selectFile(context),
                        child: clientDiaryViewModel.selectedFileExtension != null
                            ? clientDiaryViewModel.isImageFile()
                            ? kIsWeb
                            ? Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(AppString.fileImage, width: 30),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: screenWidth(context) * 0.7,
                                child: customReadMoreText(
                                  text: clientDiaryViewModel.selectedFileName!,
                                  trimCollapsedText: AppString.readMore,
                                  trimExpandedText: AppString.readLess,
                                  trimLines: 3,
                                  fontSize: screenWidth(context) * 0.035,
                                  fontWeight: FontWeight.w400,
                                  moreStyle: TextStyle(color: AppColors.primaryLightColor),
                                  lessStyle: TextStyle(color: AppColors.primaryLightColor),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.penToSquare,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                            : Image.file(
                          File(clientDiaryViewModel.selectedFilePath!),
                          width: screenWidth(context),
                          height: 150,
                          fit: BoxFit.contain,
                        )
                            : Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(AppString.fileImage, width: 30),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: screenWidth(context) * 0.7,
                                child: customReadMoreText(
                                  text: clientDiaryViewModel.selectedFileName!,
                                  trimCollapsedText: AppString.readMore,
                                  trimExpandedText: AppString.readLess,
                                  trimLines: 3,
                                  fontSize: screenWidth(context) * 0.035,
                                  fontWeight: FontWeight.w400,
                                  moreStyle: TextStyle(color: AppColors.primaryLightColor),
                                  lessStyle: TextStyle(color: AppColors.primaryLightColor),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.penToSquare,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                            : Stack(
                          children: [
                            Card(
                              child: Container(
                                  height: 200,
                                  decoration: BoxDecoration(
                                    color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                                  width: screenWidth(context),
                                  child: widget.pdfLink.isEmpty
                                      ? CachedNetworkImage(
                                    imageUrl: widget.imageLink,
                                    width: MediaQuery.of(context).size.width,
                                    progressIndicatorBuilder: (context, url, downloadProgress) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(horizontal: screenWidth(context) * 0.02),
                                        child: ContainerShimmerWidget(
                                          widthRatio: screenWidth(context),
                                          heightRatio: screenWidth(context) * 0.45,
                                        ),
                                      );
                                    },
                                    errorWidget: (context, url, error) => Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(width: 80, child: Image.asset(AppString.addAnyFileImage)),
                                        textWidget(
                                          title: AppString.addAnyFile,
                                          fontSize: screenWidth(context) * 0.035,
                                          color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  )
                                      : GestureDetector(
                                    onTap: () {
                                      Utils.launchUrlUtils(widget.pdfLink);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(AppString.fileImage, width: 60),
                                          const SizedBox(height: 5),
                                          textWidget(
                                            title: AppString.viewFile,
                                            fontSize: screenWidth(context) * 0.045,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                                    ),
                                  )),
                            ),
                            const Positioned(
                              bottom: 10,
                              right: 10,
                              child: CircleAvatar(
                                radius: 20,
                                child: FaIcon(
                                  FontAwesomeIcons.penToSquare,
                                  color: AppColors.whiteColor,
                                  size: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                          : InkWell(
                        onTap: () => clientDiaryViewModel.selectFile(context),
                        child: clientDiaryViewModel.selectedFileExtension != null
                            ? clientDiaryViewModel.isImageFile()
                            ? kIsWeb
                            ? Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(AppString.fileImage, width: 30),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: screenWidth(context) * 0.7,
                                child: customReadMoreText(
                                  text: clientDiaryViewModel.selectedFileName!,
                                  trimCollapsedText: AppString.readMore,
                                  trimExpandedText: AppString.readLess,
                                  trimLines: 3,
                                  fontSize: screenWidth(context) * 0.035,
                                  fontWeight: FontWeight.w400,
                                  color: null,
                                  moreStyle: TextStyle(color: AppColors.primaryLightColor),
                                  lessStyle: TextStyle(color: AppColors.primaryLightColor),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.penToSquare,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                            : Image.file(
                          width: screenWidth(context),
                          height: 150,
                          fit: BoxFit.contain,
                          File(clientDiaryViewModel.selectedFilePath!),
                        )
                            : Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(AppString.fileImage, width: 30),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: screenWidth(context) * 0.7,
                                child: customReadMoreText(
                                  text: clientDiaryViewModel.selectedFileName!,
                                  trimCollapsedText: AppString.readMore,
                                  trimExpandedText: AppString.readLess,
                                  trimLines: 3,
                                  fontSize: screenWidth(context) * 0.035,
                                  fontWeight: FontWeight.w400,
                                  color: null,
                                  moreStyle: TextStyle(color: AppColors.primaryLightColor),
                                  lessStyle: TextStyle(color: AppColors.primaryLightColor),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.penToSquare,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                            : Card(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.secondaryDarkColor),
                              color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                            width: screenWidth(context),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                textWidget(
                                    title: AppString.addAnyFile,
                                    fontSize: screenWidth(context) * 0.035,
                                    color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
                                    fontWeight: FontWeight.w600),
                                const SizedBox(height: 10),
                                Image.asset(AppString.addAnyFileImage, width: 70),
                              ],
                            ),
                          ),
                        ),
                      ),
                      //  File Section End
                      const SizedBox(height: 5),
                      textWidget(title: AppString.title, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                      const SizedBox(height: 5),
                      textFormFieldBorderWidget(
                        labelText: AppString.enterTitle,
                        hintText: AppString.enterTitle,
                        fontSize: screenWidth(context) * 0.033,
                        context: context,
                        prefixWidget: const Icon(Icons.title),
                        textEditingController: clientDiaryViewModel.textTitleController,
                      ),
                      const SizedBox(height: 15),
                      widget.diaryId.isNotEmpty
                          ? Container()
                          : textFormFieldBorderWidget(
                        labelText: AppString.enterNote,
                        hintText: AppString.enterNoteO,
                        fontSize: screenWidth(context) * 0.033,
                        context: context,
                        prefixWidget: const Icon(Icons.note_alt_outlined),
                        textEditingController: clientDiaryViewModel.noteController,
                      ),
                      const SizedBox(height: 5),
                      clientDiaryViewModel.isDetailsSubmit
                          ? Column(
                        children: [
                          /*  Container(
                                      margin: const EdgeInsets.only(top: 10),
                                      width: screenWidth(context) * 0.5,
                                      child: textWidget(
                                        title: AppString.quote,
                                        fontSize: screenWidth(context) * 0.037,
                                        fontWeight: FontWeight.normal,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    textWidget(
                                      title: AppString.quoteAuth,
                                      fontSize: screenWidth(context) * 0.032,
                                      color: AppColors.greyColor.withOpacity(0.5),
                                      fontWeight: FontWeight.normal,
                                      textAlign: TextAlign.center,
                                    ),
                                    */
                          SizedBox(height: screenWidth(context) * .1),
                          if (clientDiaryViewModel.progressBarValue.toString().isNotEmpty)
                            LinearPercentIndicator(
                              center: textWidget(
                                title: "${clientDiaryViewModel.progressBarValue.toString()}%",
                                fontSize: screenWidth(context) * 0.03,
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                              lineHeight: 16,
                              percent: clientDiaryViewModel.progressBarValue / 100,
                              animation: true,
                              animationDuration: 1000,
                              alignment: MainAxisAlignment.center,
                              backgroundColor: AppColors.primaryLightColor.withValues(alpha: .4),
                              barRadius: const Radius.circular(50),
                              linearGradient: LinearGradient(
                                colors: [
                                  AppColors.primaryLightColor,
                                  AppColors.primaryLightColor.withValues(alpha: .8),
                                  AppColors.primaryLightColor.withValues(alpha: .3),
                                ],
                              ),
                            ),
                        ],
                      )
                          : Container(),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: screenWidth(context),
              height: 45,
              margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
              child: clientDiaryViewModel.isDetailsSubmit
                  ? Container()
                  : customElevatedButtonIcon(
                context: context,
                label: AppString.saveDetails,
                onPressed: () async {
                  clientDiaryViewModel.addNewNotes(
                    diaryId: widget.diaryId,
                    customerUserId: widget.customerUserId,
                    trainerId: widget.trainerId,
                    context: context,
                  );
                },
                backgroundColor: AppColors.primaryLightColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                fontWeight: FontWeight.normal,
                icon: Icons.save,
                iconColor: AppColors.whiteColor,
                textColor: AppColors.whiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

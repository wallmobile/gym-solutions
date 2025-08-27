import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view_model/dashboard/diary/client_diary_view_model.dart';

import '../../../main_common.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/empty_list_widgets.dart';
import '../../../utils/utils.dart';
import '../../widgets/full_screen_image_view_widget.dart';
import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';
import '../../widgets/shimmer_widgets/container_shimmer_widget.dart';
import 'add_new_item_in_diary_screen.dart';

class ClientDiaryScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  const ClientDiaryScreen({
    super.key,
    required this.customerUserId,
    required this.trainerId,
  });

  @override
  State<ClientDiaryScreen> createState() => _ClientDiaryScreenState();
}

class _ClientDiaryScreenState extends State<ClientDiaryScreen> {
  final GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final clientDiaryViewModel = context.watch<ClientDiaryViewModel>();

    return LayoutWidget(
      child: Scaffold(
          appBar: appBarWidget(
            context: context,
            mainWidget: textWidget(title: clientDiaryViewModel.diaryTitleName, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
            elevation: 0,
            icon: Icons.arrow_back_ios_rounded,
            centerTitle: true,
            onPressed: () {
              navigateToPreviousScreen(context);
            },
          ),
          body: clientDiaryViewModel.isDetailsSubmit
              ? const ChallengeDescriptionWidget()
              : Column(
            children: [
              Expanded(
                child: Paginator.listView(
                  key: paginationGlobalKey,
                  pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context),
                  pageItemsGetter: clientDiaryViewModel.listItemsGetter,
                  listItemBuilder: listItemBuilder,
                  loadingWidgetBuilder: () => const ChallengeDescriptionWidget(),
                  errorWidgetBuilder: clientDiaryErrorWidget,
                  emptyListWidgetBuilder: clientDiaryEmptyListWidget,
                  totalItemsGetter: clientDiaryViewModel.totalPagesGetter,
                  pageErrorChecker: clientDiaryViewModel.pageErrorChecker,
                  scrollPhysics: const BouncingScrollPhysics(),
                ),
              ),
            ],
          ),
          floatingActionButton: /*appConfig!.appName == AppString.strongKiddo
              ? Container()
              :*/ extendedFloatingButtonWidget(
              context: context,
              label: AppString.addNote,
              icon: Icons.add,
              iconColor: AppColors.whiteColor,
              backgroundColor: AppColors.primaryLightColor,
              onPressed: () {
                Navigator.push(context, createTransition(AddNewItemInDiaryScreen(
                  diaryId: '',
                  title: '',
                  imageLink: '',
                  videoLink: '',
                  pdfLink: '',
                  dietActivityReCall: '',
                  signSymtoms: '',
                  foodAllowedOrNot: '',
                  medicalReport: '',
                  miscellaneousNotes: '',
                  customerUserId: widget.customerUserId,
                  trainerId: widget.trainerId,
                )))  .then((value) => paginationGlobalKey.currentState
                    ?.changeState(pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context), resetState: true));
              })),
    );
  }

  Widget listItemBuilder(myDiary, int index) {
    final screenWidth = MediaQuery.of(context).size.width;
    final clientDiaryViewModel = context.watch<ClientDiaryViewModel>();

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: isLightMode(context) ? AppColors.whiteColor : AppColors.primaryDarkColor,
      ),
      child: Container(
        padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.primaryLightColor.withValues(alpha: .5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    textWidget(title: myDiary.name!, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600),
                    textWidget(
                        title: "${AppString.uploadedOn} ${myDiary.date!}",
                        fontSize: screenWidth * 0.034,
                        color: isLightMode(context) ? AppColors.greyColor : AppColors.whiteColor,
                        fontWeight: FontWeight.normal),
                  ],
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      /*appConfig!.appName == AppString.strongKiddo
                          ? Container()
                          :*/ PopupMenuButton<(String, String)>(
                              onSelected: (values) {
                                switch (values.$2) {
                                  case 'Edit Diary':

                                    Navigator.push(context, createTransition(AddNewItemInDiaryScreen(
                                      diaryId: myDiary.diaryId!,
                                      title: myDiary.name!,
                                      imageLink: myDiary.imageLink!,
                                      videoLink: myDiary.videoLink!,
                                      pdfLink: myDiary.pDFLink!,
                                      dietActivityReCall: myDiary.dietActivityRecall!,
                                      signSymtoms: myDiary.signSymtoms!,
                                      foodAllowedOrNot: myDiary.foodAllowedOrNot!,
                                      medicalReport: myDiary.medicalReport!!,
                                      miscellaneousNotes: myDiary.miscellaneousNotes!,
                                      customerUserId: widget.customerUserId,
                                      trainerId: widget.trainerId,
                                      // trainerUserId: widget.trainerUserId,
                                    )))
                                        .then((value) => paginationGlobalKey.currentState
                                        ?.changeState(pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context), resetState: true));

                                    break;
                                  case 'Delete Diary':
                                    showDeletePopUp(
                                      context: context,
                                      onConfirm: () {
                                        Navigator.pop(context);
                                        clientDiaryViewModel.deleteDiary(myDiary.diaryId!, paginationGlobalKey, widget.customerUserId, context);
                                      },
                                      onCancel: () {
                                        navigateToPreviousScreen(context);
                                      },
                                      title: AppString.areYouSure,
                                      subTitle: AppString.areYouSureToDeleteNote,
                                    );
                                    break;
                                }
                              },
                              icon: const Icon(Icons.more_horiz, size: 25),
                              itemBuilder: (BuildContext context) {
                                return {(AppString.editDiary, 'Edit Diary'), (AppString.deleteDiary, 'Delete Diary')}.map(((String, String) choice) {
                                  return PopupMenuItem<(String, String)>(
                                    value: choice,
                                    child: textWidget(title: choice.$1, fontSize: screenWidth * 0.038),
                                    // child: Text(choice),
                                  );
                                }).toList();
                              },
                            ),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 5),
            myDiary.videoLink! == ""
                ? Container()
                : GestureDetector(
                    onTap: () {
                      Utils.launchUrlUtils(myDiary.videoLink);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.primaryLightColor.withValues(alpha:.5))),
                      child: Row(
                        children: [
                          Image.asset(AppString.videoImage, width: 30),
                          const SizedBox(width: 10),
                          textWidget(title: AppString.viewFile, fontSize: screenWidth * 0.035, color: AppColors.secondaryColor, fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                  ),
            myDiary.pDFLink! == ""
                ? Container()
                : GestureDetector(
                    onTap: () {
                      Utils.launchUrlUtils(myDiary.pDFLink);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: isLightMode(context) ? AppColors.borderColor : AppColors.primaryLightColor.withValues(alpha: .3))),
                      child: Row(
                        children: [
                          Image.asset(myDiary.pDFLink!.contains(".mp4") ? AppString.videoImage : AppString.pdfImg, width: 30),
                          const SizedBox(width: 10),
                          textWidget(title: AppString.viewFile, fontSize: screenWidth * 0.035, color: AppColors.secondaryColor, fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                  ),
            myDiary.imageLink! == ""
                ? Container()
                : Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        navigateToScreen(context, FullScreenImageViewWidget(imageUrl: myDiary.imageLink));
                      },
                      child: CachedNetworkImage(
                          imageUrl: myDiary.imageLink,
                          width: MediaQuery.of(context).size.width,
                          progressIndicatorBuilder: (context, url, downloadProgress) {
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                              child: ContainerShimmerWidget(widthRatio: screenWidth, heightRatio: screenWidth * 0.45),
                            );
                          },
                          errorWidget: (context, url, error) => const Icon(Icons.error_outline)),
                    ),
                  ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: myDiary.notes.length ?? 0,
              itemBuilder: (context, index) {
                final diaryDetails = myDiary.notes![index];
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        roundCircleProfileWidget(imageUrl: diaryDetails.userProfielPic, width: 35, height: 35),
                        const SizedBox(width: 5),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            textWidget(title: diaryDetails.userName, fontSize: screenWidth * 0.038, fontWeight: FontWeight.w600),
                            SizedBox(
                              width: screenWidth * 0.77,
                              child: textWidget(
                                title: diaryDetails.note.trim().replaceAll('                      ', ' '),
                                fontSize: screenWidth * 0.03,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
            ListTile(
              onTap: () {
                clientDiaryViewModel.noteController.text = "";
                showModalBottomSheet(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  context: context,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) {
                          return DraggableScrollableSheet(
                            expand: false,
                            initialChildSize: 0.7,
                            maxChildSize: 0.9,
                            minChildSize: 0.7,
                            builder: (context, scrollController) => SingleChildScrollView(
                              controller: scrollController,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      alignment: AlignmentDirectional.topCenter,
                                      clipBehavior: Clip.none,
                                      children: [
                                        Positioned(
                                          top: 13,
                                          child: Container(
                                            width: 90,
                                            height: 6,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              color: AppColors.greyColor.withValues(alpha: .3),
                                            ),
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            const SizedBox(
                                              height: 27,
                                            ),
                                            textWidget(title: AppString.addNote, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w500),
                                            Divider(
                                              color: AppColors.greyColor.withValues(alpha: .3),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    textFormFieldBorderWidget(
                                      labelText: AppString.enterNote,
                                      hintText: AppString.enterNote,
                                      fontSize: screenWidth * 0.033,
                                      context: context,
                                      prefixWidget: const Icon(Icons.note_alt_outlined),
                                      autoFocus: true,
                                      textEditingController: clientDiaryViewModel.noteController,
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: SizedBox(
                                            height: 45,
                                            child: SquareFilledButton(
                                              title: AppString.cancel,
                                              borderColor: Colors.redAccent,
                                              color: Colors.transparent,
                                              textColor: Colors.redAccent,
                                              onTap: () {
                                                navigateToPreviousScreen(context);
                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          child: SizedBox(
                                            height: 45,
                                            child: SquareFilledButton(
                                              title: AppString.submit,
                                              onTap: () {
                                                if (clientDiaryViewModel.noteController.text.isEmpty) {
                                                  Utils().toastMessage(message: AppString.enterNote, backgroundColor: Colors.redAccent);
                                                  return;
                                                }
                                                if (myDiary.pDFLink.toString().isNotEmpty) {
                                                  clientDiaryViewModel
                                                      .addNewDiaryDetailsToApi(
                                                          diaryId: myDiary.diaryId,
                                                          customerUserId: widget.customerUserId,
                                                          downloadedFileUrl: myDiary.pDFLink,
                                                          context: context,
                                                          note: clientDiaryViewModel.noteController.text.trim(),
                                                          name: myDiary.name)
                                                      .then((value) => paginationGlobalKey.currentState!.changeState(
                                                          pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context), resetState: true));
                                                } else if (myDiary.imageLink.toString().isNotEmpty) {
                                                  clientDiaryViewModel
                                                      .addNewDiaryDetailsToApi(
                                                          diaryId: myDiary.diaryId,
                                                          customerUserId: widget.customerUserId,
                                                          downloadedFileUrl: myDiary.imageLink,
                                                          context: context,
                                                          note: clientDiaryViewModel.noteController.text.trim(),
                                                          name: myDiary.name)
                                                      .then((value) => paginationGlobalKey.currentState?.changeState(
                                                          pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context), resetState: true));
                                                } else if (myDiary.videoLink.toString().isNotEmpty) {
                                                  clientDiaryViewModel
                                                      .addNewDiaryDetailsToApi(
                                                          diaryId: myDiary.diaryId,
                                                          customerUserId: widget.customerUserId,
                                                          downloadedFileUrl: myDiary.videoLink,
                                                          context: context,
                                                          note: clientDiaryViewModel.noteController.text.trim(),
                                                          name: myDiary.name)
                                                      .then((value) => paginationGlobalKey.currentState!.changeState(
                                                          pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context), resetState: true));
                                                } else {
                                                  clientDiaryViewModel
                                                      .addNewDiaryDetailsToApi(
                                                          diaryId: myDiary.diaryId,
                                                          customerUserId: widget.customerUserId,
                                                          downloadedFileUrl: "",
                                                          context: context,
                                                          note: clientDiaryViewModel.noteController.text.trim(),
                                                          name: myDiary.name)
                                                      .then((value) => paginationGlobalKey.currentState!.changeState(
                                                          pageLoadFuture: (int page) => clientDiaryViewModel.loadClientDiaryDetails(page, widget.customerUserId, context), resetState: true));
                                                }
                                              },
                                            ),
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
              title: textWidget(
                title: AppString.addNote,
                fontSize: screenWidth * 0.035,
                color: AppColors.secondaryColor,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:carbon_icons/carbon_icons.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/classes/classes_view_model.dart';

import '../../../model/dashboard/classes/classes_model.dart';
import '../../widgets/shimmer_widgets/list_tile_shimmer_widget.dart';

class ClassesScreen extends StatefulWidget {
  final String customerUserId, trainerId;

  const ClassesScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<ClassesViewModel>(context, listen: false);
    classesViewModel.context = context;
    await classesViewModel.fetchClassesListApiCall(customerUserId: widget.customerUserId);
  }

  @override
  Widget build(BuildContext context) {
    final classesViewModel = context.watch<ClassesViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.arrow_back_ios,
              )),
          title: textWidget(title: AppString.classes, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              Center(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Center(
                    child: SizedBox(
                      height: 95,
                      width: screenWidth(context),
                      child: DatePicker(
                        DateTime.now(),
                        locale: context.locale.toStringWithSeparator(),
                        initialSelectedDate: classesViewModel.selectedDate,
                        selectionColor: AppColors.primaryLightColor,
                        selectedTextColor: AppColors.whiteColor,
                        dayTextStyle: textStyle(color: getTextColor(context)),
                        dateTextStyle: textStyle(color: getTextColor(context)),
                        monthTextStyle: textStyle(color: getTextColor(context)),
                        daysCount: 7,
                        onDateChange: (date) {
                          setState(() {
                            classesViewModel.selectedDate = date;
                            classesViewModel.fetchClassesListApiCall(customerUserId: widget.customerUserId);
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              classesViewModel.loading
                  ? Expanded(
                    child: ListTileShimmerWidget(
                        widthRatio: screenWidth(context) * 0.3,
                        heightRatio: 10,
                        scrollDirection: Axis.vertical,
                        isMoreIconVisible: true,
                        isTrailingButtonVisible: false,
                      ),
                  )
                  : classesViewModel.classesModel != null && classesViewModel.classesModel!.classList != null && classesViewModel.classesModel!.classList!.isNotEmpty
                      ? Expanded(
                        child: ListView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                            itemCount: classesViewModel.classesModel?.classList?.length ?? 0,
                            itemBuilder: (context, index) {
                              final classesDetails = classesViewModel.classesModel?.classList![index];
                              final classList = classesViewModel.classesModel?.classList!;
                              if (classesDetails != null) {
                                return AppHelper.isClassesSimilarToTraancefit == 1
                                    ? transFitRelatedClassesWidget(classesDetails, classList) // users can book one or 2 classes in a day
                                    : OurFitRelatedClassesWidget(classesDetails: classesDetails, customerUserId: widget.customerUserId); // users can book multiple classes
                              }
                              return SizedBox.shrink();
                            },
                          ),
                      )
                      : Expanded(child: EmptyWidget(title: AppString.noDataFound))
            ],
          ),
        ),
      ),
    );
  }

  Widget transFitRelatedClassesWidget(classesDetails,classList) {
    final classesViewModel = context.watch<ClassesViewModel>();
    return Container(
      margin: const EdgeInsets.only(bottom: 10, left: 5, right: 5),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      decoration: BoxDecoration(
          color: isLightMode(context) ? AppColors.whiteColor : AppColors.secondaryDarkColor,
          boxShadow: [
            BoxShadow(
              color: isLightMode(context) ? AppColors.borderColor.withValues(alpha: .7) : AppColors.secondaryDarkColor,
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            )
          ],
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(""),
              Wrap(
                spacing: 3.0,
                children: classesDetails!.trainer!.map<Widget>((trainer) {
                  return roundCircleProfileWidget(imageUrl: trainer.trainerProfilePic!, width: 40, height: 40);
                }).toList(),
              )
            ],
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textWidget(title: classesDetails!.className, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.access_time, size: 16, color: AppColors.primaryLightColor),
                      const SizedBox(width: 2),
                      textWidget(title: "${classesDetails.startTime} - ${classesDetails.endTime}", fontSize: screenWidth(context) * 0.035, fontWeight: FontWeight.w500, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    classesDetails.showBook == "1" ? // If showBook is equal to "1"
                    Container(
                      child: classesDetails.showCancelAttended == "1" ? // If showCancelAttended is equal to "1"
                      Column(
                        children: [
                          classesDetails.isRequested == "1" ?
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              labelWidget(
                                width: 75,
                                title: classesDetails.requestStatus,
                                fontSize: 10,
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.w600,
                                padding: const EdgeInsets.symmetric(vertical: 2),
                                decoration: BoxDecoration(color: AppColors.greenColor, borderRadius: BorderRadius.circular(1)),
                              ),
                            ],
                          ) : Container(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: 20,
                                margin: const EdgeInsets.only(top: 5),
                                child: customElevatedButton(
                                    label: AppString.cancel,
                                    context: context,
                                    fontSize: screenWidth(context) * 0.027,
                                    backgroundColor: AppColors.redColor,
                                    fontWeight: FontWeight.w600,
                                    onPressed: () {
                                                  classesViewModel.cancelClass(
                                                    className: classesDetails.className!,
                                                    customerUserId: widget.customerUserId,
                                                    classId: classesDetails.classId!,
                                                    subscriptionId: classesDetails.subscriptionId!,
                                                    context: context
                                                  );
                                                }
                                ),
                              ),
                            ],
                          )
                        ],
                      ) :
                      (classesViewModel.getSlotsRemaining(totalCapacity: classesDetails.totalCapacity!, totalEnrolled: classesDetails.totalEnrolled!,) > 0 ?
                      // classesViewModel.checkRequestedClasses(classesDetails,classList) >= 2 ?
                      classesViewModel.checkRequestedClasses(
                        classesDetails,
                        classList,
                      ) >= (AppHelper.canBookOneClassInADay == 0 ? 2 : 1) ? // 1 only for fit for life for others 2
                      labelWidget(
                        width: 75,
                        title: AppString.richLimit,
                        fontSize: 10,
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w600,
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        decoration: BoxDecoration(color: AppColors.secondaryColor, borderRadius: BorderRadius.circular(1)),
                      )  :
                      SizedBox(
                        height: 25,
                        child: customElevatedButton(
                            label: AppString.bookNow,
                            fontSize: screenWidth(context) * 0.027,
                            context: context,
                            backgroundColor: AppColors.secondaryColor,
                            fontWeight: FontWeight.w600,
                            onPressed: () {
                              classesViewModel.bookClass(classId: classesDetails.classId!, isAttendanceMarked: classesDetails.showCancelAttended!,customerUserId: widget.customerUserId,context: context);
                            }
                        ),
                      ) : Container()
                      ),
                    ) :
                    labelWidget( // If showBook is not equal to "1"
                      width: 80,
                      title: AppString.classIsFull,
                      fontSize: 10,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(color: AppColors.greenColor, borderRadius: BorderRadius.circular(1)),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

}

class OurFitRelatedClassesWidget extends StatelessWidget {
  final ClassList classesDetails;
  final String customerUserId;

  const OurFitRelatedClassesWidget({super.key, required this.classesDetails, required this.customerUserId});

  @override
  Widget build(BuildContext context) {
    final classesViewModel = context.watch<ClassesViewModel>();
    return Stack(
      children: [
        ShadowContainer(
          borderRadius: 10,
          padding: EdgeInsets.all(12),
          margin: EdgeInsets.only(bottom: 14),
          blurRadius: 1,
          spreadRadius: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      classesDetails.className ?? "",
                      style: textStyle(fontWeight: FontWeight.w600, fontSize: 16),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.access_time, size: 16, color: AppColors.primaryLightColor),
                        const SizedBox(width: 2),
                        textWidget(title: "${classesDetails.startTime} - ${classesDetails.endTime}", fontSize: screenWidth(context) * 0.035, fontWeight: FontWeight.w500, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TagWidget(
                      title: "Available slots : ${classesDetails.available}",
                      backgroundColor: AppColors.secondaryColor,
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    classesDetails.showBook == "1"
                        ? // If showBook is equal to "1"
                        Container(
                            child: classesDetails.showCancelAttended == "1"
                                ? // If showCancelAttended is equal to "1"
                                OutlinedButton(
                                    onPressed: () {
                                      showDeletePopUp(
                                        context: context,
                                        onConfirm: () {
                                          classesViewModel.cancelClass(
                                            className: classesDetails.className!,
                                            customerUserId: customerUserId,
                                            classId: classesDetails.classId!,
                                            subscriptionId: classesDetails.subscriptionId!,
                                            context: context,
                                          );
                                          navigateToPreviousScreen(navigatorKey.currentContext ?? context);
                                        },
                                        onCancel: () {
                                          navigateToPreviousScreen(context);
                                        },
                                        icon: CarbonIcons.events_alt,
                                        title: 'Cancel Class',
                                        subTitle: "Are you sure you want to cancel the booked class?",
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide(color: AppColors.redCherry),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(24),
                                        side: BorderSide(color: AppColors.redCherry),
                                      ),
                                    ),
                                    child: Text(
                                      AppString.cancel,
                                      style: textStyle(fontWeight: FontWeight.w600, color: AppColors.redCherry, fontSize: 11),
                                    ),
                                  )
                                : (classesViewModel.getSlotsRemaining(totalCapacity: classesDetails.totalCapacity!, totalEnrolled: classesDetails.totalEnrolled!) > 0
                                    ? SizedBox(
                                        height: 40,
                                        width: 100,
                                        child: SquareFilledButton(
                                          padding: EdgeInsets.zero,
                                          borderRadius: 20,
                                          onTap: () {
                                            classesViewModel.bookClass(
                                              classId: classesDetails.classId!,
                                              isAttendanceMarked: classesDetails.showCancelAttended!,
                                              customerUserId: customerUserId,
                                              context: context,
                                            );
                                          },
                                          title: AppString.bookNow,
                                        ),
                                      )
                                    : Container()),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              )
            ],
          ),
        ),
        if (classesDetails.showCancelAttended == "1")
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: Text(
                AppString.booked,
                style: textStyle(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 14),
              ),
            ),
          )
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/drop_down_with_title.dart';

import '../../../../model/dashboard/new_workout/customer_workout_exercise.dart';
import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';
import '../../../../view_model/dashboard/new_workout/workout_view_model.dart';

class AddMoreSetsBottomSheet extends StatefulWidget {
  final String customerWorkoutExerciseId;
  final String customerWorkoutId;
  final CustomerWorkoutExercise customerWorkoutExercise;
  final bool isComingFromExercise;

  const AddMoreSetsBottomSheet({
    super.key,
    required this.customerWorkoutExerciseId,
    required this.customerWorkoutId,
    required this.customerWorkoutExercise,
    this.isComingFromExercise = false,
  });

  @override
  State<AddMoreSetsBottomSheet> createState() => _AddMoreSetsBottomSheetState();
}

class _AddMoreSetsBottomSheetState extends State<AddMoreSetsBottomSheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    await classesViewModel.fetchPreviousRecordExercise(
      context: context,
      customerWorkoutExerciseId: widget.customerWorkoutExerciseId,
      customerWorkoutId: widget.customerWorkoutId,
    );
    classesViewModel.selectSetTypeDropDown = null;
    if (widget.isComingFromExercise && !widget.customerWorkoutExercise.isMyExercise) {
      classesViewModel.addMoreSet(customerWorkoutExercise: widget.customerWorkoutExercise);
    }
  }

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        ),
        child: workoutTrackerViewModel.isSetLoading
            ? SingleChildScrollView(
                child: Column(
                  children: [
                    ShimmerContainer(height: 200, width: screenWidth(context) * .7),
                    const SizedBox(height: 16),
                    const SizedBox(height: 16),
                    const ListTileShimmer(itemCount: 2),
                    const SizedBox(height: 16),
                    ShimmerContainer(height: 48, width: screenWidth(context) * .7),
                  ],
                ),
              )
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 3,
                      width: 96,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey.shade300,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        textWidget(
                          title: workoutTrackerViewModel.exerciseDetails?.customerWorkoutExercise ?? '',
                          fontSize: screenWidth(context) * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 7),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                          decoration: BoxDecoration(color: AppColors.instance.shadowColor, borderRadius: BorderRadius.circular(2)),
                          child: textWidget(
                            title: workoutTrackerViewModel.exerciseDetails?.customerWorkoutExerciseBodyPart ?? 'NA',
                            fontSize: screenWidth(context) * 0.03,
                            color: AppColors.instance.textColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    if (workoutTrackerViewModel.exerciseDetails != null)
                      ImageTile(
                        image: widget.customerWorkoutExercise.imageUrl,
                        width: screenWidth(context),
                        height: screenHeight(context) * .4,
                        fit: BoxFit.fitHeight,
                      ),
                    const SizedBox(height: 24),
                    if (widget.customerWorkoutExercise.exerciseNotes.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppString.note,
                                style: textStyleWidget(screenWidth(context) * .025, AppColors.secondaryColor, FontWeight.w500),
                              ),
                              TextSpan(
                                text: widget.customerWorkoutExercise.exerciseNotes ?? '',
                                style: textStyleWidget(screenWidth(context) * .025, Colors.black87, FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    if (widget.customerWorkoutExercise.isMyExercise) ...[
                      TitleDropDown(
                        list: workoutTrackerViewModel.selectSetTypeDropDownList,
                        title: AppString.selectSetType,
                        hintText: AppString.selectSetType,
                        dropDownValue: workoutTrackerViewModel.selectSetTypeDropDown,
                        onChanged: (newValue) {
                          workoutTrackerViewModel.selectSetTypeDropDownChanged(newValue, widget.customerWorkoutExercise);
                          widget.customerWorkoutExercise.setType = workoutTrackerViewModel.selectSetTypeDropDown?.value ?? '1';
                          setState(() {});
                        },
                      ),
                      const SizedBox(height: 12)
                    ],
                    if (workoutTrackerViewModel.previousExerciseDetails != null && workoutTrackerViewModel.previousExerciseDetails!.currentRecordLogs.isNotEmpty)
                      ListView.builder(
                        itemCount: workoutTrackerViewModel.previousExerciseDetails?.currentRecordLogs.length,
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(4),
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final model = workoutTrackerViewModel.previousExerciseDetails?.currentRecordLogs[index];
                          bool isLast = (workoutTrackerViewModel.previousExerciseDetails != null && workoutTrackerViewModel.previousExerciseDetails!.currentRecordLogs.length - 1 == index);
                          return ListTile(
                            leading: Text(
                              "${index + 1}",
                              style: textStyle(color: AppColors.secondaryColor, fontWeight: FontWeight.w600),
                            ),
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            horizontalTitleGap: 0,
                            minLeadingWidth: 18,
                            title: SetTile(
                              workoutSet: model!,
                              setType: widget.customerWorkoutExercise.setType,
                              isLast: isLast,
                              prev: workoutTrackerViewModel.previousExerciseDetails!,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (!model.isSelected && model.isValid /*&& !widget.isComingFromExercise*/) {
                                      workoutTrackerViewModel.startAndCheckout(
                                        context: context,
                                        model: model,
                                        customerWorkoutExercise: widget.customerWorkoutExercise,
                                      );
                                    }
                                    FocusManager.instance.primaryFocus?.unfocus();
                                  },
                                  child: Icon(Icons.check_circle, color: model.isSelected ? Colors.green : Colors.grey.shade400, size: 22),
                                ),
                                const SizedBox(width: 14),
                                GestureDetector(
                                  onTap: model.isSelected
                                      ? () {
                                          showDeletePopUp(
                                            context: context,
                                            onConfirm: () {
                                              workoutTrackerViewModel.recordeExerciseDelete(context: context, recordId: model.recordId).then(
                                                (value) {
                                                  Navigator.pop(context);
                                                  workoutTrackerViewModel.noOfSetsForAddedSet(widget.customerWorkoutExercise, false);
                                                  setState(() {
                                                    workoutTrackerViewModel.previousExerciseDetails?.currentRecordLogs.remove(model);
                                                  });
                                                },
                                              );
                                            },
                                            onCancel: () {
                                              Navigator.pop(context);
                                            },
                                            title: AppString.deleteSet,
                                            subTitle: AppString.deleteSetMessage,
                                          );
                                        }
                                      : () {},
                                  child: SvgPicture.asset(
                                    AppString.deleteSvg,
                                    colorFilter: ColorFilter.mode(model.isSelected ? Colors.redAccent : Colors.transparent, BlendMode.srcIn),
                                    width: 22,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SquareFilledButton(
                        onTap: () {
                          workoutTrackerViewModel.addMoreSet(customerWorkoutExercise: widget.customerWorkoutExercise);
                        },
                        title: AppString.addNewSets,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Future.delayed(const Duration(milliseconds: 100));
                        showModalBottomSheet(
                          context: context,
                          barrierColor: AppColors.instance.shadowColor,
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
                          builder: (context) => ViewMoreBottomSheet(
                            customerWorkoutExercise: widget.customerWorkoutExercise,
                          ),
                          isScrollControlled: true,
                          enableDrag: true,
                          isDismissible: true,
                          backgroundColor: Colors.transparent,
                        );
                      },
                      style: TextButton.styleFrom(
                        surfaceTintColor: AppColors.secondaryColor,
                        overlayColor: AppColors.secondaryColor,
                      ),
                      child: Text(
                        AppString.viewMore,
                        style: textStyleWidget(screenWidth(context) * .03, AppColors.secondaryColor, FontWeight.w500).copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.secondaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class ViewMoreBottomSheet extends StatefulWidget {
  final CustomerWorkoutExercise customerWorkoutExercise;
  const ViewMoreBottomSheet({super.key, required this.customerWorkoutExercise});

  @override
  State<ViewMoreBottomSheet> createState() => _ViewMoreBottomSheetState();
}

class _ViewMoreBottomSheetState extends State<ViewMoreBottomSheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    await classesViewModel.fetchSingleWorkout(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();

    return DraggableScrollableSheet(
      initialChildSize: .95,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController scrollController) {
        return Column(
          children: [
            SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                navigateToPreviousScreen(context);
              },
              child: CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.primaryLightColor,
                child: Icon(
                  Icons.close,
                  color: AppColors.whiteColor,
                  size: 16,
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Container(
                decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor, borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: workoutTrackerViewModel.isSetLoading
                    ? SingleChildScrollView(
                        child: Column(
                          children: [
                            ShimmerContainer(height: 200, width: screenWidth(context) * .7),
                            const SizedBox(height: 16),
                            const SizedBox(height: 16),
                            const ListTileShimmer(itemCount: 2),
                            const SizedBox(height: 16),
                            ShimmerContainer(height: 48, width: screenWidth(context) * .7),
                          ],
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 3,
                              width: 96,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.grey.shade300,
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (workoutTrackerViewModel.exerciseDetails != null)
                              ListTile(
                                leading: SizedBox(width: 55, child: ImageTile(image: widget.customerWorkoutExercise.imageUrl)),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                                dense: true,
                                title: textWidget(title: workoutTrackerViewModel.exerciseDetails?.customerWorkoutExercise ?? '', fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w600),
                                subtitle: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                                      decoration: BoxDecoration(color: AppColors.instance.shadowColor, borderRadius: BorderRadius.circular(2)),
                                      child: textWidget(
                                          title: workoutTrackerViewModel.exerciseDetails?.customerWorkoutExerciseBodyPart ?? '',
                                          fontSize: screenWidth(context) * 0.02,
                                          fontWeight: FontWeight.w500,
                                          overflow: TextOverflow.ellipsis),
                                    ),
                                  ],
                                ),
                                trailing: SvgPicture.asset(
                                  AppString.scaleSvg,
                                  width: 24,
                                  colorFilter: ColorFilter.mode(AppColors.secondaryColor, BlendMode.srcIn),
                                ),
                              ),
                            if (widget.customerWorkoutExercise.exerciseNotes.isNotEmpty) ...[
                              const SizedBox(height: 16),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: AppString.note,
                                        style: textStyleWidget(screenWidth(context) * .025, AppColors.secondaryColor, FontWeight.w500),
                                      ),
                                      TextSpan(
                                        text: widget.customerWorkoutExercise.exerciseNotes ?? '',
                                        style: textStyleWidget(screenWidth(context) * .025, Colors.black87, FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            if (widget.customerWorkoutExercise.isMyExercise) ...[
                              TitleDropDown(
                                list: workoutTrackerViewModel.selectSetTypeDropDownList,
                                title: AppString.selectSetType,
                                hintText: AppString.selectSetType,
                                dropDownValue: workoutTrackerViewModel.selectSetTypeDropDown,
                                onChanged: (newValue) {
                                  workoutTrackerViewModel.selectSetTypeDropDownChanged(newValue, widget.customerWorkoutExercise);
                                  widget.customerWorkoutExercise.setType = workoutTrackerViewModel.selectSetTypeDropDown?.value ?? '1';
                                  setState(() {});
                                },
                              ),
                            ],
                            if (workoutTrackerViewModel.previousExerciseDetails != null && workoutTrackerViewModel.previousExerciseDetails!.currentRecordLogs.isNotEmpty)
                              ListView.builder(
                                itemCount: workoutTrackerViewModel.previousExerciseDetails?.currentRecordLogs.length,
                                shrinkWrap: true,
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final model = workoutTrackerViewModel.previousExerciseDetails?.currentRecordLogs[index];
                                  bool isLast = (workoutTrackerViewModel.previousExerciseDetails != null && workoutTrackerViewModel.previousExerciseDetails!.currentRecordLogs.length - 1 == index);
                                  return ListTile(
                                    leading: textWidget(
                                      title: "${AppString.set.toUpperCase()} ${index + 1}",
                                      fontSize: screenWidth(context) * .03,
                                      color: AppColors.secondaryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    dense: true,
                                    title: SetTile(
                                      workoutSet: model!,
                                      setType: widget.customerWorkoutExercise.setType,
                                      isLast: isLast,
                                      prev: workoutTrackerViewModel.previousExerciseDetails!,
                                    ),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            if (!model.isSelected && model.isValid /*&& !widget.isComingFromExercise*/) {
                                              workoutTrackerViewModel.startAndCheckout(context: context, model: model, customerWorkoutExercise: widget.customerWorkoutExercise);
                                            }
                                            FocusManager.instance.primaryFocus?.unfocus();
                                          },
                                          child: Icon(Icons.check_circle, color: model.isSelected ? Colors.green : Colors.grey.shade400, size: 22),
                                        ),
                                        const SizedBox(width: 14),
                                        GestureDetector(
                                          onTap: model.isSelected
                                              ? () {
                                                  showDeletePopUp(
                                                    context: context,
                                                    onConfirm: () {
                                                      workoutTrackerViewModel.recordeExerciseDelete(context: context, recordId: model.recordId).then(
                                                        (value) {
                                                          Navigator.pop(context);
                                                          workoutTrackerViewModel.noOfSetsForAddedSet(widget.customerWorkoutExercise, false);
                                                          setState(() {
                                                            workoutTrackerViewModel.previousExerciseDetails?.currentRecordLogs.remove(model);
                                                          });
                                                        },
                                                      );
                                                    },
                                                    onCancel: () {
                                                      Navigator.pop(context);
                                                    },
                                                    title: AppString.deleteSet,
                                                    subTitle: AppString.deleteSetMessage,
                                                  );
                                                }
                                              : () {},
                                          child: SvgPicture.asset(
                                            AppString.deleteSvg,
                                            colorFilter: ColorFilter.mode(model.isSelected ? Colors.redAccent : Colors.transparent, BlendMode.srcIn),
                                            width: 22,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            const SizedBox(height: 24),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: SquareFilledButton(
                                onTap: () {
                                  workoutTrackerViewModel.addMoreSet(customerWorkoutExercise: widget.customerWorkoutExercise);
                                },
                                title: AppString.addMoreSets,
                              ),
                            ),
                            const SizedBox(height: 24),
                            textWidget(
                              title: workoutTrackerViewModel.exerciseDetails?.customerWorkoutExercise ?? '',
                              fontSize: screenWidth(context) * .034,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                              decoration: BoxDecoration(color: AppColors.instance.shadowColor, borderRadius: BorderRadius.circular(2)),
                              child: textWidget(
                                title: workoutTrackerViewModel.exerciseDetails?.customerWorkoutExerciseBodyPart ?? '',
                                fontSize: screenWidth(context) * 0.02,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ImageTile(
                              image: widget.customerWorkoutExercise.imageUrl,
                              width: screenWidth(context),
                              height: screenHeight(context) * .4,
                              fit: BoxFit.fitHeight,
                            ),
                            const SizedBox(height: 14),
                            if (workoutTrackerViewModel.singleExerciseDetails?.exerciseInstructions != null && workoutTrackerViewModel.singleExerciseDetails!.exerciseInstructions.isNotEmpty)
                              Html(
                                data: workoutTrackerViewModel.singleExerciseDetails?.exerciseInstructions,
                                shrinkWrap: true,
                                style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.small, textAlign: TextAlign.center)},
                              ),
                            if (workoutTrackerViewModel.singleExerciseDetails?.exerciseDescription != null && workoutTrackerViewModel.singleExerciseDetails!.exerciseDescription.isNotEmpty)
                              Html(
                                data: workoutTrackerViewModel.singleExerciseDetails?.exerciseDescription,
                                shrinkWrap: true,
                                style: {"p": Style(fontWeight: FontWeight.w500, fontSize: FontSize.small, textAlign: TextAlign.center)},
                              ),
                          ],
                        ),
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

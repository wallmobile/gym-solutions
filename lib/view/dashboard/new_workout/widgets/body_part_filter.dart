import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../utils/app_colors.dart';
import '../../../../view_model/dashboard/new_workout/workout_view_model.dart';

void showBodyPartFilterBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    backgroundColor: Colors.transparent,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    isScrollControlled: true,
    isDismissible: true,
    builder: (context) {
      return const BodyPartFilterSheet();
    },
  );
}

class BodyPartFilterSheet extends StatefulWidget {
  const BodyPartFilterSheet({super.key});

  @override
  State<BodyPartFilterSheet> createState() => _BodyPartFilterSheetState();
}

class _BodyPartFilterSheetState extends State<BodyPartFilterSheet> with SingleTickerProviderStateMixin {
  String errorString = '';

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return DraggableScrollableSheet(
      initialChildSize: .7,
      maxChildSize: .7,
      expand: true,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.instance.whiteBlack,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 4,
                width: 70,
                margin: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: AppColors.instance.shadowColor,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  textWidget(title: AppString.selectBodyPart, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
                  TextButton(
                    onPressed: () {
                      workoutTrackerViewModel.resetBodyPartFilter();
                    },
                    style: TextButton.styleFrom(
                      surfaceTintColor: AppColors.secondaryColor,
                      overlayColor: AppColors.secondaryColor,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          CupertinoIcons.refresh,
                          color: AppColors.secondaryColor,
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        textWidget(
                          title: AppString.reset,
                          fontSize: screenWidth(context) * .035,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondaryColor,
                        ),
                        const SizedBox(width: 3),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => const Divider(height: 1),
                  itemCount: workoutTrackerViewModel.allBodyPart.length,
                  padding: const EdgeInsets.only(left: 10),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final model = workoutTrackerViewModel.allBodyPart[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          model.isSelected = !model.isSelected;
                          errorString = '';
                        });
                        workoutTrackerViewModel.selectBodyPartFilter(model);
                      },
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        color: AppColors.instance.whiteBlack,
                        child: ListTile(
                          trailing: model.isSelected ? Icon(Icons.check_circle, color: AppColors.secondaryColor, size: 24) : const Icon(Icons.check, color: Colors.grey, size: 20),
                          contentPadding: EdgeInsets.zero,
                          horizontalTitleGap: 4,
                          dense: true,
                          title: Text(
                            model.displayLocaleName,
                            style: textStyle(
                              fontSize: screenWidth(context) * .03,
                              color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                              fontWeight: model.isSelected ? FontWeight.w600 : FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                height: 48,
                margin: const EdgeInsets.fromLTRB(40, 0, 40, 0),
                child: SquareFilledButton(
                  title: AppString.applyFilter,
                  color: AppColors.secondaryColor,
                  onTap: () {
                    setState(() {
                      errorString = '';
                    });
                    if (workoutTrackerViewModel.allBodyPart.any((element) => element.isSelected)) {
                      Navigator.pop(context);
                      workoutTrackerViewModel.exercisesList.clear();
                      workoutTrackerViewModel.exerciseData = null;
                      workoutTrackerViewModel.pageNo = 1;
                      workoutTrackerViewModel.fetchExerciseApi(context: context);
                      bool b = workoutTrackerViewModel.filters.any((element) => element.isSelected);
                      workoutTrackerViewModel.refreshFilters(exerciseType: b);
                      workoutTrackerViewModel.applyFilter('bodyPart');
                    } else {
                      setState(() {
                        errorString = AppString.selectOptionMsg;
                      });
                    }
                  },
                ),
              ),
              if (errorString.isNotEmpty) ...[
                const SizedBox(height: 10),
                textWidget(title: errorString, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500, color: Colors.redAccent),
              ],
              const SizedBox(height: 20)
            ],
          ),
        );
      },
    );
  }
}

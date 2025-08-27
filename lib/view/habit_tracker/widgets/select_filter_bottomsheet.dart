import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../../view_model/habit_tracker/habit_tracker_view_model.dart';


void showHabitFilterBottomSheet(BuildContext context){
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16))),
    isScrollControlled: true,
    isDismissible: true,
    builder: (context) {
      return const HabitFilterBottomSheet();
    },
  );
}

class HabitFilterBottomSheet extends StatefulWidget {
  const HabitFilterBottomSheet({super.key});

  @override
  State<HabitFilterBottomSheet> createState() => _HabitFilterBottomSheetState();
}

class _HabitFilterBottomSheetState extends State<HabitFilterBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, top: 10, right: 16),
      decoration: const BoxDecoration(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 6,
            width: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: AppColors.instance.shadowColor
            ),
          ),
          const SizedBox(height: 14),
          textWidget(title: AppString.applyFilter, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 16),
          CheckboxListTile(
            dense: true,
            checkColor: AppColors.whiteColor,
            activeColor: AppColors.secondaryColor,
            checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            contentPadding: EdgeInsets.zero,
            hoverColor: AppColors.secondaryColor.withValues(alpha:.1),
            value: habitTrackerModel.showCompleted,
            onChanged: (value) => habitTrackerModel.showCompletedToggle(),
            title: textWidget(title: AppString.showComplete, fontSize: screenWidth(context) * .03),
          ),
          const SizedBox(height: 14),
          CheckboxListTile(
            dense: true,
            checkColor: AppColors.whiteColor,
            activeColor: AppColors.secondaryColor,
            checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            contentPadding: EdgeInsets.zero,
            hoverColor: AppColors.secondaryColor.withValues(alpha:.1),
            value: habitTrackerModel.showSkipped,
            onChanged: (value) => habitTrackerModel.showSkippedToggle(),
            title: textWidget(title: AppString.showSkipped, fontSize: screenWidth(context) * .03),
          ),
          const SizedBox(height: 20)
        ],
      ),
    );
  }
}

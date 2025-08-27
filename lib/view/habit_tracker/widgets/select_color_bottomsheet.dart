import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_colors.dart';
import '../../../view_model/habit_tracker/habit_tracker_view_model.dart';


void showColorBottomSheet(BuildContext context){
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16))),
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    builder: (context) {
      return const SelectColorBottomsheet();
    },
  );
}

class SelectColorBottomsheet extends StatefulWidget {
  const SelectColorBottomsheet({super.key});

  @override
  State<SelectColorBottomsheet> createState() => _SelectColorBottomsheetState();
}

class _SelectColorBottomsheetState extends State<SelectColorBottomsheet> {
  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom,top: 16),
      width: double.maxFinite,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 8,
            width: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.grey.shade400
            ),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 8,
            children: [
              for (int i = 0; i < habitTrackerModel.colors.length; i++) ...[
                InkWell(
                  onTap: () {
                    habitTrackerModel.selectColorFromList(i);
                    Navigator.pop(context);
                  },
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: habitTrackerModel.colors[i].color,
                      border: habitTrackerModel.colors[i].isCheckSelected ? Border.all(color: habitTrackerModel.colors[i].color) : null,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: habitTrackerModel.colors[i].isCheckSelected ? const Icon(Icons.check, size: 24, color: Colors.white) : null,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}

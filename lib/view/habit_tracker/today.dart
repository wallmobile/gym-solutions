import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/habit_tracker/widgets/select_filter_bottomsheet.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/habit_tracker/habit_tracker_view_model.dart';
import '../dashboard/new_workout/widgets/empty_widget.dart';
import '../dashboard/new_workout/widgets/square_filled_button.dart';
import 'habit_calender_screen.dart';
import 'habit_tracker_screen.dart';

class Today extends StatefulWidget {
  const Today({super.key});

  @override
  State<Today> createState() => _TodayState();
}

class _TodayState extends State<Today> {
  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    final size = MediaQuery.of(context).size;
    return habitTrackerModel.isTodayLoading
        ? const HabitShimmer()
        : Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (habitTrackerModel.isListEmpty) ...[
                    EmptyWidget(title: AppString.noDataFound, imageSvg: AppString.noDataSvg),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 40,
                      width: screenWidth(context) * .5,
                      child: SquareFilledButton(
                        onTap: () {
                          habitTrackerModel.navigateToCreateHabit(context);
                        },
                        title: AppString.addNewHabit,
                      ),
                    ),
                  ],
                  if (habitTrackerModel.todayHabitList.isNotEmpty) ...[
                    if (habitTrackerModel.completedHabitList.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: SizedBox(
                                    width: screenWidth(context) * .6,
                                    child: LinearProgressIndicator(
                                      borderRadius: BorderRadius.circular(8),
                                      value: habitTrackerModel.todayCompleted / (habitTrackerModel.todayRemained + habitTrackerModel.todayCompleted),
                                      backgroundColor: Colors.grey[300],
                                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        if (habitTrackerModel.completedHabitList.isNotEmpty) ...[
                                          TextSpan(
                                            text: "${habitTrackerModel.todayCompleted} ",
                                            style: textStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
                                          ),
                                          TextSpan(
                                            text: AppString.completed,
                                            style: textStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.instance.antiScaffoldColor.withValues(alpha:0.8)),
                                          ),
                                        ],
                                        if (habitTrackerModel.skippedHabitList.isNotEmpty) ...[
                                          if (habitTrackerModel.completedHabitList.isNotEmpty)
                                            TextSpan(
                                              text: "  |  ",
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.instance.textColor.withValues(alpha:0.8),
                                              ),
                                            ),
                                          TextSpan(
                                            text: "${habitTrackerModel.todaySkipped} ",
                                            style: textStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondaryColor,
                                            ),
                                          ),
                                          TextSpan(
                                            text: AppString.skipped,
                                            style: textStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.instance.textColor.withValues(alpha:0.8)),
                                          ),
                                        ]
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              showHabitFilterBottomSheet(context);
                            },
                            child: const Icon(Icons.more_horiz_outlined, size: 30),
                          ),
                        ],
                      ),
                    const SizedBox(height: 16),
                    ListView.separated(
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemCount: habitTrackerModel.remainedHabitList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final habit = habitTrackerModel.remainedHabitList[index];
                        return GestureDetector(
                          onTap: () {
                            navigateToScreen(context, HabitCalenderScreen(habit: habit));
                          },
                          child: Slidable(
                            endActionPane: ActionPane(
                              dragDismissible: true,
                              motion: const StretchMotion(),
                              children: [
                                SlidableAction(
                                  backgroundColor: Colors.redAccent,
                                  onPressed: (context) {
                                    habitTrackerModel.skipHabit(habit);
                                  },
                                  padding: EdgeInsets.zero,
                                  icon: Icons.close,
                                  label: AppString.skip,
                                ),
                                SlidableAction(
                                  backgroundColor: Colors.redAccent,
                                  onPressed: (ctx) {
                                    showDeletePopUp(
                                      context: context,
                                      onConfirm: () {
                                        habitTrackerModel.deleteHabit(context: context, habitId: habit.habitId, isFromToday: true);
                                      },
                                      onCancel: () {
                                        Navigator.pop(context);
                                      },
                                      title: AppString.deleteHabitTitleMsg,
                                      subTitle: AppString.deleteHabitSubTitleMsg,
                                    );
                                  },
                                  padding: EdgeInsets.zero,
                                  icon: Icons.delete_outline,
                                  label: AppString.delete,
                                ),
                              ],
                            ),
                            startActionPane: ActionPane(
                              motion: const StretchMotion(),
                              children: [
                                SlidableAction(
                                  backgroundColor: Colors.green,
                                  onPressed: (context) {
                                    habitTrackerModel.completeHabit(habit);
                                  },
                                  icon: Icons.check,
                                  label: AppString.complete,
                                ),
                              ],
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                              alignment: Alignment.centerLeft,
                              width: size.width,
                              decoration: BoxDecoration(
                                color: habit.hexToColor.withValues(alpha:.1),
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  width: 0.4,
                                  color: AppColors.instance.textColor.withValues(alpha:0.3),
                                  strokeAlign: BorderSide.strokeAlignInside,
                                ),
                              ),
                              child: Text(
                                habit.habitName,
                                style: textStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  color: AppColors.instance.textColor,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    if (habitTrackerModel.showCompleted)
                      ListView.separated(
                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                        itemCount: habitTrackerModel.completedHabitList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final habit = habitTrackerModel.completedHabitList[index];
                          return GestureDetector(
                            onTap: () {
                              navigateToScreen(context, HabitCalenderScreen(habit: habit));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
                              alignment: Alignment.centerLeft,
                              width: size.width,
                              decoration: BoxDecoration(
                                color: AppColors.instance.tabBackgroundColor,
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  width: 0.4,
                                  color: AppColors.greyColor.withValues(alpha:0.5),
                                  strokeAlign: BorderSide.strokeAlignInside,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    habit.habitName,
                                    style: textStyle(fontWeight: FontWeight.w500, fontSize: 12, color: Colors.grey),
                                  ),
                                  Text(
                                    AppString.completed,
                                    style: textStyle(fontWeight: FontWeight.w500, fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    const SizedBox(height: 16),
                    if (habitTrackerModel.showSkipped)
                      ListView.separated(
                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                        itemCount: habitTrackerModel.skippedHabitList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final habit = habitTrackerModel.skippedHabitList[index];
                          return GestureDetector(
                            onTap: () {
                              navigateToScreen(context, HabitCalenderScreen(habit: habit));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
                              alignment: Alignment.centerLeft,
                              width: size.width,
                              decoration: BoxDecoration(
                                color: habit.hexToColor.withValues(alpha:.1),
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  width: 0.4,
                                  color: habit.hexToColor.withValues(alpha:.3),
                                  strokeAlign: BorderSide.strokeAlignInside,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    habit.habitName,
                                    style: textStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: AppColors.instance.textColor,
                                    ),
                                  ),
                                  Text(
                                    AppString.skipped,
                                    style: textStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: habit.hexToColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                  ]
                ],
              ),
            ),
          );
  }
}

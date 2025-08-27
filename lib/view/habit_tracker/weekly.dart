import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/habit_tracker/widgets/note_widget.dart';

import '../../model/habit_tracker/habit.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/habit_tracker/habit_tracker_view_model.dart';
import '../dashboard/new_workout/widgets/empty_widget.dart';
import 'habit_calender_screen.dart';
import 'habit_tracker_screen.dart';

class Weekly extends StatefulWidget {
  const Weekly({super.key});

  @override
  State<Weekly> createState() => _WeeklyState();
}

class _WeeklyState extends State<Weekly> {
  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    return habitTrackerModel.isWeeklyLoading
        ? const HabitShimmer()
        : Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (habitTrackerModel.weeklyHabitList.isEmpty)
                    EmptyWidget(
                      title: AppString.noDataFound,
                      imageSvg: AppString.noDataSvg,
                    ),
                  if (habitTrackerModel.showNote && habitTrackerModel.weeklyHabitList.isNotEmpty) ...[
                    NoteWidget(
                      color: Colors.deepOrange,
                      onClose: () {
                        habitTrackerModel.setShowNote();
                      },
                    ),
                    const SizedBox(height: 16)
                  ],
                  if (habitTrackerModel.weeklyHabitList.isNotEmpty)
                    ListView.builder(
                      itemCount: habitTrackerModel.weeklyHabitList.length,
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 16.0),
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final habit = habitTrackerModel.weeklyHabitList[index];
                        return habit.isScheduledDataPresent
                            ? GestureDetector(
                                onTap: () {
                                  navigateToScreen(context, HabitCalenderScreen(habit: habit));
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: AppColors.instance.whiteBlack.withValues(alpha:0.2),
                                    border: Border.all(
                                      width: 0.4,
                                      color: AppColors.instance.textColor.withValues(alpha:0.05),
                                      strokeAlign: BorderSide.strokeAlignInside,
                                    ),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              habit.habitName,
                                              style: textStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                                color: AppColors.instance.textColor,
                                              ),
                                            ),
                                          ),
                                          // Text(
                                          //   habits[index].frequency,
                                          //   style: textStyle(
                                          //     fontWeight: FontWeight.w500,
                                          //     fontSize: 11,
                                          //     color: habits[index].color,
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Wrap(
                                        runSpacing: 16,
                                        spacing: screenWidth(context) * .05,
                                        runAlignment: WrapAlignment.spaceBetween,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: habit.scheduledData.map((scheduledDay) {
                                          return Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                scheduledDay.day,
                                                style: textStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 10,
                                                  color: AppColors.instance.textColor.withValues(alpha:0.7),
                                                ),
                                              ),
                                              const SizedBox(height: 5),
                                              GestureDetector(
                                                onTap: () {
                                                  if (habitTrackerModel.isTodayHabit(scheduledDay) && habit.todayHabitStatus != HabitStatus.incomplete) {
                                                    habitTrackerModel.completeHabit(habit);
                                                  }
                                                },
                                                child: Container(
                                                  height: 32,
                                                  width: 32,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(color: scheduledDay.borderColor(habit.hexToColor)),
                                                    color: scheduledDay.backgroundColor(habit.hexToColor),
                                                  ),
                                                  child: Icon(
                                                    Icons.check,
                                                    color: scheduledDay.checkColor(habit.hexToColor),
                                                  ),
                                                ),
                                              )
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox();
                      },
                    ),
                ],
              ),
            ),
          );
  }
}

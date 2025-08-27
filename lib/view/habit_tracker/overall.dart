import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/habit_tracker/habit.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/habit_tracker/habit_tracker_view_model.dart';
import '../dashboard/new_workout/my_workout_plan_screen.dart';
import '../dashboard/new_workout/widgets/empty_widget.dart';
import 'habit_calender_screen.dart';

class OverAll extends StatefulWidget {
  const OverAll({super.key});

  @override
  State<OverAll> createState() => _OverAllState();
}

class _OverAllState extends State<OverAll> {
  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    return Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (habitTrackerModel.overallHabitList.isEmpty)
                    EmptyWidget(
                      title: AppString.noDataFound,
                      imageSvg: AppString.noDataSvg,
                    ),
                  if (habitTrackerModel.overallHabitList.isNotEmpty)
                  Align(
                    alignment: Alignment.centerRight,
                    child: DropdownButton<(String,String)>(
                      style: textStyle(color: AppColors.secondaryColor),
                      iconEnabledColor: AppColors.secondaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                      dropdownColor: Theme.of(context).cardColor,
                      value: habitTrackerModel.daysDropDownValue,
                      items: <(String, String)>[(AppString.lastDays(habitTrackerModel.monthLastDay), '30days'), (AppString.lastDays(60), '60days')]
                          .map<DropdownMenuItem<(String, String)>>(((String, String) value) {
                        return DropdownMenuItem<(String, String)>(
                          value: value,
                          child: Text(value.$1),
                        );
                      }).toList(),
                      underline: const SizedBox.shrink(),
                      focusColor: Colors.transparent,
                      onChanged: (newValue) {
                        habitTrackerModel.setDayDropDownValue(context,newValue!);
                      },
                    ),
                  ),
                  if(habitTrackerModel.isOverallLoading)
                    ListView.separated(
                      separatorBuilder: (context, index) => const SizedBox(height: 10),
                      itemCount: 10,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return ShimmerContainer(width: double.maxFinite, height: screenHeight(context)*.3);
                      },
                    ),
                  if (habitTrackerModel.overallHabitList.isNotEmpty) ...[
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: habitTrackerModel.overallHabitList.length,
                      itemBuilder: (context, index) {
                        final habit = habitTrackerModel.overallHabitList[index];
                        return habit.isScheduledDataPresent
                            ? Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: InkWell(
                                  onTap: () {
                                    navigateToScreen(context, HabitCalenderScreen(habit: habit));
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: AppColors.instance.whiteBlack.withValues(alpha:0.2),
                                      border: Border.all(
                                        width: 0.4,
                                        color: Colors.white.withValues(alpha:0.2),
                                        strokeAlign: BorderSide.strokeAlignInside,
                                      ),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              habit.habitName,
                                              style: textStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.instance.textColor),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                if (habit.todayHabitStatus != HabitStatus.incomplete) {
                                                  habitTrackerModel.completeHabit(habit);
                                                }
                                              },
                                              child: Container(
                                                height: 30,
                                                width: 30,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(6),
                                                  color: habit.hexToColor.withValues(alpha:.2),
                                                ),
                                                child: Icon(Icons.check, color: habit.hexToColor, size: 16),
                                              ),
                                            ),
                                          ],
                                        ),
                                        // Text(
                                        //   '',
                                        //   style: textStyle(
                                        //     fontWeight: FontWeight.w500,
                                        //     fontSize: 11,
                                        //     color: habit.hexToColor,
                                        //   ),
                                        // ),
                                        const SizedBox(height: 10),
                                        Wrap(
                                          runSpacing: 6,
                                          children: habit.scheduledData.map((scheduledDay) {
                                            return Padding(
                                              padding: EdgeInsets.only(right: MediaQuery.of(context).size.width >= 500 ? 18.0 : 10), // Add spacing between columns
                                              child: Container(
                                                height: 20,
                                                width: 20,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(color: scheduledDay.borderColor(habit.hexToColor)),
                                                  color: scheduledDay.backgroundColor(habit.hexToColor),
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox();
                      },
                    ),
                  ],
                ],
              ),
            ),
          );
  }
}

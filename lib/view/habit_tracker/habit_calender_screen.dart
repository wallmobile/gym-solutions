import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../model/habit_tracker/habit.dart';
import '../../utils/app_string.dart';
import '../../view_model/habit_tracker/habit_tracker_view_model.dart';

class HabitCalenderScreen extends StatefulWidget {
  final Habit habit;
  const HabitCalenderScreen({super.key, required this.habit});

  @override
  State<HabitCalenderScreen> createState() => _HabitCalenderScreenState();
}

class _HabitCalenderScreenState extends State<HabitCalenderScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<HabitTrackerViewModel>(context, listen: false);
    classesViewModel.custHabitTrackerForCalender(context: context, habit: widget.habit);
  }

  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppString.habitTracker,
          style: textStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.instance.textColor,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 24),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          GestureDetector(
            onTap: () {
              showDeletePopUp(
                context: context,
                onConfirm: () {
                  Navigator.pop(context);
                  habitTrackerModel.deleteHabit(context: context, habitId: widget.habit.habitId);
                },
                onCancel: () {
                  Navigator.pop(context);
                },
                title: AppString.deleteHabitTitleMsg,
                subTitle: AppString.deleteHabitSubTitleMsg,
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Image.asset(AppString.trashImg, height: 24, width: 24),
            ),
          ),
        ],
      ),
      body: habitTrackerModel.isLoading
          ? const HabitCalenderShimmer()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HabitInfo(
                    heading: widget.habit.habitName,
                    subtitle: widget.habit.habitNote,
                    starDate: widget.habit.startDateFormatted,
                    color: widget.habit.hexToColor,
                    completed: habitTrackerModel.completed.toString(),
                    failed: habitTrackerModel.failed.toString(),
                    successRate:habitTrackerModel.successRate.toString(),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppString.history,
                          style: textStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.instance.textColor),
                        ),
                        Text(
                          "${DateFormat('MMMM').format(habitTrackerModel.lastDayOfMonth)} ${habitTrackerModel.lastDayOfMonth.year}",
                          style: textStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: widget.habit.hexToColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (habitTrackerModel.calenderHabit != null)
                    TableCalendar(
                      firstDay: DateTime.parse(widget.habit.habitDate),
                      lastDay: widget.habit.habiEndDate,
                      focusedDay: habitTrackerModel.focusedDay,
                      rowHeight: 50,
                      onPageChanged: (focusedDay) => habitTrackerModel.selectedMonth(focusedDay),
                      locale: context.locale.toStringWithSeparator(),
                      availableGestures: AvailableGestures.all,
                      onDaySelected: (selectedDay, focusedDay) => habitTrackerModel.onDaySelected(context,selectedDay, focusedDay,widget.habit),
                      selectedDayPredicate: (day) => habitTrackerModel.selectedDays.any(
                        (selectedDay) => selectedDay.year == day.year && selectedDay.month == day.month && selectedDay.day == day.day,
                      ),
                      headerVisible: false,
                      headerStyle: HeaderStyle(
                        formatButtonVisible: false,
                        titleCentered: true,
                        titleTextStyle: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: widget.habit.hexToColor),
                        leftChevronVisible: true,
                        rightChevronVisible: true,
                        headerPadding: const EdgeInsets.symmetric(vertical: 8.0),
                      ),
                      calendarStyle: CalendarStyle(
                        selectedDecoration: BoxDecoration(color: widget.habit.hexToColor, shape: BoxShape.circle),
                        selectedTextStyle: textStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        todayDecoration: BoxDecoration(border: Border.all(color: widget.habit.hexToColor),shape: BoxShape.circle),
                        todayTextStyle: TextStyle(color:  AppColors.instance.textColor),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class HabitInfo extends StatelessWidget {
  final String heading;
  final String subtitle;
  final String starDate;
  final String completed;
  final String failed;
  final String successRate;
  final Color color;

  const HabitInfo({
    super.key,
    required this.heading,
    required this.subtitle,
    required this.completed,
    required this.failed,
    required this.successRate,
    required this.color,
    required this.starDate,});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(heading.trim().isNotEmpty)
        Text(
          heading,
          style: textStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.instance.textColor),
        ),
        const SizedBox(height: 5),
        if(subtitle.trim().isNotEmpty)
        Text(
          subtitle,
          style: textStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: color,
          ),
        ),
        if(starDate.trim().isNotEmpty)
        Text(
          starDate,
          style: textStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: color,
          ),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(
              width: 0.4,
              color:  AppColors.instance.textColor.withValues(alpha:0.05),
              strokeAlign: BorderSide.strokeAlignInside,
            ),
          ),
          child:  Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              StatBox(completed, AppString.completed, const Color(0xff1C94EB)),
              StatBox(failed, AppString.failed, const Color(0xffFD0D0D)),
              StatBox('$successRate %', AppString.successRate, const Color(0xff2CA800)),
            ],
          ),
        ),
      ],
    );
  }
}

class StatBox extends StatelessWidget {
  final String count;
  final String label;
  final Color color;

  const StatBox(this.count, this.label, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: textStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: textStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color:  AppColors.instance.textColor.withValues(alpha:0.8),
          ),
        ),
      ],
    );
  }
}

class HabitCalenderShimmer extends StatelessWidget {
  const HabitCalenderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ShimmerContainer(width: double.maxFinite,height: screenHeight(context) * .15,),
          const SizedBox(height: 20),
          ShimmerContainer(width: double.maxFinite,height: screenHeight(context) * .15,),
          const SizedBox(height: 20),
          ShimmerContainer(width: double.maxFinite,height: screenHeight(context) * .5,),
        ],
      ),
    );
  }
}

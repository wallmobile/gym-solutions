import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/widgets/month_year_calender.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import 'widgets/layout_widget.dart';

class CheckCalenderInsightScreen extends StatefulWidget {
  const CheckCalenderInsightScreen({super.key});

  @override
  State<CheckCalenderInsightScreen> createState() => _CheckCalenderInsightScreenState();
}

class _CheckCalenderInsightScreenState extends State<CheckCalenderInsightScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        initCall();
      },
    );
  }

  void initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    classesViewModel.filterStartDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
    classesViewModel.filterEndDate = DateTime.now();
    await classesViewModel.checkinLogsDateWise(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icons.arrow_back_ios_outlined,
          centerTitle: true,
          mainWidget: textWidget(
            title: AppString.workoutInsights,
            fontSize: screenWidth(context) * .043,
            fontWeight: FontWeight.w600,
          ),
          actions: [
            GestureDetector(
              onTap: () {
                workoutTrackerViewModel.showMonthYearPicker(context);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SvgPicture.asset(
                  AppString.calendar,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.instance.antiScaffoldColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: textWidget(
                      title: AppString.history,
                      fontSize: screenWidth(context) * 0.03,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  textWidget(
                    title: DateFormat('MMM yyyy').format(workoutTrackerViewModel.filterEndDate),
                    fontSize: screenWidth(context) * 0.03,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryColor,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TableCalendar(
                firstDay: workoutTrackerViewModel.filterStartDate,
                lastDay: workoutTrackerViewModel.filterEndDate,
                focusedDay: workoutTrackerViewModel.filterEndDate,
                onPageChanged: (focusedDay) {
                  return;
                },
                locale: context.locale.toStringWithSeparator(),
                availableGestures: AvailableGestures.all,
                onDaySelected: (selectedDay, focusedDay) => workoutTrackerViewModel.selectDate(selectedDay, focusedDay),
                selectedDayPredicate: (day) => workoutTrackerViewModel.selectedDays.any(
                  (selectedDay) => selectedDay.year == day.year && selectedDay.month == day.month && selectedDay.day == day.day,
                ),
                headerVisible: false,
                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(color: AppColors.secondaryColor, shape: BoxShape.circle),
                  selectedTextStyle: textStyleWidget(screenWidth(context) * .03, Colors.white, FontWeight.w600),
                  todayDecoration: BoxDecoration(border: Border.all(color: AppColors.secondaryColor), shape: BoxShape.circle),
                  todayTextStyle: textStyleWidget(screenWidth(context) * .03, AppColors.instance.textColor, FontWeight.w500),
                ),
              ),
              const SizedBox(height: 24),
              if (workoutTrackerViewModel.selectedSessionsList.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: textWidget(
                        title: AppString.workoutSessions,
                        fontSize: screenWidth(context) * 0.03,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    textWidget(
                      title: workoutTrackerViewModel.selectedSessionsList.first.calenderDateString,
                      fontSize: screenWidth(context) * 0.03,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondaryColor,
                    ),
                  ],
                ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.greyColor.withValues(alpha:.1)),
                ),
                child: ListView.separated(
                  itemCount: workoutTrackerViewModel.selectedSessionsList.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final model = workoutTrackerViewModel.selectedSessionsList[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: textWidget(
                        title: model.title.split(',').toSet().toList().join(','),
                        fontSize: screenWidth(context) * 0.03,
                        fontWeight: FontWeight.w500,
                      ),
                      subtitle: textWidget(
                        title: model.exerciseDate,
                        fontSize: screenWidth(context) * 0.02,
                        fontWeight: FontWeight.w400,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

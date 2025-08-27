
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/app_string.dart';

class DateRangeCalender extends StatefulWidget {
  final int allowedDays;
  const DateRangeCalender({super.key, this.allowedDays = 365});

  @override
  State<DateRangeCalender> createState() => _DateRangeCalenderState();
}

class _DateRangeCalenderState extends State<DateRangeCalender> {
  String errorText = '';
  DateTime focusedDay = DateTime.now();
  DateTime firstDay = DateTime.now();
  final DateTime today = DateTime.now();

  Set<DateTime> selectedDays = {};

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    errorText = '';
    setState(() {
      if (day.isBefore(today) || isSameDay(day, today)) {
        if (selectedDays.contains(day)) {
          selectedDays.remove(day);
        } else {
          if (selectedDays.length >= 2) {
            selectedDays.remove(selectedDays.first);
          }
          selectedDays.add(day);
        }
        final sortedDays = selectedDays.toList()..sort();
        selectedDays = sortedDays.toSet();

        this.focusedDay = focusedDay;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    firstDay = DateTime.now().subtract(Duration(days: widget.allowedDays));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppString.selectDateRange,
            style: textStyleWidget(screenWidth(context)*.036, AppColors.secondaryColor, FontWeight.w600),
          ),
          const SizedBox(height: 3),
          TableCalendar(
            firstDay: firstDay,
            lastDay: today,
            locale: context.locale.toStringWithSeparator(),
            focusedDay: focusedDay,
            rowHeight: 50,
            availableGestures: AvailableGestures.all,
            onDaySelected: _onDaySelected,
            selectedDayPredicate: (day) => selectedDays.contains(day),
            headerVisible: true,
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
              leftChevronVisible: true,
              rightChevronVisible: true,
              headerPadding: const EdgeInsets.symmetric(vertical: 8.0),
            ),
            calendarStyle: CalendarStyle(
              selectedDecoration: BoxDecoration(color: AppColors.secondaryColor, shape: BoxShape.circle),
              selectedTextStyle: textStyleWidget(screenWidth(context) * .03, Colors.white, FontWeight.w600),
              todayDecoration: BoxDecoration(border: Border.all(color: AppColors.secondaryColor),shape: BoxShape.circle),
              todayTextStyle: textStyleWidget(screenWidth(context) * .03, AppColors.instance.textColor,FontWeight.w500),
            ),
          ),
          if(errorText.isNotEmpty)...[
            const SizedBox(height: 20),
            textWidget(title: errorText, fontSize: screenWidth(context) * .025, color: Colors.redAccent)
          ],
          const SizedBox(height: 20),
          Container(
            height: 40,
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () {
                    errorText = '';
                    Navigator.pop(context);
                  },
                  child: textWidget(title: AppString.cancel, fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: screenWidth(context)*.2,
                  height: 40,
                  child: SquareFilledButton(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    onTap: () {
                      errorText = '';
                      if(selectedDays.length >1 ){
                        Navigator.pop(context,selectedDays);
                      }else{
                        setState(() {
                          errorText = AppString.errorTextDatePicker;
                        });
                      }
                    },
                    title: AppString.apply,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

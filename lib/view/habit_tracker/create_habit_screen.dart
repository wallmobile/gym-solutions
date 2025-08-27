import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view_model/habit_tracker/habit_tracker_view_model.dart';

import '../dashboard/new_workout/widgets/push_up_tile.dart';
import 'widgets/select_color_bottomsheet.dart';

class CreateHabitScreen extends StatefulWidget {
  const CreateHabitScreen({super.key});

  @override
  CreateHabitScreenState createState() => CreateHabitScreenState();
}

class CreateHabitScreenState extends State<CreateHabitScreen> with SingleTickerProviderStateMixin {


  late TabController tabController;
  int currentTabIndex = 0;
  int count = 1;
  bool isColorEnabled = true;
  bool isRepeatEnabled = false;
  bool isSwitch = true;

  late DateTime focusedDay = DateTime.now();
  final DateTime firstDay = DateTime.utc(2023, 6, 29);
  final DateTime today = DateTime.now();
  final Set<DateTime> selectedDay = {};

  bool isSameDay(DateTime day1, DateTime day2) {
    return day1.year == day2.year && day1.month == day2.month && day1.day == day2.day;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {});
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      setState(() {
        currentTabIndex = tabController.index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final habitTrackerModel  = context.watch<HabitTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            AppString.habitTracker,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: screenWidth(context) * .04,
              color: AppColors.instance.textColor,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 24),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.title,
                style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.instance.textColor),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 48,
                child: TextField(
                  controller: habitTrackerModel.titleController,
                  cursorColor: Colors.grey,
                  style: textStyle(fontSize: 14),
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.withValues(alpha:0.5))),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.withValues(alpha:0.5))),
                    hintText: AppString.enterTitle,
                    hintStyle: textStyle(fontSize: 14,color: Colors.grey.shade500),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppString.note.replaceAll(':', ''),
                style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.instance.textColor),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 48,
                child: TextField(
                  controller: habitTrackerModel.noteController,
                  cursorColor: Colors.grey,
                  style: textStyle(fontSize: 14),
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.withValues(alpha:0.5))),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.withValues(alpha:0.5))),
                    hintText: AppString.optional,
                    hintStyle: textStyle(fontSize: 14,color: Colors.grey.shade500),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppString.duration,
                style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.instance.textColor),
              ),
              const SizedBox(height: 8),
              Container(
                alignment: Alignment.center,
                height: 48,
                width: screenWidth(context) / 3,
                child: TextField(
                  controller: habitTrackerModel.durationController,
                  cursorColor: Colors.grey,
                  keyboardType: numberKeyboard,
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp('^([0-9]+(-[0-9]+)?)'))],
                  decoration: InputDecoration(
                      hoverColor: Colors.transparent,
                      contentPadding: const EdgeInsets.only(top: 14,left: 10),
                      focusColor: Colors.transparent,
                      suffixIcon: DropdownButton<(String,String)>(
                        style: textStyle(color: const Color(0xff1C94EB)),
                        iconEnabledColor: const Color(0xff1C94EB),
                        dropdownColor: Theme.of(context).cardColor,
                        value: habitTrackerModel.dropdownValue,
                        items: <(String, String)>[(AppString.days, 'Days'), (AppString.weeks, 'Weeks'), (AppString.months, 'Months')]
                            .map<DropdownMenuItem<(String, String)>>(((String, String) value) {
                          return DropdownMenuItem<(String, String)>(
                            value: value,
                            child: Text(value.$1),
                          );
                        }).toList(),
                        underline: const SizedBox.shrink(),
                        focusColor: Colors.transparent,
                        onChanged: (newValue) {
                          habitTrackerModel.dropdownValue = newValue!;
                          setState(() {});
                        },
                      ),
                      border: const OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.withValues(alpha:0.5))),
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.withValues(alpha:0.5))),
                      hintText: '0',
                      hintStyle: textStyleWidget(14, Colors.grey.shade400, FontWeight.w500)
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppString.color,
                style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.instance.textColor),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      habitTrackerModel.isColorCode
                          ? showColorBottomSheet(context)
                          : null;
                    },
                    child: Container(
                      height: 36,
                      width: 36,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: habitTrackerModel.selectedColor.color,
                      ),
                    ),
                  ),
                  const Spacer(),
                  CupertinoSwitch(
                    focusColor: Colors.transparent,
                    value: habitTrackerModel.isColorCode,
                    onChanged: (value) {
                      setState(() {
                        habitTrackerModel.isColorCode = value;
                      });
                      if(value){
                        showColorBottomSheet(context);
                      }else{
                        habitTrackerModel.selectedColor = habitTrackerModel.defaultColor;
                        habitTrackerModel.colors.forEach((element) => element.isCheckSelected =false);
                        setState(() {});
                      }
                    },
                    activeTrackColor: Colors.green,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppString.selectDays,
                    style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.instance.textColor),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => habitTrackerModel.selectAllToggle(),
                    child: Text(
                      AppString.selectAll,
                      style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.instance.textColor),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Consumer(builder: (context, value, child) {
                    return Checkbox(
                      value: habitTrackerModel.selectAll,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      checkColor: AppColors.whiteColor,
                      activeColor: AppColors.secondaryColor,
                      hoverColor: AppColors.secondaryColor.withValues(alpha:.1),
                      onChanged: (value) => habitTrackerModel.selectAllToggle(),
                    );
                  },),
                ],
              ),
              Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.start,
                  children: habitTrackerModel.daysList.map((day) {
                    return
                      ChoiceChip(
                        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                          side: BorderSide(
                            color: day.isSelected ? AppColors.secondaryColor : AppColors.greyColor,
                          ),
                        ),
                        selectedColor: AppColors.secondaryColor,
                        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                        label: Text(day.name, style: TextStyle(color: day.isSelected ? Colors.white : AppColors.instance.textColor)),
                        selected: day.isSelected,
                        onSelected: (selected) {
                          setState(() {
                            day.isSelected = selected;
                          });
                          habitTrackerModel.checkSelectAll();
                        },

                      );
                  },).toList()),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          height: 40,
          child: SquareFilledButton(
            onTap: () {
              habitTrackerModel.createHabit(context: context);
            },
            title: AppString.save,
          ),
        ),
      ),
    );
  }
}

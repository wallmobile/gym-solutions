import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../utils/app_colors.dart';


class MonthYearCalender extends StatelessWidget {
  final  List<String> months;
  const MonthYearCalender({super.key, required this.months});

  @override
  Widget build(BuildContext context) {
    DateTime selectedDate = DateTime.now();
    int selectedMonth = selectedDate.month - 1;
    int selectedYear = selectedDate.year;

    return Container(
      padding: EdgeInsets.all(16),
      height: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(AppString.cancel,style: textStyle(color: AppColors.redCherry),),
              ),
              TextButton(
                onPressed: () {
                  final date = DateTime(selectedYear,selectedMonth+1);
                  debugPrint("==>${months[selectedMonth]} ${selectedYear} $selectedMonth $date");
                  Navigator.pop(context,date);
                },
                child: Text(AppString.apply,style: textStyle(color: AppColors.primaryLightColor,fontWeight: FontWeight.w600),),
              ),
            ],
          ),
          Divider(),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: CupertinoPicker(
                    scrollController:
                    FixedExtentScrollController(initialItem: selectedMonth),
                    itemExtent: 40,
                    onSelectedItemChanged: (int index) {
                      selectedMonth = index;
                    },
                    children: months.map((month) => Center(child: Text(month,style: textStyle(),))).toList(),
                  ),
                ),

                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                        initialItem: selectedYear - 2000),
                    itemExtent: 40,
                    onSelectedItemChanged: (int index) {
                      selectedYear = 2000 + index;
                    },
                    children: List.generate(101, (index) {
                      return Center(child: Text("${2000 + index}",style: textStyle(),));
                    }),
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

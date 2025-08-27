
import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/common_widgets.dart';

class WorkoutIntensityPop extends StatefulWidget {
  const WorkoutIntensityPop({super.key});

  @override
  State<WorkoutIntensityPop> createState() => _WorkoutIntensityPopState();
}

class _WorkoutIntensityPopState extends State<WorkoutIntensityPop> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.transparent)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: TextSpan(children: [
                TextSpan(
                  text:  AppString.selectYour,
                  style: textStyleWidget(screenWidth(context) * 0.03, AppColors.instance.textColor, FontWeight.w600),
                ),
                TextSpan(
                  text: AppString.workoutIntensity,
                  style: textStyleWidget(screenWidth(context) * 0.03, AppColors.secondaryColor, FontWeight.w600),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            ListView(
              shrinkWrap: true,
              children: [(AppString.lowIntensity,"Low Intensity"), (AppString.mediumIntensity,"Medium Intensity"), (AppString.highIntensity,"High Intensity")].map(
                    (e) {
                  var selected = ("","");
                  final val = (e ==  selected);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selected = e;
                      });
                      Navigator.pop(context, e.$2);
                    },
                    child: Container(
                      width: double.maxFinite,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                          color: val ? Colors.blue : Theme
                              .of(context)
                              .scaffoldBackgroundColor
                      ),
                      child: ListTile(
                        leading: val ? const Icon(Icons.check_circle, color: Colors.white) : null,
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 0,
                        dense: true,
                        title: Text(e.$1, style: textStyleWidget(screenWidth(context) * .025, AppColors.instance.textColor, FontWeight.w600)),
                      ),
                    ),
                  );
                },
              ).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';

class SelectAge extends StatelessWidget {
  const SelectAge({super.key});

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 10, 22, 0),
                  child: Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: AppString.whatsYour,
                          style: TextStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: " ${AppString.age}?",
                          style: TextStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: textWidget(title: AppString.setAgeSubTitle, fontSize: screenWidth(context) * 0.036, textAlign: TextAlign.center, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: SizedBox(
                        height: screenWidth(context) * 0.8,
                        child: CupertinoPicker(
                          itemExtent: 60,
                          scrollController: FixedExtentScrollController(initialItem: setGoalViewModel.ageList.indexOf(setGoalViewModel.selectedAge)),
                          selectionOverlay: null,
                          backgroundColor: Colors.transparent,
                          onSelectedItemChanged: (value) => setGoalViewModel.setSelectedAge(setGoalViewModel.ageList.elementAt(value)),
                          children: setGoalViewModel.ageList.map((data) => Center(child: textWidget(title: '$data', fontSize: screenWidth(context) * 0.06, textAlign: TextAlign.center, fontWeight: FontWeight.w600))).toList(),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                          width: 36,
                          color: Colors.transparent,
                          child: Image.asset(
                            AppString.rightArrowImg,
                            fit: BoxFit.fitWidth,
                            width: 30,
                            height: 30,
                            color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                          )),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                          width: 24,
                          color: Colors.transparent,
                          child: Image.asset(
                            AppString.leftArrowImg,
                            fit: BoxFit.fitWidth,
                            width: 30,
                            height: 40,
                            color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                          )),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: GestureDetector(
            onTap: () {
              debugPrint("_currentPage===${setGoalViewModel.selectedAge != null}");
            },
            child: Container(
              width: screenWidth(context) * 0.9,
              height: 45,
              margin: const EdgeInsets.only(top: 20, bottom: 20),
              child: customElevatedButton(
                  context: context,
                  label: AppString.next,
                  onPressed: () =>  setGoalViewModel.goToNextPage(),
                  backgroundColor: setGoalViewModel.selectedAge != null ? AppColors.primaryLightColor : Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  fontWeight: FontWeight.normal,
                  textColor: AppColors.whiteColor),
            ),
          ),
        ),
      ],
    );
  }
}

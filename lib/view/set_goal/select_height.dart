import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';
import 'widget/weight_height_picker.dart';

class SelectHeight extends StatelessWidget {
  const SelectHeight({super.key});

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
                          text: " ${AppString.height}?",
                          style: TextStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: textWidget(title: AppString.setHeightOrBodyFatSubTitle, fontSize: screenWidth(context) * 0.036, textAlign: TextAlign.center, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 50),
                weightHeightPicker(
                  context: context,
                  leftSideInitialItemPos: setGoalViewModel.heightList.indexOf(setGoalViewModel.selectedHeightFeet),
                  leftSideOnSelectedItemChanged: (value) => setGoalViewModel.setSelectedHeight(setGoalViewModel.heightList.elementAt(value), setGoalViewModel.selectedHeightInches),
                  leftSideChildrenData: setGoalViewModel.heightList.map((data) => Align(alignment: Alignment.centerRight, child: textWidget(title: "$data'", fontSize: screenWidth(context) * 0.06, textAlign: TextAlign.center, fontWeight: FontWeight.w600))).toList(),
                  rightSideInitialItemPos: setGoalViewModel.heightList.indexOf(setGoalViewModel.selectedHeightInches),
                  rightSideOnSelectedItemChanged: (value) => setGoalViewModel.setSelectedHeight(setGoalViewModel.selectedHeightFeet, setGoalViewModel.heightList.elementAt(value)),
                  rightSideChildrenData: setGoalViewModel.heightList.map((data) => Align(alignment: Alignment.centerLeft, child: textWidget(title: '$data"', fontSize: screenWidth(context) * 0.06, textAlign: TextAlign.center, fontWeight: FontWeight.w600))).toList(),
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: screenWidth(context) * 0.9,
            height: 45,
            margin: const EdgeInsets.only(top: 20, bottom: 20),
            child: customElevatedButton(
                context: context,
                label: AppString.next,
                onPressed: () {
                  if (setGoalViewModel.selectedHeightFeet != null && setGoalViewModel.selectedHeightInches != null) {
                    setGoalViewModel.setPreferredTargetWeight();
                    setGoalViewModel.goToNextPage();
                  }
                },
                backgroundColor: setGoalViewModel.selectedHeightFeet != null && setGoalViewModel.selectedHeightInches != null ? AppColors.primaryLightColor : Colors.grey,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                fontWeight: FontWeight.normal,
                textColor: AppColors.whiteColor),
          ),
        ),
      ],
    );
  }
}

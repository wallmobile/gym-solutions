import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';
import 'widget/weight_height_picker.dart';

class SelectTargetWeight extends StatefulWidget {
  const SelectTargetWeight({super.key});

  @override
  State<SelectTargetWeight> createState() => _SelectTargetWeightState();
}

class _SelectTargetWeightState extends State<SelectTargetWeight> {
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
                          style: textStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: " ${AppString.targetWeight}?",
                          style: textStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: textWidget(
                      title: "${AppString.yourTargetWeightShouldBe} ${setGoalViewModel.preferredTargetWeight.toStringAsFixed(1)} ${AppString.kg}. ${AppString.selectWeightBelowToProceed}",
                      fontSize: screenWidth(context) * 0.036,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 60),
                weightHeightPicker(
                  context: context,
                  leftSideInitialItemPos: setGoalViewModel.weightList.indexOf(setGoalViewModel.selectedTargetWeight),
                  leftSideOnSelectedItemChanged: (value) => setGoalViewModel.setSelectedTargetWeight(setGoalViewModel.weightList.elementAt(value), setGoalViewModel.selectedDecimalTargetWeight),
                  leftSideChildrenData: setGoalViewModel.weightList
                      .map((data) => Align(alignment: Alignment.centerRight, child: textWidget(title: '$data', fontSize: screenWidth(context) * 0.06, textAlign: TextAlign.center, fontWeight: FontWeight.w600)))
                      .toList(),
                  rightSideInitialItemPos: setGoalViewModel.decimalList.indexOf(setGoalViewModel.selectedDecimalTargetWeight),
                  rightSideOnSelectedItemChanged: (value) => setGoalViewModel.setSelectedTargetWeight(setGoalViewModel.selectedTargetWeight, setGoalViewModel.decimalList.elementAt(value)),
                  rightSideChildrenData: setGoalViewModel.decimalList
                      .map((data) => Align(alignment: Alignment.centerLeft, child: textWidget(title: '$data', fontSize: screenWidth(context) * 0.06, textAlign: TextAlign.center, fontWeight: FontWeight.w600)))
                      .toList(),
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
                onPressed: () => setGoalViewModel.selectedTargetWeight != null ? setGoalViewModel.goToNextPage() : null,
                backgroundColor: setGoalViewModel.selectedTargetWeight != null ? AppColors.primaryLightColor : Colors.grey,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                fontWeight: FontWeight.normal,
                textColor: AppColors.whiteColor),
          ),
        ),
      ],
    );
  }

  getWeight() {
    Provider.of<SetGoalViewModel>(context, listen: false).convertHeightToCm(
      feet: Provider.of<SetGoalViewModel>(context, listen: false).selectedHeightFeet,
      inches: Provider.of<SetGoalViewModel>(context, listen: false).selectedHeightInches,
    );
  }
}

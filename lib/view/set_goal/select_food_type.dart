import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';

class SelectFoodType extends StatelessWidget {
  const SelectFoodType({super.key});

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 22),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: AppString.whatsYour,
                          style: textStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: " ${AppString.foodPreference}?",
                          style: TextStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  textWidget(title: AppString.selectYourFoodChoice, fontSize: screenWidth(context) * 0.036, textAlign: TextAlign.center, fontWeight: FontWeight.w500),
                  const SizedBox(height: 30),
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: (setGoalViewModel.seGoalData.foodType ?? []).length,
                      itemBuilder: (ctx, pos) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: GestureDetector(
                              onTap: () => setGoalViewModel.setFoodModel(pos),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: setGoalViewModel.seGoalData.foodType![pos].isSelected ? AppColors.primaryLightColor : AppColors.instance.scaffoldBack,
                                  border: Border.all(
                                    color: setGoalViewModel.seGoalData.foodType![pos].isSelected ? AppColors.primaryLightColor : AppColors.instance.shadowColor,
                                    width: 2.0, // specify border width here
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                padding: const EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    Visibility(
                                        visible: setGoalViewModel.seGoalData.foodType![pos].isSelected,
                                        child: const Padding(
                                          padding: EdgeInsets.only(right: 16),
                                          child: Icon(
                                            Icons.check_circle,
                                            color: Colors.white,
                                          ),
                                        )),
                                    textWidget(
                                      title: setGoalViewModel.seGoalData.foodType![pos].title.toString(),
                                      color: setGoalViewModel.seGoalData.foodType![pos].isSelected ? Colors.white : AppColors.instance.textColor,
                                      fontSize: screenWidth(context) * 0.04,
                                      textAlign: TextAlign.left,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ))
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: screenWidth(context) * 0.9,
              height: 45,
              margin: const EdgeInsets.only(top: 20),
              child: customElevatedButton(
                  context: context,
                  label: AppString.next,
                  onPressed: () => setGoalViewModel.seGoalData.foodType!.any((foodType) => foodType.isSelected) ? setGoalViewModel.goToNextPage() : null,
                  backgroundColor: setGoalViewModel.seGoalData.foodType!.any((foodType) => foodType.isSelected) ? AppColors.primaryLightColor : Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  fontWeight: FontWeight.normal,
                  textColor: AppColors.whiteColor),
            ),
          ),
        ],
      ),
    );
  }
}

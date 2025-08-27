import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import '../../model/set_goal/gender_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';

class SelectBodyFat extends StatelessWidget {
  const SelectBodyFat({super.key});

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();
    String selectedGender = setGoalViewModel.seGoalData.gender!.firstWhere((gender) => gender.isSelected, orElse: () => GenderModel(value: "FEMALE")).title ?? "FEMALE";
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
                          text: " ${AppString.bodyFat}?",
                          style: TextStyle(fontSize: screenWidth(context) * 0.06, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  textWidget(title: AppString.setHeightOrBodyFatSubTitle, fontSize: screenWidth(context) * 0.036, textAlign: TextAlign.center, fontWeight: FontWeight.w500),
                  const SizedBox(height: 30),
                  MasonryGridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 3,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 3,
                    itemCount: (setGoalViewModel.seGoalData.bodyFat ?? []).length,
                    itemBuilder: (ctx, pos) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: showBodyFatCard(
                          context: context,
                          image: selectedGender.toLowerCase() == "male" ? (setGoalViewModel.seGoalData.bodyFat?[pos].maleImg ?? '') : (setGoalViewModel.seGoalData.bodyFat?[pos].femaleImg ?? ''),
                          title: selectedGender.toLowerCase() == "male" ? (setGoalViewModel.seGoalData.bodyFat?[pos].maleTitle ?? '') : (setGoalViewModel.seGoalData.bodyFat?[pos].femaleTitle ?? ''),
                          width: screenWidth(context),
                          onPressed: () => setGoalViewModel.setBodyFatModel(pos),
                          isSelected: setGoalViewModel.seGoalData.bodyFat?[pos].isSelected ?? false,
                        ),
                      );
                    },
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
              margin: const EdgeInsets.only(top: 20),
              child: customElevatedButton(
                  context: context,
                  label: AppString.next,
                  onPressed: () => setGoalViewModel.seGoalData.bodyFat!.any((bodyFat) => bodyFat.isSelected) ? setGoalViewModel.goToNextPage() : null,
                  backgroundColor: setGoalViewModel.seGoalData.bodyFat!.any((bodyFat) => bodyFat.isSelected) ? AppColors.primaryLightColor : Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  fontWeight: FontWeight.normal,
                  textColor: AppColors.whiteColor),
            ),
          ),
        ],
      ),
    );
  }

  showBodyFatCard({
    required BuildContext context,
    required String image,
    required String title,
    required double width,
    required Function() onPressed,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6), // Border radius
              side: BorderSide(color: isSelected ? Colors.blueAccent : Colors.white, width: 1.0),
            ),
            elevation: isSelected ? 4 : 0,
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              image,
              width: width * 0.2,
              height: width * 0.2,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          textWidget(
            title: title,
            fontSize: width * 0.036,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.primaryLightColor : Theme.of(context).textTheme.titleMedium?.color,
          ),
        ],
      ),
    );
  }
}

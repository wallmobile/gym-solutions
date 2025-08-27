import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';

class SelectGender extends StatelessWidget {
  const SelectGender({super.key});

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(22.0),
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
                          style: TextStyle(fontSize: width * 0.06, fontWeight: FontWeight.w600),
                        ),
                        TextSpan(
                          text: " ${AppString.gender}?",
                          style: TextStyle(fontSize: width * 0.06, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  textWidget(title: AppString.setGenderSubTitle, fontSize: width * 0.036, textAlign: TextAlign.center, fontWeight: FontWeight.w500),
                  const SizedBox(height: 60),
                  MasonryGridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                    itemCount: (setGoalViewModel.seGoalData.gender ?? []).length,
                    itemBuilder: (ctx, pos) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                        child: showGenderCard(
                          image: setGoalViewModel.seGoalData.gender?[pos].image ?? '',
                          title: setGoalViewModel.seGoalData.gender?[pos].title ?? '',
                          width: width,
                          onPressed: () => setGoalViewModel.setSelectedGender(pos),
                          isSelected: setGoalViewModel.seGoalData.gender?[pos].isSelected ?? false,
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
              width: width * 0.9,
              height: 45,
              margin: const EdgeInsets.only(top: 20),
              child: customElevatedButton(
                  context: context,
                  label: AppString.next,
                  onPressed: () => setGoalViewModel.seGoalData.gender!.any((gender) => gender.isSelected) ? setGoalViewModel.goToNextPage() : null,
                  backgroundColor: setGoalViewModel.seGoalData.gender!.any((gender) => gender.isSelected) ? AppColors.primaryLightColor : Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  fontWeight: FontWeight.normal,
                  textColor: AppColors.whiteColor),
            ),
          ),
        ],
      ),
    );
  }

  showGenderCard({
    required String image,
    required String title,
    required double width,
    required VoidCallback onPressed,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(
            color: isSelected ? Colors.blueAccent : Colors.transparent,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          boxShadow: const [
            BoxShadow(
              color: Colors.grey,
              offset: Offset(0.0, 1.0),
              blurRadius: 2.0,
            )
          ],
        ),
        child: Column(
          children: [
            Image.asset(
              image,
              width: width * 0.2,
              height: width * 0.2,
            ),
            const SizedBox(height: 8),
            textWidget(title: title, fontSize: width * 0.036, fontWeight: FontWeight.w600),
          ],
        ),
      ),
    );
  }
}

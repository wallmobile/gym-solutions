import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/confirmation_pop_up.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/diet/diet_view_model.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../widgets/app_search_bar.dart';
import '../new_workout/my_workout_plan_screen.dart';
import '../new_workout/widgets/empty_widget.dart';
import '../new_workout/widgets/layout_widget.dart';
import '../new_workout/widgets/shadow_container.dart';

class StandardDietPlanScreen extends StatefulWidget {
  const StandardDietPlanScreen({super.key});

  @override
  State<StandardDietPlanScreen> createState() => _StandardDietPlanScreenState();
}

class _StandardDietPlanScreenState extends State<StandardDietPlanScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<DietViewModel>(context, listen: false);
    await classesViewModel.trainerDietPlans(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          centerTitle: true,
          onPressed: () => Navigator.pop(context),
          icon: Icons.arrow_back_ios_outlined,
          mainWidget: textWidget(title: "${AppString.dietPlan}s", fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(text: AppString.choose, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                      TextSpan(text: AppString.suitable, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                      TextSpan(text: AppString.dietPlan.toLowerCase(), style: textStyleWidget(screenWidth(context) * .04, AppColors.secondaryColor, FontWeight.w600)),
                      TextSpan(text: AppString.fromBelow, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AppSearchBar(
                controller: dietViewModel.searchDietPlanController,
                hintText: AppString.searchDietPlan,
                onChanged: (value) {
                  dietViewModel.localSearchPlans();
                },
              ),
              const SizedBox(height: 14),
              if (dietViewModel.isPlanLoading) const ListTileShimmer(itemCount: 8),
              if (!dietViewModel.isPlanLoading && dietViewModel.trainerDietPlanList.isNotEmpty) ...[
                ListView.separated(
                  itemCount: dietViewModel.trainerDietPlanList.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final model = dietViewModel.trainerDietPlanList[index];
                    return ShadowContainer(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                      blurRadius: 1,
                      spreadRadius: 1,
                      child: ListTile(
                        dense: true,
                        titleAlignment: ListTileTitleAlignment.center,
                        contentPadding: EdgeInsets.zero,
                        title: textWidget(title: model.dietPlanLevel, fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor),
                        subtitle: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 2),
                            textWidget(title: model.dietPlanName, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (model.dietPlanTotalDays.isNotEmpty) ...[
                                  TagWidget(title: "${model.dietPlanTotalDays} ${AppString.days}"),
                                  const SizedBox(width: 8),
                                ],
                                if (model.dietPlanGoal.isNotEmpty) TagWidget(title: model.dietPlanGoal),
                              ],
                            ),
                          ],
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            showConfirmationPopup(
                              context: context,
                              onConfirm: () {
                                Navigator.pop(context);
                                dietViewModel.assignDietPlans(context: context, dietPlanId: model.dietPlanId);
                              },
                              isConfirmOnly: false,
                              confirmText: 'Track My Plan',
                              title: AppString.congratulations,
                              subTitle: AppString.dietPlanAssigned,
                              imagePath: AppString.nutritionSvg,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                            fixedSize: Size(screenWidth(context) * .2, 28),
                            backgroundColor: AppColors.secondaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: textWidget(
                            title: AppString.select,
                            fontSize: screenWidth(context) * .03,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
              if (!dietViewModel.isPlanLoading && dietViewModel.trainerDietPlanList.isEmpty)
                EmptyWidget(
                  title: AppString.noDataFound,
                  imageSvg: AppString.nutritionSvg,
                  color: Colors.grey,
                )
            ],
          ),
        ),
      ),
    );
  }
}

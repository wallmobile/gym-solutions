import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipe_detail_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/favorites_button.dart';

import '../../../model/dashboard/recipes/diet_item_listing_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../new_workout/widgets/push_up_tile.dart';

class ThisWeekRecipeListingScreen extends StatelessWidget {
  final List<Diet> dietList;
  const ThisWeekRecipeListingScreen({super.key, required this.dietList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidget(
        context: context,
        mainWidget: textWidget(title: AppString.recipes, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
        elevation: 0,
        icon: Icons.arrow_back_ios_rounded,
        centerTitle: true,
        onPressed: () {
          navigateToPreviousScreen(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.newlyAddedThisWeek,
              style: textStyle(fontSize: screenWidth(context) * .04,fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: dietList.length,
                itemBuilder: (context, index){
                  final diet = dietList[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    onTap: () {
                      navigateToScreen(context, RecipeDetailScreen(masterItemId: diet.masterItemId));
                    },
                    horizontalTitleGap: 8,
                    leading: ImageTile(
                      image: diet.image,
                    ),
                    title: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(diet.isVegBool ? AppString.vegImg : AppString.nonVegImg, width: 10),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            diet.itemName,
                            overflow: TextOverflow.ellipsis,
                            style: textStyle(fontSize: 12),
                          ),
                        )
                      ],
                    ),
                    subtitle: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (diet.prepTime.isNotEmpty) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                            decoration: BoxDecoration(color: AppColors.instance.shadowColor.withValues(alpha:.1), borderRadius: BorderRadius.circular(2)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  AppString.timeSvg,
                                  colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                                ),
                                Text(
                                  ' ${diet.prepTime} min',
                                  style: textStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          '${diet.calories} ${AppString.kcal}',
                          style: textStyle(fontSize: 12, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                    trailing: FavoritesButton(diet: diet),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

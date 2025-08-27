import 'package:flutter/material.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipe_detail_screen.dart';

import '../../../../model/dashboard/recipes/diet_item_listing_model.dart';
import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';
import '../../new_workout/my_workout_plan_screen.dart';
import '../../new_workout/widgets/push_up_tile.dart';

class RecipeItemCard extends StatelessWidget {
  final Diet diet;

  const RecipeItemCard({super.key, required this.diet});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navigateToScreen(context, RecipeDetailScreen(masterItemId: diet.masterItemId));
      },
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        child: Card(
          margin: EdgeInsets.zero,
          elevation: 2,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImageTile(
                image: diet.image,
                height: screenOriginalHeight(context) * .2,
                fit: BoxFit.fitHeight,
                width: screenHeight(context) * .5,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 4),
                  Image.asset(AppString.vegImg, width: 10),
                  const SizedBox(width: 6),
                  SizedBox(
                    width: screenHeight(context) * .45,
                    child: Text(
                      diet.itemName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 4),
                  Image.asset(AppString.kcalImg, width: 12),
                  const SizedBox(width: 4),
                  Text(
                    '${diet.calories} ${AppString.kcal}',
                    style: textStyle(fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecipeItemCardShimmer extends StatelessWidget {
  final double? height;
  const RecipeItemCardShimmer({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? screenHeight(context) * .4,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: ShimmerContainer(
              height: screenOriginalHeight(context) * .3,
              width: screenHeight(context) * .5,
            ),
          );
        },
      ),
    );
  }
}

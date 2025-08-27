import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/recipes/add_own_recipe_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipe_detail_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/this_week_recipe_listing_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/favorites_button.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/recipe_item_card.dart';
import 'package:strong_kiddo/view/widgets/banners_widget.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../../../view_model/dashboard/recipes/recipes_view_model.dart';
import '../../widgets/app_search_bar.dart';
import '../../widgets/reference_data_widget.dart';

class RecipesListingScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const RecipesListingScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<RecipesListingScreen> createState() => _RecipesListingScreenState();
}

class _RecipesListingScreenState extends State<RecipesListingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<RecipesViewModel>(context, listen: false);
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    dietViewModel.previousSelected = null;
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.trainerId = widget.trainerId;
    classesViewModel.customerTrainerUser(context: context);
    classesViewModel.parallelApiCall(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final recipesViewModel = context.watch<RecipesViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          title: textWidget(title: AppString.recipes, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_rounded, color: AppColors.instance.antiScaffoldColor),
            onPressed: () {
              navigateToPreviousScreen(context);
            },
          ),
          actions: [
            GestureDetector(
              onTap: () {
                navigateToScreen(context, const AddOwnRecipeScreen());
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 18, 0),
                child: Icon(Icons.add, color: AppColors.primaryLightColor, size: 24),
              ),
            ),
          ],
        ),
        body: CustomScrollView(
          controller: recipesViewModel.recipeScrollController,
          slivers: <Widget>[
            SliverAppBar(
              leading: const SizedBox.shrink(),
              expandedHeight: recipesViewModel.isContentAvailable? platFormHeight(context, .44) * 1.6 : platFormHeight(context, .25) * 1.6  ,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppSearchBar(
                        controller: recipesViewModel.searchController,
                        onChanged: (value) {
                          recipesViewModel.searchRecipe(context: context);
                        },
                        hintText: AppString.searchAnyRecipe,
                        onCancel: recipesViewModel.searchController.text.isNotEmpty
                            ? () {
                                recipesViewModel.onRecipeFilter(context, recipesViewModel.recipeFilters.first);
                              }
                            : null,
                      ),
                      SizedBox(height: screenOriginalHeight(context) * .02),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(text: AppString.tryOut, style: textStyle(fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600)),
                            TextSpan(
                                text: ' ${AppString.countPlus('1000')} ', style: textStyle(fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor)),
                            TextSpan(text: AppString.variousMsg, style: textStyle(fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      SizedBox(height: screenOriginalHeight(context) * .02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          textWidget(title: AppString.newlyAddedThisWeek, fontSize: 14, fontWeight: FontWeight.w600),
                          if (!recipesViewModel.newAddedLoading && recipesViewModel.newAddedRecipeDiet.dietList.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                navigateToScreen(
                                    context,
                                    ThisWeekRecipeListingScreen(
                                      dietList: recipesViewModel.newAddedRecipeDiet.dietList,
                                    ));
                              },
                              child: textWidget(title: AppString.seeAll, fontSize: 12, color: AppColors.primaryLightColor, fontWeight: FontWeight.normal),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (recipesViewModel.newAddedLoading) ...[const RecipeItemCardShimmer(), const SizedBox(height: 16)],
                      if (!recipesViewModel.newAddedLoading && recipesViewModel.newAddedRecipeDiet.dietList.isNotEmpty)
                        SizedBox(
                          height: screenOriginalHeight(context) * .3,
                          child: ListView.separated(
                            separatorBuilder: (context, index) => const SizedBox(width: 12),
                            itemCount: recipesViewModel.newAddedRecipeDiet.dietList.length,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.zero,
                            itemBuilder: (context, index) {
                              final model = recipesViewModel.newAddedRecipeDiet.dietList[index];
                              return RecipeItemCard(
                                diet: model,
                              );
                            },
                          ),
                        ),
                      BannersWidget(content: recipesViewModel.advertisementContent, padding: EdgeInsets.zero),
                      if (!recipesViewModel.newAddedLoading && recipesViewModel.newAddedRecipeDiet.dietList.isEmpty)
                        EmptyWidget(title: AppString.noRecipeMsg, imageSvg: AppString.juiceSvg),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: textWidget(title: AppString.explore, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: PersistentHeader(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppString.adjustmentSvg,
                        height: 28,
                        colorFilter: ColorFilter.mode(
                          AppColors.primaryLightColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 40,
                          child: ListView.builder(
                            itemCount: recipesViewModel.recipeFilters.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final model = recipesViewModel.recipeFilters[index];
                              return GestureDetector(
                                onTap: () {
                                  recipesViewModel.onRecipeFilter(context, model);
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: model.isSpecial ? const EdgeInsets.fromLTRB(16, 0, 8, 0) : const EdgeInsets.symmetric(horizontal: 16),
                                  margin: const EdgeInsets.only(right: 8),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: model.isSelected ? AppColors.secondaryColor : Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      textWidget(
                                        title: model.name,
                                        fontSize: screenWidth(context) * .025,
                                        fontWeight: FontWeight.w500,
                                        color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                                      ),
                                      if (model.isSpecial) ...[
                                        const SizedBox(width: 4),
                                        Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                                        )
                                      ],
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (recipesViewModel.recipeDiet.dietList.isNotEmpty)
              SliverToBoxAdapter(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shrinkWrap: true,
                  itemCount: recipesViewModel.recipeDiet.dietList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final diet = recipesViewModel.recipeDiet.dietList[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      onTap: () {
                        navigateToScreen(context, RecipeDetailScreen(masterItemId: diet.masterItemId));
                      },
                      leading: ImageTile(image: diet.image),
                      title: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(diet.isVegBool ? AppString.vegImg : AppString.nonVegImg, width: 10),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              diet.itemName,
                              overflow: TextOverflow.ellipsis,
                              style: textStyle(fontSize: 12, fontWeight: FontWeight.w600),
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
                                    ' ${diet.prepTime} ${AppString.min}',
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
            if (recipesViewModel.recipeLoading && recipesViewModel.recipeDiet.dietList.isEmpty) const SliverToBoxAdapter(child: ListTileShimmer()),
            if (recipesViewModel.isLoadingMore)
              SliverToBoxAdapter(
                child: Center(
                    child: CircularProgressIndicator(
                  color: AppColors.primaryLightColor,
                  strokeWidth: 1,
                )),
              ),
            if (int.parse(recipesViewModel.recipeDiet.totalCount) <= 0 && recipesViewModel.recipeDiet.dietList.isEmpty)
              SliverToBoxAdapter(
                child: EmptyWidget(title: AppString.noRecipeMsg, imageSvg: AppString.juiceSvg),
              ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 16),
            ),
            const SliverToBoxAdapter(
              child: ReferenceDataWidget(),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 24),
            ),
          ],
        ),
      ),
    );
  }
}

class PersistentHeader extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  PersistentHeader({required this.child, this.height = 56.0});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      width: double.infinity,
      height: height,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(child: child),
    );
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}

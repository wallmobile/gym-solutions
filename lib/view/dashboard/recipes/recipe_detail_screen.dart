import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/recipes/recipes_listing_screen.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/favorites_button.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/recipes/recipes_view_model.dart';
import '../../widgets/reference_data_widget.dart';
import '../new_workout/widgets/layout_widget.dart';

class RecipeDetailScreen extends StatefulWidget {
  final String masterItemId;
  final bool showFavorite;

  const RecipeDetailScreen({super.key, required this.masterItemId, this.showFavorite = true});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<RecipesViewModel>(context, listen: false);
    classesViewModel.recipeDetails(context: context, masterItemId: widget.masterItemId);
  }


  @override
  Widget build(BuildContext context) {
    final recipesViewModel = context.watch<RecipesViewModel>();
    return LayoutWidget(
      child: Scaffold(
        body: recipesViewModel.detailsLoading || recipesViewModel.dietDetails == null
            ? Center(child: CircularProgressIndicator(color: AppColors.primaryLightColor))
            : Builder(builder: (context) {
                final diet = recipesViewModel.dietDetails!;
                return CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                      leading: IconButton(
                        icon: Icon(Icons.arrow_back_ios_rounded, color: AppColors.instance.antiScaffoldColor),
                        onPressed: () {
                          navigateToPreviousScreen(context);
                        },
                      ),
                      actions: [
                        if (widget.showFavorite)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 0, 18, 0),
                            child: FavoritesButton(diet: diet),
                          ),
                      ],
                      floating: false,
                      pinned: true,
                      expandedHeight: screenOriginalHeight(context) * .4,
                      flexibleSpace: FlexibleSpaceBar(
                        background: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: screenOriginalHeight(context) * .07,
                              ),
                              Stack(
                                children: [
                                  Center(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: ImageTile(
                                        image: diet.image,
                                        height: screenOriginalHeight(context) * .3,
                                        fit: BoxFit.fitWidth,
                                        width: double.maxFinite,
                                      ),
                                    ),
                                  ),
                                  if (diet.prepTime.isNotEmpty)
                                    Positioned(
                                      bottom: 10,
                                      right: 10,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(6),
                                          color: AppColors.blackColor,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(
                                              AppString.timeSvg,
                                              colorFilter: const ColorFilter.mode(AppColors.whiteColor, BlendMode.srcIn),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              '${AppString.prepTime} : ${diet.prepTime} ${AppString.min}',
                                              style: textStyle(fontSize: 10, color: Colors.white),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: PersistentHeader(
                        height: 120,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                horizontalTitleGap: 8,
                                title: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(diet.isVegBool ? AppString.vegImg : AppString.nonVegImg, width: 10),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        diet.itemName,
                                        style: textStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(AppString.kcalImg, width: 14),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${diet.calories} ${AppString.kcal}',
                                      style: textStyle(fontSize: 12, color: AppColors.primaryLightColor, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                decoration: BoxDecoration(color: AppColors.instance.lightBackgroundColor, borderRadius: BorderRadius.circular(6)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          AppString.protein.toUpperCase(),
                                          style: textStyle(fontSize: 12, color: Colors.grey),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(AppString.beansSvg),
                                            const SizedBox(width: 4),
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: diet.protiensInGms,
                                                    style: textStyle(fontWeight: FontWeight.w600),
                                                  ),
                                                  TextSpan(
                                                    text: ' ${AppString.g}',
                                                    style: textStyle(fontSize: 12, color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      height: 60,
                                      width: 1,
                                      decoration: BoxDecoration(border: Border.symmetric(vertical: BorderSide(color: AppColors.instance.shadowColor))),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          AppString.carbs.toUpperCase(),
                                          style: textStyle(fontSize: 12, color: Colors.grey),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(AppString.grainSvg),
                                            const SizedBox(width: 4),
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: diet.carbsInGms,
                                                    style: textStyle(fontWeight: FontWeight.w600),
                                                  ),
                                                  TextSpan(
                                                    text: ' ${AppString.g}',
                                                    style: textStyle(fontSize: 12, color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      height: 60,
                                      width: 1,
                                      decoration: BoxDecoration(
                                        border: Border.symmetric(
                                          vertical: BorderSide(color: AppColors.instance.shadowColor),
                                        ),
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppString.fats.toUpperCase(),
                                          style: textStyle(fontSize: 12, color: Colors.grey),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(AppString.juiceSvg),
                                            const SizedBox(width: 4),
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: diet.fatsInGms,
                                                    style: textStyle(fontWeight: FontWeight.w600),
                                                  ),
                                                  TextSpan(
                                                    text: ' ${AppString.g}',
                                                    style: textStyle(fontSize: 12, color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 6),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (diet.notes.isNotEmpty)
                              Text(
                                AppString.ingredients,
                                style: textStyle(fontWeight: FontWeight.w600),
                              ),
                            const SizedBox(height: 6),
                            Text(
                              diet.ingredients,
                              style: textStyle(fontSize: 12).copyWith(height: 1.6),
                            ),
                            const SizedBox(height: 16),
                            if (diet.notes.isEmpty)
                              Center(
                                child: EmptyWidget(
                                  title: AppString.noIngredientsMsg,
                                  imageSvg: AppString.ingredientSvg,
                                ),
                              ),
                          ],
                        ),
                      ),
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
                );
              }),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/articles/article_details_screen.dart';
import 'package:strong_kiddo/view/dashboard/articles/articles_favorite.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/recipes/widgets/recipe_item_card.dart';
import 'package:strong_kiddo/view/widgets/banners_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/articles/articles_view_model.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../widgets/reference_data_widget.dart';

class ArticlesScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const ArticlesScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<ArticlesViewModel>(context, listen: false);
    classesViewModel.initData(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    classesViewModel.parallelApiCall(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final articlesViewModel = context.watch<ArticlesViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          title: textWidget(title: AppString.articles, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_rounded, color: AppColors.instance.antiScaffoldColor),
            onPressed: () {
              navigateToPreviousScreen(context);
            },
          ),
        ),
        body: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              leading: const SizedBox.shrink(),
              expandedHeight: articlesViewModel.isContentAvailable ? platFormHeight(context, .42) * 1.3 : platFormHeight(context, .24) * 1.3,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: screenOriginalHeight(context) * .02),
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: [
                              TextSpan(text: AppString.readFrom, style: textStyle(fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600)),
                              TextSpan(
                                  text: ' ${AppString.countPlus('1000')} ', style: textStyle(fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor)),
                              TextSpan(text: AppString.variousArticles, style: textStyle(fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: screenOriginalHeight(context) * .02),
                      textWidget(title: AppString.curatedForYou, fontSize: 14, fontWeight: FontWeight.w600),
                      const SizedBox(height: 10),
                      if (articlesViewModel.articleLoading) RecipeItemCardShimmer(height: screenWidth(context) * .3),
                      if (!articlesViewModel.articleLoading)
                        SizedBox(
                          height: PlatformUtils.isMobile ? screenOriginalHeight(context) * .15 : screenWidth(context) * .4,
                          child: GridView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: articlesViewModel.curatedArticles.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 4,
                              childAspectRatio: PlatformUtils.isMobile ? .3 : .4,
                            ),
                            itemBuilder: (context, index) {
                              final article = articlesViewModel.curatedArticles[index];
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                onTap: () {
                                  navigateToScreen(context, ArticleDetailsScreen(article: article));
                                },
                                dense: true,
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: ImageTile(
                                    image: article.articleImage,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                title: Text(
                                  article.articleTitle,
                                  style: textStyle(fontSize: screenWidth(context) * .026),
                                ),
                                subtitle: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        article.articleCategory,
                                        style: textStyle(fontSize: screenWidth(context) * .02, color: AppColors.primaryLightColor),
                                      ),
                                    ),
                                    ArticlesFavorites(article: article, iconSize: 18),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 16),
                      BannersWidget(content: articlesViewModel.advertisementContent, padding: EdgeInsets.zero),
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
                            itemCount: articlesViewModel.articlesFilters.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final model = articlesViewModel.articlesFilters[index];
                              return GestureDetector(
                                onTap: () {
                                  articlesViewModel.onArticleFilter(context, model);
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
            SliverToBoxAdapter(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shrinkWrap: true,
                itemCount: articlesViewModel.articlesList.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final article = articlesViewModel.articlesList[index];
                  print(article.articleImage);
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    onTap: () {
                      navigateToScreen(context, ArticleDetailsScreen(article: article));
                    },
                    leading:ImageTile(image: article.articleImage,fit: BoxFit.cover),
                    title: Text(
                      article.articleTitle,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /*if (article.articleCategory.isNotEmpty) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                            decoration: BoxDecoration(color: AppColors.instance.shadowColor.withOpacity(.1), borderRadius: BorderRadius.circular(2)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  AppString.timeSvg,
                                  colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                                ),
                                Text(
                                  ' ${article.value} ${AppString.min}',
                                  style: textStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],*/
                        Text(
                          article.articleCategory,
                          style: textStyle(fontSize: 12, color: AppColors.primaryLightColor),
                        ),
                      ],
                    ),
                    trailing: ArticlesFavorites(article: article),
                  );
                },
              ),
            ),
            if (articlesViewModel.articleLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: ListTileShimmer(),
                ),
              ),
            if (articlesViewModel.isLoadingMore)
              SliverToBoxAdapter(
                child: Center(
                    child: CircularProgressIndicator(
                  color: AppColors.primaryLightColor,
                  strokeWidth: 1,
                )),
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

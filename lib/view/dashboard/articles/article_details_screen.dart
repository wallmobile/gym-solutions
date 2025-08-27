import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/articles/article_master.dart';
import 'package:strong_kiddo/view/dashboard/articles/articles_favorite.dart';
import 'package:strong_kiddo/view/widgets/tag_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../widgets/reference_data_widget.dart';
import '../new_workout/widgets/empty_widget.dart';
import '../new_workout/widgets/layout_widget.dart';
import '../new_workout/widgets/push_up_tile.dart';
import '../recipes/recipes_listing_screen.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final Article article;
  const ArticleDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return LayoutWidget(
      child: Scaffold(
        body: CustomScrollView(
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 18, 0),
                  child: ArticlesFavorites(article: article, iconSize: 28),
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
                        height: screenOriginalHeight(context) * .1,
                      ),
                      Stack(
                        children: [
                          Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: ImageTile(
                                image: article.articleImage,
                                height: screenOriginalHeight(context) * .3,
                                fit: BoxFit.cover,
                                width: double.maxFinite,
                              ),
                            ),
                          ),
                          if (article.articleLikesCount.isNotEmpty)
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
                                    Icon(Icons.favorite_outline_outlined, size: 12, color: Colors.white),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${article.articleLikesCount} ${AppString.likes}',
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
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  dense: true,
                  horizontalTitleGap: 8,
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          article.articleTitle,
                          style: textStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      TagWidget(
                        title: article.articleCategory,
                        textColor: AppColors.primaryLightColor,
                        backgroundColor: AppColors.primaryLightColor.withValues(alpha: .1),
                      )
                    ],
                  ),
                  subtitle: Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.articleSubTitle,
                          style: textStyle(fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        Divider(color: AppColors.instance.shadowColor),
                      ],
                    ),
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
                    if (article.articleBody.isNotEmpty)
                      Text(
                        article.articleBody,
                        style: textStyle(fontWeight: FontWeight.w400),
                      ),
                    const SizedBox(height: 16),
                    if (article.articleBody.isEmpty)
                      Center(
                        child: EmptyWidget(
                          title: "Article Description not available",
                          imageSvg: AppString.articlesImg,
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
        ),
      ),
    );
  }
}

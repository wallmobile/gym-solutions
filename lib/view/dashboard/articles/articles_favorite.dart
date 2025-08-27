import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/model/dashboard/articles/article_master.dart';

import '../../../../utils/app_colors.dart';
import '../../../view_model/dashboard/articles/articles_view_model.dart';

class ArticlesFavorites extends StatefulWidget {
  final Article article;
  final double iconSize;
  const ArticlesFavorites({super.key, required this.article, this.iconSize = 24});

  @override
  State<ArticlesFavorites> createState() => _ArticlesFavoritesState();
}

class _ArticlesFavoritesState extends State<ArticlesFavorites> {
  @override
  Widget build(BuildContext context) {
    final articlesViewModel = context.watch<ArticlesViewModel>();
    return GestureDetector(
      onTap: () {
        if (widget.article.articleFavorite) {
          articlesViewModel.removeArticleFavorites(context: context, articleId: widget.article.articleId);
        } else {
          articlesViewModel.addArticleFavorite(context: context, articleId: widget.article.articleId);
        }
        setState(() {
          widget.article.articleFavorite = !widget.article.articleFavorite;
        });
      },
      child: widget.article.articleFavorite
          ? Icon(
              Icons.favorite,
              color: AppColors.redCherry,
              size: widget.iconSize,
            )
          : Icon(
              Icons.favorite_border_outlined,
              color: AppColors.instance.labelColor,
              size: widget.iconSize,
            ),
    );
  }
}

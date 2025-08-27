import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/articles/article_category.dart';
import 'package:strong_kiddo/model/dashboard/articles/article_master.dart';
import 'package:strong_kiddo/view/dashboard/articles/article_category_bottomsheet.dart';

import '../../../model/api_response_model.dart';
import '../../../model/dashboard/advertisement_content.dart';
import '../../../model/dashboard/new_workout/filter.dart';
import '../../../network/api_constants.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_api_helper.dart';
import '../../../utils/utils.dart';

class ArticlesViewModel extends ChangeNotifier {
  ///Variables
  String customerUserId = '';
  String trainerId = '';

  List<Filter> articlesFilters = [
    Filter(name: AppString.all, value: 'all', isSelected: true),
    Filter(name: AppString.category, value: 'category', isSelected: false, isSpecial: true),
    Filter(name: AppString.favourites, value: "favourites", isSelected: false),
  ];

  final searchController = TextEditingController();

  bool articleLoading = false;
  bool detailsLoading = false;
  bool listLoading = false;
  bool isLoadingMore = false;

  void setArticleLoading(bool value) {
    articleLoading = value;
    notifyListeners();
  }

  void setDetailsLoading(bool value) {
    detailsLoading = value;
    notifyListeners();
  }

  void setListLoading(bool value) {
    listLoading = value;
    notifyListeners();
  }

  void setLoadingMore(bool value) {
    isLoadingMore = value;
    notifyListeners();
  }

  void initData({required String customerUserId, required String trainerId}) {
    this.customerUserId = customerUserId;
    this.trainerId = trainerId;
    notifyListeners();
  }

  void parallelApiCall({required BuildContext context}) {
    articlesList.clear();
    applyFilter("all");
    notifyListeners();
    Future.wait([
      getBanners(),
      articles(context: context),
    ]);
  }

  void applyFilter(String value) {
    articlesFilters.forEach((element) => element.isSelected = false);
    if (value == "all") {
      articlesFilters.first.isSelected = true;
      isFavorite = false;
      articlesList.clear();
      selectedCategory = null;
    }
    if (value == "category") {
      isFavorite = false;
      articlesFilters.forEach((element) {
        if (element.value == value) {
          element.isSelected = true;
        } else {
          element.isSelected = false;
        }
        notifyListeners();
      });
    }
    if (value == "favourites") {
      isFavorite = true;
      articlesList.clear();
      selectedCategory = null;
      articlesFilters.last.isSelected = true;
    }
    notifyListeners();
  }

  void onArticleFilter(BuildContext context, Filter model) {
    applyFilter(model.value);
    switch (model.value) {
      case 'all':
        isFavorite = false;
        articles(context: context);
        break;
      case 'category':
        isFavorite = false;
        showArticleCategorySheet(
          context: context,
        );
        break;
      case 'favourites':
        setArticleLoading(true);
        isFavorite = true;
        articles(context: context);
        break;
    }
  }

  void selectCategory(ArticleCategory model) {
    categoryList.forEach((element) {
      if (element == model) {
        element.isSelected = true;
      } else {
        element.isSelected = false;
      }
      notifyListeners();
    });
  }

  ///------------------------------------Ad Banners-----------------------------------------------------///

  AdvertisementContent advertisementContent = AdvertisementContent();
  bool get isContentAvailable => advertisementContent.carouselContent.isNotEmpty;

  Future<void> getBanners() async {
    try {
      advertisementContent = await CommonApiHelper.instance.getAdvertisementContent(screenName: 'ARTICALS');
    } catch (_) {}
  }

  bool isFavorite = false;
  ArticleMaster? articleMaster;

  List<Article> articlesList = [];
  List<Article> curatedArticles = [];

  Future articles({required BuildContext context}) async {
    try {
      setArticleLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().articles,
        params: {
          "CustomerUserId": customerUserId,
          "CategoryId": selectedCategory?.categoryId ?? '',
          "IsFavorite": isFavorite ? "1" : '',
        },
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        articleMaster = articleMasterFromJson(jsonResponse.data!);
        articlesList.addAll(articleMaster!.articles);
        if (articlesList.isNotEmpty && articlesList.length > 3) {
          articlesList.shuffle();
          curatedArticles = articlesList.sublist(0, 3);
        }
        setArticleLoading(false);
      } else {
        setArticleLoading(false);
        setLoadingMore(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('articles=========>$e');
      setArticleLoading(false);
      setLoadingMore(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  var categoryList = <ArticleCategory>[];
  ArticleCategory? selectedCategory;
  void setPreviousSelected(ArticleCategory? category) {
    selectedCategory = category;
    notifyListeners();
  }

  Future fetchArticleCategory({required BuildContext context}) async {
    try {
      setListLoading(true);
      ApiResponseModel jsonResponse = await NetworkManager.makeAPICall(
        path: ApiConstants().articleCategory,
        params: {},
      );
      if (jsonResponse.statusCode?.compareTo("200") == 0 && jsonResponse.status?.compareTo("success") == 0 && jsonResponse.data != null) {
        final response = jsonDecode(jsonResponse.data!);
        categoryList = List.from(response['CategoryList'].map((e) => ArticleCategory.fromJson(e)));
        if (selectedCategory != null) {
          categoryList.forEach((element) {
            if (element.categoryId == selectedCategory!.categoryId) {
              element.isSelected = true;
            }
            notifyListeners();
          });
        }

        setListLoading(false);
      } else {
        setListLoading(false);
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, jsonResponse.message!);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('fetchArticleCategory=========>$e');
      setListLoading(false);
      if (e is IOException) {
        if (context.mounted) Utils().showErrorMessage(context, "Oops..! Internet", "Please Check Your Connection");
      } else {
        if (context.mounted) Utils().showErrorMessage(context, AppString.message, e.toString());
      }
    }
  }

  void addArticleFavorite({required BuildContext context, required String articleId}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().addArticleFavorite,
        params: {
          "CustomerUserId": customerUserId,
          "ArticleId": articleId,
        },
      );
      curatedArticles.forEach((e) {
        if (e.articleId == articleId) {
          e.articleFavorite = true;
        }
        notifyListeners();
      });
    } catch (e) {
      debugPrint('addArticleFavorite=========>$e');
    }
  }

  void removeArticleFavorites({required BuildContext context, required String articleId}) async {
    try {
      await NetworkManager.makeAPICall(
        path: ApiConstants().removeArticleFavorites,
        params: {
          "CustomerUserId": customerUserId,
          "ArticleId": articleId,
        },
      );
      curatedArticles.forEach((e) {
        if (e.articleId == articleId) {
          e.articleFavorite = false;
        }
        notifyListeners();
      });
    } catch (e) {
      debugPrint('removeArticleFavorites=========>$e');
    }
  }
}

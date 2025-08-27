import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/articles/articles_view_model.dart';
import '../new_workout/widgets/square_filled_button.dart';

void showArticleCategorySheet({
  required BuildContext context,
}) {
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    useSafeArea: true,
    builder: (context) {
      return ArticleCategoryBottomsheet();
    },
  );
}

class ArticleCategoryBottomsheet extends StatefulWidget {
  const ArticleCategoryBottomsheet({
    super.key,
  });

  @override
  State<ArticleCategoryBottomsheet> createState() => _ArticleCategoryBottomsheetState();
}

class _ArticleCategoryBottomsheetState extends State<ArticleCategoryBottomsheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<ArticlesViewModel>(context, listen: false);
    await classesViewModel.fetchArticleCategory(context: context);
  }

  String errorString = '';
  @override
  Widget build(BuildContext context) {
    final articlesViewModel = context.watch<ArticlesViewModel>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {},
      child: Container(
        height: screenOriginalHeight(context) * .7,
        decoration: BoxDecoration(
          color: AppColors.instance.whiteBlack,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 4,
              width: 70,
              margin: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: AppColors.instance.shadowColor,
              ),
            ),
            textWidget(title: AppString.selectCategory, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 16),
            if (articlesViewModel.listLoading) const Expanded(child: Center(child: CircularProgressIndicator())),
            if (!articlesViewModel.listLoading && articlesViewModel.categoryList.isNotEmpty)
              Expanded(
                child: ListView.separated(
                  itemCount: articlesViewModel.categoryList.length,
                  separatorBuilder: (context, index) => const Divider(color: Colors.grey),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    final model = articlesViewModel.categoryList[index];
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      onTap: () {
                        articlesViewModel.selectCategory(model);
                      },
                      leading: Text(model.categoryName),
                      trailing: model.isSelected
                          ? Icon(Icons.check_circle, color: AppColors.secondaryColor, size: 24)
                          : const Icon(
                              Icons.check,
                              color: Colors.grey,
                              size: 20,
                            ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 16),
            Container(
              height: 48,
              margin: const EdgeInsets.fromLTRB(40, 0, 40, 0),
              child: SquareFilledButton(
                onTap: () {
                  final category = articlesViewModel.categoryList.firstWhereOrNull((element) => element.isSelected);
                  if (category != null) {
                    errorString = '';
                    articlesViewModel.setPreviousSelected(category);
                    articlesViewModel.articlesList.clear();
                    articlesViewModel.articles(context: context);
                    navigateToPreviousScreen(context);
                  } else {
                    setState(() {
                      errorString = AppString.selectCategory;
                    });
                  }
                },
                title: AppString.submit,
                color: AppColors.secondaryColor,
              ),
            ),
            if (errorString.isNotEmpty) ...[
              const SizedBox(height: 10),
              textWidget(title: errorString, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500, color: Colors.redAccent),
            ],
            const SizedBox(height: 20)
          ],
        ),
      ),
    );
  }
}

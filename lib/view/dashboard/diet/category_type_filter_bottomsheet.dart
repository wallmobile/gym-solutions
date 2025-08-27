import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:provider/provider.dart';

import '../../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../new_workout/widgets/square_filled_button.dart';

void showCategoryTypeFilterSheet({
  required BuildContext context,
  required dynamic Function(String) onTap,
  required dynamic Function(bool) onPopInvoked,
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
      return CategoryTypeFilterSheet(
        onTap: onTap,
        onPopInvoked: onPopInvoked,
      );
    },
  );
}

class CategoryTypeFilterSheet extends StatefulWidget {
  final Function(String) onTap;
  final Function(bool) onPopInvoked;

  const CategoryTypeFilterSheet({super.key, required this.onTap, required this.onPopInvoked});

  @override
  State<CategoryTypeFilterSheet> createState() => _CategoryTypeFilterSheetState();
}

class _CategoryTypeFilterSheetState extends State<CategoryTypeFilterSheet> with SingleTickerProviderStateMixin {
  final GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    await dietViewModel.fetchDietCategory(context);
  }

  String errorString = '';

  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        final b = dietViewModel.dietCategoryList.dietCategory?.any((element) => element.isSelected == true);
        widget.onPopInvoked(b ?? false);
      },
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
            if (dietViewModel.isCategoryLoading) const Expanded(child: Center(child: CircularProgressIndicator())),
            if (!dietViewModel.isCategoryLoading && dietViewModel.dietCategoryList.dietCategory != null)
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => const Divider(color: Colors.grey),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    final model = dietViewModel.dietCategoryList.dietCategory![index];
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      onTap: () {
                        setState(() {
                          dietViewModel.dietCategoryList.dietCategory?.forEach((element) => element.isSelected = false);
                          model.isSelected = !model.isSelected;
                        });
                      },
                      leading: Text("${dietViewModel.dietCategoryList.dietCategory![index].dietCategoryName}"),
                      trailing: model.isSelected ? Icon(Icons.check_circle, color: AppColors.secondaryColor, size: 24) : const Icon(Icons.check, color: Colors.grey, size: 20),
                    );
                  },
                  itemCount: dietViewModel.dietCategoryList.dietCategory!.length,
                ),
              ),
            const SizedBox(height: 16),
            Container(
              height: 48,
              margin: const EdgeInsets.fromLTRB(40, 0, 40, 0),
              child: SquareFilledButton(
                onTap: () {
                  final category = dietViewModel.dietCategoryList.dietCategory?.firstWhereOrNull((element) => element.isSelected);
                  widget.onTap(category?.dietCategoryId ?? '');
                  dietViewModel.setPreviousSelected(category);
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

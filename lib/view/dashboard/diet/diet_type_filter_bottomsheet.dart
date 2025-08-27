
import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/filter.dart';

import '../../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../new_workout/widgets/square_filled_button.dart';

void showDietTypeFilterSheet({required BuildContext context, required dynamic Function(String) onTap, required dynamic Function(bool) onPopInvoked}){
   showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return DietTypeFilterSheet(onTap: onTap, onPopInvoked: onPopInvoked);
    },
  );
}

class DietTypeFilterSheet extends StatefulWidget {
  final Function(String) onTap;
  final Function(bool) onPopInvoked;

  const DietTypeFilterSheet({super.key, required this.onTap, required this.onPopInvoked});

  @override
  State<DietTypeFilterSheet> createState() => _DietTypeFilterSheetState();
}

class _DietTypeFilterSheetState extends State<DietTypeFilterSheet> with SingleTickerProviderStateMixin {
  var list = <Filter>[
    Filter(name: AppString.veg, value: 'veg', isSelected: false),
    Filter(name: AppString.nonVeg, value: "nonVeg", isSelected: false),
  ];
  String errorString = '';

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        final f = list.any((element) => element.isSelected == true);
        widget.onPopInvoked(f);
      },
      child: Container(
        height: screenOriginalHeight(context) *.35,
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
            textWidget(title: AppString.dietType, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemCount: list.length,
                padding: const EdgeInsets.only(left: 10),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final model = list[index];
                  return GestureDetector(
                    onTap: () {
                      list.forEach((element) {
                        if (element == model) {
                          element.isSelected = true;
                        } else {
                          element.isSelected = false;
                        }
                      });
                      errorString = '';
                      setState(() {});
                    },
                    child: Container(
                      width: double.maxFinite,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      color: AppColors.instance.whiteBlack,
                      child: ListTile(
                        trailing: model.isSelected ? Icon(Icons.check_circle, color: AppColors.secondaryColor, size: 24) : const Icon(Icons.check, color: Colors.grey, size: 20),
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 4,
                        dense: true,
                        title: Text(
                          model.name,
                          style: textStyle(
                            fontSize: screenWidth(context) * .03,
                            color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor,
                            fontWeight: model.isSelected ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              height: 48,
              margin: const EdgeInsets.fromLTRB(40, 0, 40, 0),
              child: SquareFilledButton(
                onTap: () {
                  errorString = '';
                  if (list.any((element) => element.isSelected)) {
                    final selectedValue = list
                        .firstWhere(
                          (element) => element.isSelected,
                    )
                        .value;
                    widget.onTap(selectedValue);
                  } else {
                    setState(() {
                      errorString = AppString.selectOptionMsg;
                    });
                  }
                },
                title: AppString.applyFilter,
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

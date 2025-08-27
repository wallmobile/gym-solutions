import 'package:flutter/material.dart';
import 'package:collection/collection.dart';

import '../../../../model/dashboard/new_workout/filter.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';
import '../../new_workout/widgets/square_filled_button.dart';

void showFilterSheet({
  required BuildContext context,
  required dynamic Function(String) onTap,
  required dynamic Function(bool) onPopInvoked,
  required List<Filter> list,
  required String title,
  Filter? previousSelected,
}) {
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return FilterSheet(
        onTap: onTap,
        list: list,
        title: title,
        onPopInvoked: onPopInvoked,
        previousSelected: previousSelected,
      );
    },
  );
}

class FilterSheet extends StatefulWidget {
  final Function(String) onTap;
  final Function(bool) onPopInvoked;
  final List<Filter> list;
  final String title;
  final Filter? previousSelected;

  const FilterSheet({super.key, required this.onTap, required this.list, required this.title, required this.onPopInvoked, required this.previousSelected});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> with SingleTickerProviderStateMixin {
  String errorString = '';

  @override
  void initState() {
    super.initState();
    widget.list.forEach((element) => element.isSelected = false);
    if(widget.previousSelected != null){
      widget.list.forEach((element) {
        if (element == widget.previousSelected!) {
          element.isSelected = true;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        widget.onPopInvoked(didPop);
      },
      child: Container(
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
            textWidget(title: widget.title, fontSize: screenWidth(context) * .038, fontWeight: FontWeight.w600),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 16),
            ListView.separated(
              separatorBuilder: (context, index) => const Divider(color: Colors.grey,height: 1),
              itemCount: widget.list.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemBuilder: (BuildContext context, int index) {
                final model = widget.list[index];
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  onTap: () {
                    setState(() {
                      widget.list.forEach((element) => element.isSelected = false);
                      model.isSelected = !model.isSelected;
                    });
                  },
                  leading: Text(
                    model.name,
                    style: textStyle(fontSize: 13),
                  ),
                  trailing: model.isSelected
                      ? Icon(Icons.check_circle, color: AppColors.secondaryColor, size: 24)
                      : const Icon(Icons.check, color: Colors.grey, size: 20),
                );
              },
            ),
            const SizedBox(height: 16),
            Container(
              height: 48,
              margin: const EdgeInsets.fromLTRB(40, 0, 40, 0),
              child: SquareFilledButton(
                onTap: () {
                  final filter = widget.list.firstWhereOrNull((element) => element.isSelected);
                  debugPrint('filter==>${ widget.list.first.name} ${ widget.list.first.value}');
                  if(filter != null && filter.isSelected){
                    Navigator.pop(context);
                    widget.onTap(filter.value);
                  }else{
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

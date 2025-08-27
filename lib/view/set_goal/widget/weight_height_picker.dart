import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';

weightHeightPicker({
  required BuildContext context,
  required int leftSideInitialItemPos,
  required dynamic leftSideOnSelectedItemChanged,
  required List<Widget> leftSideChildrenData,
  required int rightSideInitialItemPos,
  required dynamic rightSideOnSelectedItemChanged,
  required List<Widget> rightSideChildrenData,
}) {
  final width = MediaQuery.of(context).size.width;

  return Stack(
    alignment: Alignment.center,
    children: [
      Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                height: width * 0.8,
                child: CupertinoPicker(
                  diameterRatio: 9,
                  offAxisFraction: -0.3,
                  itemExtent: 60,
                  scrollController: FixedExtentScrollController(initialItem: leftSideInitialItemPos),
                  selectionOverlay: null,
                  backgroundColor: Colors.transparent,
                  onSelectedItemChanged: leftSideOnSelectedItemChanged,
                  children: leftSideChildrenData,
                ),
              ),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.circle, size: 8),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: width * 0.8,
                child: CupertinoPicker(
                  itemExtent: 60,
                  diameterRatio: 10,
                  offAxisFraction: 0,
                  scrollController: FixedExtentScrollController(initialItem: rightSideInitialItemPos),
                  selectionOverlay: null,
                  backgroundColor: Colors.transparent,
                  onSelectedItemChanged: rightSideOnSelectedItemChanged,
                  children: rightSideChildrenData,
                ),
              ),
            ),
          ],
        ),
      ),
      Positioned(
        left: 0,
        top: 0,
        bottom: 0,
        child: Container(
            width: 36,
            color: Colors.transparent,
            child: Image.asset(
              AppString.rightArrowImg,
              fit: BoxFit.fitWidth,
              width: 30,
              height: 30,
              color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
            )),
      ),
      Positioned(
        right: 0,
        top: 0,
        bottom: 0,
        child: Container(
            width: 24,
            color: Colors.transparent,
            child: Image.asset(
              AppString.leftArrowImg,
              fit: BoxFit.fitWidth,
              width: 30,
              height: 40,
              color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
            )),
      ),
    ],
  );
}

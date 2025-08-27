import 'package:flutter/material.dart';

import '../../../../utils/common_widgets.dart';

class TitleSubtitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color? titleColor;
  final Color? subTitleColor;
  final CrossAxisAlignment crossAxisAlignment;
  final double titleSize;
  final double subTitleSize;
  final FontWeight? subTitleFontWeight;
  final FontWeight? titleFontWeight;

  const TitleSubtitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.titleColor,
    this.subTitleColor,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.titleSize = .025,
    this.subTitleSize = .025,
    this.subTitleFontWeight,
    this.titleFontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        textWidget(title: title, fontSize: screenWidth(context) * titleSize, fontWeight: titleFontWeight ?? FontWeight.w700, color: titleColor),
        const SizedBox(height: 4),
        textWidget(title: subtitle, fontSize: screenWidth(context) * subTitleSize, fontWeight: subTitleFontWeight ?? FontWeight.w500,color: subTitleColor),
      ],
    );
  }
}

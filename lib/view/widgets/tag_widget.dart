import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../utils/app_colors.dart';

class TagWidget extends StatelessWidget {
  final String title;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsets? padding;
  final double? borderRadius;

  const TagWidget({super.key, required this.title, this.backgroundColor, this.textColor, this.padding, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 4),
        color: backgroundColor ?? AppColors.instance.shadowColor,
      ),
      child: Text(
        title,
        style: textStyle(fontSize: 12, color: textColor ?? AppColors.instance.textColor, fontWeight: FontWeight.w500),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/common_widgets.dart';

class SquareFilledButton extends StatelessWidget {
  final Function() onTap;
  final String title;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Color borderColor;
  final Color textColor;
  final double borderRadius;

  const SquareFilledButton({
    super.key,
    required this.onTap,
    required this.title,
    this.padding,
    this.margin,
    this.color,
    this.borderColor = Colors.transparent,
    this.textColor = Colors.white,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.maxFinite,
        padding: padding ?? const EdgeInsets.symmetric(vertical: 10),
        margin: margin,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color ?? AppColors.primaryLightColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
        ),
        child: textWidget(
          title: title,
          fontSize: screenWidth(context) * 0.03,
          color: textColor,
          overflow: TextOverflow.ellipsis,
          fontWeight: FontWeight.w500,
          maxLines: 2,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class SquareIconButton extends StatelessWidget {
  final Function() onTap;
  final String title;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color iconColor;
  final Color borderColor;
  final Color textColor;
  final double borderRadius;
  final double iconSize;
  final double gap;
  final IconData? icon;
  final bool prefix;

  const SquareIconButton({
    super.key,
    required this.onTap,
    required this.title,
    this.padding,
    this.color,
    this.iconColor = AppColors.whiteColor,
    this.borderColor = Colors.transparent,
    this.textColor = Colors.white,
    this.borderRadius = 12,
    this.icon,
    this.prefix = true,
    this.iconSize = 24,
    this.gap = 12,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.maxFinite,
        padding: padding ?? const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color ?? AppColors.primaryLightColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefix) ...[
              Icon(icon ?? Icons.add, color: iconColor, size: iconSize),
              SizedBox(width: gap),
            ],
            textWidget(
              title: title,
              fontSize: screenWidth(context) * 0.03,
              color: textColor,
              fontWeight: FontWeight.w500,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
            if (!prefix) ...[
              SizedBox(width: gap),
              Icon(icon ?? Icons.add, color: iconColor, size: iconSize),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';

class ShadowContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Border? border;
  final double spreadRadius;
  final double borderRadius;
  final double blurRadius;
  final Function()? onTap;
  final AlignmentGeometry? alignment;
  final Color? color;
  final Color? shadowColor;

  const ShadowContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.alignment,
    this.spreadRadius = 2,
    this.borderRadius = 5,
    this.blurRadius = 10,
    this.color,
    this.shadowColor,
    this.onTap,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        margin: margin,
        alignment: alignment,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          color: color ?? Theme.of(context).scaffoldBackgroundColor,
          border: border,
          boxShadow: [
            BoxShadow(
              blurRadius: blurRadius,
              color: shadowColor ?? AppColors.instance.shadowColor,
              spreadRadius: spreadRadius,
              offset: const Offset(1, 1),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

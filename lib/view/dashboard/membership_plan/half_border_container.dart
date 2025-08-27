import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';

class HalfBorderContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final void Function()? onTap;
  const HalfBorderContainer({super.key, required this.child, this.padding, this.backgroundColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryLightColor, AppColors.instance.scaffoldBack],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Container(
          decoration: BoxDecoration(
            color:  backgroundColor ?? AppColors.instance.whiteBlack,
            borderRadius: BorderRadius.circular(8),
          ),
          margin: EdgeInsets.all(1.3),
          padding: padding ?? const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
          child: child,
        ),
      ),
    );
  }
}

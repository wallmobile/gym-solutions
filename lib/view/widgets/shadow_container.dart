import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../utils/app_colors.dart';

class ShadowContainer extends StatelessWidget {
  final String title;

  const ShadowContainer({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      decoration: BoxDecoration(color: AppColors.instance.shadowColor, borderRadius: BorderRadius.circular(2)),
      child: Text(
        title,
        style: textStyle(fontWeight: FontWeight.w400,fontSize: 10),
      ),
    );
  }
}

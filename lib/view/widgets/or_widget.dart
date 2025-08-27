import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';



class OrWidget extends StatelessWidget {
  const OrWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Expanded(
          child: Divider(
            height: 1,
            color: Colors.grey.shade400,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          AppString.or,
          style: textStyle(fontSize: screenWidth(context) * .03, color: AppColors.secondaryColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Divider(
            height: 1,
            color: Colors.grey.shade400,
          ),
        ),
      ],
    );
  }
}

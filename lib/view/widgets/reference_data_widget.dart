import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../utils/utils.dart';

class ReferenceDataWidget extends StatelessWidget {
  final String? note;
  const ReferenceDataWidget({super.key, this.note});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      softWrap: true,
      text: TextSpan(
        children: [
          TextSpan(
            text: note ?? AppString.workoutReferenceNote,
            style: textStyle(
              fontSize: screenWidth(context) * .025,
              color: AppColors.instance.textColor.withValues(alpha:.5),
              fontWeight: FontWeight.w400,
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: () {
                Utils.launchUrlUtils(AppString.referenceDataLink);
              },
              child: Text(
                AppString.referenceData,
                style: textStyle(
                  fontSize: screenWidth(context) * .025,
                  color: AppColors.primaryLightColor,
                  fontWeight: FontWeight.w400,
                ).copyWith(decoration: TextDecoration.underline),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';

import '../../utils/app_colors.dart';
import '../../utils/common_widgets.dart';

class MandatoryTextWidget extends StatelessWidget {
  final String title;
  final bool isMandatory;
  final double sizeFactor;

  const MandatoryTextWidget({super.key, required this.title, required this.isMandatory, this.sizeFactor = 0.03});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(children: [
        WidgetSpan(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              title,
              style: textStyle(
                fontSize: screenWidth(context) * sizeFactor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        if (isMandatory)
          TextSpan(
            text: "*",
            style: textStyle(fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w600, color: AppColors.redCherry),
          ),
      ]),
    );
  }
}

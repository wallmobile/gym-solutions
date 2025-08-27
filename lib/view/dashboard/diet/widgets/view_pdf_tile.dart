import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/common_widgets.dart';
import '../../../../utils/utils.dart';


class ViewPdfTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String pdfLink;

  const ViewPdfTile({super.key, required this.title, required this.subtitle, required this.pdfLink});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200, width: 2.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ListTile(
        // title: Text(
        //   title,
        //   style: textStyle(fontWeight: FontWeight.w600),
        // ),
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        title: Text(
          subtitle,
          style: textStyle(fontWeight: FontWeight.w500, fontSize: 12),
        ),
        trailing: pdfLink.isEmpty
            ? const SizedBox(height: 10, width: 10)
            : TextButton(
                onPressed: () => kIsWeb ? Utils.launchUrlINAppBrowser(pdfLink) : Utils.launchUrlUtils(pdfLink),
                style: TextButton.styleFrom(
                  surfaceTintColor: AppColors.primaryLightColor,
                  overlayColor: AppColors.primaryLightColor,
                ),
                child: Text(
                  'View PDF',
                  style: textStyleWidget(screenWidth(context) * .025, AppColors.primaryLightColor, FontWeight.w500).copyWith(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
      ),
    );
  }
}

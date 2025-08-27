import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/common_widgets.dart';

class NextListTile extends StatelessWidget {
  final String imagePath;
  final String title;
  final void Function() onTap;
  final void Function() onIconTap;
  final Widget? icon;

  const NextListTile({super.key, required this.imagePath, required this.title, required this.onTap, required this.onIconTap, this.icon});

  @override
  Widget build(BuildContext context) {
    final isSvg = imagePath.contains('.svg');
    return GestureDetector(
      onTap: onTap,
      child: ShadowContainer(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          dense: true,
          leading: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: isSvg
                  ? SvgPicture.asset(imagePath, width: 30)
                  : Image.asset(
                      imagePath,
                      width: 30,
                    ),
            ),
          ),
          title: textWidget(title: title, fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500),
          trailing: CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.greyColor.withValues(alpha:0.2),
            child: GestureDetector(
              onTap: onIconTap,
              child: icon ?? Icon(Icons.arrow_forward, size: 20, color: AppColors.instance.antiScaffoldColor),
            ),
          ),
        ),
      ),
    );
  }
}

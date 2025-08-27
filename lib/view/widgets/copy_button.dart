import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/utils/utils.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';

class CopyButton extends StatelessWidget {
  final String text;
  final double height;
  const CopyButton({super.key, required this.text, this.height = 18});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: text));
        if (!PlatformUtils.isMobile) {
          Utils().toastMessage(message: 'Copied', backgroundColor: AppColors.primaryLightColor);
        }
      },
      child: SvgPicture.asset(
        AppString.copySvg,
        height: height,
        colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn),
      ),
    );
  }
}

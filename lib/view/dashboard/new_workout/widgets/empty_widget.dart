import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';

class EmptyWidget extends StatelessWidget {
  final String title;
  final String imageSvg;
  final Color? color;

  const EmptyWidget({super.key, required this.title, this.imageSvg = AppString.emptyDumbbellSvg, this.color});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        children: [
          const SizedBox(height: 30),
          if (imageSvg.contains(".png") || imageSvg.contains(".jpg"))
            Image.asset(imageSvg, height: 44)
          else
            SvgPicture.asset(imageSvg, height: 44, colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null),
          const SizedBox(height: 16),
          textWidget(
            title: title,
            fontSize: screenWidth(context) * .03,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

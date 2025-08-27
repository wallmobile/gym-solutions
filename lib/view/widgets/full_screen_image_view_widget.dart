import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../utils/app_string.dart';

class FullScreenImageViewWidget extends StatefulWidget {
  final String imageUrl;
  const FullScreenImageViewWidget({
    super.key,
    required this.imageUrl
  });

  @override
  State<FullScreenImageViewWidget> createState() => _FullScreenImageViewWidgetState();
}

class _FullScreenImageViewWidgetState extends State<FullScreenImageViewWidget> {

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: appBarWidget(
        context: context,
        mainWidget: textWidget(title: "", fontSize: screenWidth * 0.04,fontWeight: FontWeight.w600),
        elevation: 0,
        centerTitle: true,
        icon: Icons.arrow_back_ios_rounded,
        onPressed: () {
          navigateToPreviousScreen(context);
        },
      ),
      body: Center(
        child: PhotoView(
          imageProvider: NetworkImage(widget.imageUrl),
          minScale: PhotoViewComputedScale.contained,
          errorBuilder: (context, url, error) => Image.asset(AppString.blankImg, width: screenWidth),
          maxScale: PhotoViewComputedScale.covered * 2,
          backgroundDecoration: BoxDecoration(
            color:AppColors.blackColor,
          ),
        ),
      ),
    );
  }
}
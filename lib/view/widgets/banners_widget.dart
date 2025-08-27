import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/advertisement_content.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../dashboard/new_workout/widgets/push_up_tile.dart';

class BannersWidget extends StatelessWidget {
  final AdvertisementContent content;
  final EdgeInsets? padding;
  final double? imageHeight;

  const BannersWidget({super.key, required this.content, this.padding, this.imageHeight});

  @override
  Widget build(BuildContext context) {
    if (content.carouselContent.isEmpty) {
      return SizedBox.shrink();
    }
    return ListView.separated(
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemCount: content.carouselContent.length,
      shrinkWrap: true,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final banner = content.carouselContent[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: ImageTile(
            image: banner.image,
            fit: BoxFit.fill,
            height: imageHeight ?? screenWidth(context) * .4,
            width: double.maxFinite,
          ),
        );
      },
    );
  }
}

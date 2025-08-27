import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

class ContainerShimmerWidget extends StatefulWidget {
  final double widthRatio;
  final double heightRatio;
  const ContainerShimmerWidget(
      {super.key, required this.widthRatio, required this.heightRatio});

  @override
  State<ContainerShimmerWidget> createState() => _ContainerShimmerWidgetState();
}

class _ContainerShimmerWidgetState extends State<ContainerShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: AppColors.whiteColor,
      child: Container(
        width: widget.widthRatio,
        height: widget.heightRatio,
        decoration: BoxDecoration(
            color: isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
            borderRadius: BorderRadius.circular(5)
        ),
      ),
    );
  }
}
class CircleAvatarShimmerWidget extends StatefulWidget {
  final double width, height;
  const CircleAvatarShimmerWidget({super.key, required this.width, required this.height});

  @override
  State<CircleAvatarShimmerWidget> createState() => _CircleAvatarShimmerWidgetState();
}

class _CircleAvatarShimmerWidgetState extends State<CircleAvatarShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerDarkColor.withValues(alpha:0.2),
      highlightColor: AppColors.shimmerLightColor.withValues(alpha:0.3),
      child: Container(
        width: widget.width,
        height: widget.height,
        clipBehavior: Clip.antiAlias,
        decoration:  BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).primaryColor
        ),
      ),
    );
  }
}


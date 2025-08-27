import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_colors.dart';

class ContainerDeskTopShimmerWidget extends StatefulWidget {
  final double widthRatio;
  final double heightRatio;
  const ContainerDeskTopShimmerWidget({super.key, required this.widthRatio, required this.heightRatio});

  @override
  State<ContainerDeskTopShimmerWidget> createState() =>
      _ContainerDeskTopShimmerWidgetState();
}

class _ContainerDeskTopShimmerWidgetState
    extends State<ContainerDeskTopShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: AppColors.whiteColor,
      child: Container(
        width: widget.widthRatio,
        height: widget.heightRatio,
        decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withValues(alpha:0.8), borderRadius: BorderRadius.circular(5)),
      ),
    );
  }
}

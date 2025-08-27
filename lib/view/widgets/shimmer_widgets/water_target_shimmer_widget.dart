import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/common_widgets.dart';
import 'graph_shimmer_widget.dart';

class WaterTargetShimmerWidget extends StatefulWidget {
  final double widthRatio;
  const WaterTargetShimmerWidget({super.key,required this.widthRatio});


  @override
  State<WaterTargetShimmerWidget> createState() => _WaterTargetShimmerWidgetState();
}

class _WaterTargetShimmerWidgetState extends State<WaterTargetShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: AppColors.whiteColor,
        child: SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: widget.widthRatio - 10,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                ),
              ),
              const SizedBox(height: 10,),
              Container(
                width: widget.widthRatio - 10,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                ),
              ),
              const SizedBox(height: 10,),
              GraphShimmerWidget(widthRatio: widget.widthRatio -10,)
            ],
          ),
        ),
      ),
    );
  }
}

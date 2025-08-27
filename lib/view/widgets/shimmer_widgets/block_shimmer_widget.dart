import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/common_widgets.dart';

class BlockShimmerWidget extends StatefulWidget {
  final double widthRatio;
  const BlockShimmerWidget({super.key, required this.widthRatio});

  @override
  State<BlockShimmerWidget> createState() => _BlockShimmerWidgetState();
}

class _BlockShimmerWidgetState extends State<BlockShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal:10,vertical: 5),
      child: ListView.builder(
        itemCount: 10,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index){
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: AppColors.whiteColor,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              width: widget.widthRatio,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      padding: const EdgeInsets.only(right: 8,top: 10, bottom: 10,left: 8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                          )
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 70,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    ),
                                  ),
                                  const SizedBox(height: 5,),
                                  Container(
                                    width: 90,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 70,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    ),
                                  ),
                                  const SizedBox(height: 5,),
                                  Container(
                                    width: 90,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    ),
                                  ),
                                ],
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10,),
                          Center(
                            child: Container(
                              width: screenWidth(context) - 30,
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                              ),
                            ),
                          )
                        ],
                      )
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

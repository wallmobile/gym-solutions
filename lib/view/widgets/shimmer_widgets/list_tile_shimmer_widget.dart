import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

class ListTileShimmerWidget extends StatefulWidget {
  final double widthRatio, heightRatio;
  final Axis scrollDirection;
  final bool isMoreIconVisible,isTrailingButtonVisible;
  const ListTileShimmerWidget({
    super.key,
    required this.widthRatio,
    required this.heightRatio,
    required this.scrollDirection,
    required this.isMoreIconVisible,
    required this.isTrailingButtonVisible,
  });

  @override
  State<ListTileShimmerWidget> createState() => _ListTileShimmerWidgetState();
}

class _ListTileShimmerWidgetState extends State<ListTileShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: AppColors.whiteColor,
      child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: widget.scrollDirection,
          physics: const BouncingScrollPhysics(),
          itemCount: 20,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                  ),
                  const SizedBox(width: 5),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: widget.widthRatio - 20,
                        height: widget.heightRatio,
                        decoration: BoxDecoration(
                            color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                            borderRadius: BorderRadius.circular(5)
                        ),
                      ),
                      const SizedBox(height: 4,),
                      Container(
                        width: widget.widthRatio,
                        height: widget.heightRatio,
                        decoration: BoxDecoration(
                            color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                            borderRadius: BorderRadius.circular(5)
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [ widget.isMoreIconVisible ?
                      Container(
                          margin: const EdgeInsets.only(right: 5),
                          child: Column(
                            children: [
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              const SizedBox(height: 2),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              const SizedBox(height: 2),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                            ],
                          )
                      ): Container(),
                        widget.isTrailingButtonVisible ? Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: widget.widthRatio - 60,
                              height: widget.heightRatio,
                              decoration: BoxDecoration(
                                  color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                  borderRadius: BorderRadius.circular(5)
                              ),
                            ),
                            const SizedBox(height: 4,),
                            Container(
                              width: widget.widthRatio - 40,
                              height: widget.heightRatio,
                              decoration: BoxDecoration(
                                  color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                  borderRadius: BorderRadius.circular(5)
                              ),
                            ),
                          ],
                        ): Container()
                      ],
                    ),
                  )
                ],
              ),
            );
          }
      ),
    );
  }
}

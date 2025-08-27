import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

class CommunityPostShimmerWidget extends StatefulWidget {
  final double widthRatio, heightRatio;
  final Axis scrollDirection;
  const CommunityPostShimmerWidget({
    super.key,
    required this.widthRatio,
    required this.heightRatio,
    required this.scrollDirection,
  });

  @override
  State<CommunityPostShimmerWidget> createState() => _CommunityPostShimmerWidgetState();
}

class _CommunityPostShimmerWidgetState extends State<CommunityPostShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                                borderRadius: BorderRadius.circular(2)
                            ),
                          ),
                          const SizedBox(height: 4,),
                          Container(
                            width: widget.widthRatio,
                            height: widget.heightRatio,
                            decoration: BoxDecoration(
                                color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                borderRadius: BorderRadius.circular(2)
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              const SizedBox(width: 2),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              const SizedBox(width: 2),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    width: screenWidth,
                    height: screenHeight * 0.3,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(5)
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 3,top: 5),
                    width: screenWidth,
                    height: widget.heightRatio,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(2)
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 3),
                    width: screenWidth,
                    height: widget.heightRatio,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(2)
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 3),
                    width: screenWidth ,
                    height: widget.heightRatio,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(2)
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    width: widget.widthRatio,
                    height: widget.heightRatio,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(2)
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.favorite_rounded,
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                      ),
                      const SizedBox(width: 3),
                      Icon(
                        Icons.comment_outlined,
                        size: 22,
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                      ),
                      const SizedBox(width: 4),
                      const FaIcon(FontAwesomeIcons.shareFromSquare,size: 18)
                    ],
                  )
                ],
              ),
            );
          }
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

class ProfileShimmerWidget extends StatefulWidget {
  final double widthRatio, heightRatio;
  const ProfileShimmerWidget({
    super.key,
    required this.widthRatio,
    required this.heightRatio,
  });
  @override
  State<ProfileShimmerWidget> createState() => _ProfileShimmerWidgetState();
}

class _ProfileShimmerWidgetState extends State<ProfileShimmerWidget> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: AppColors.whiteColor,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: screenWidth * 0.3,
                height: 15,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5,),
              Container(
                width: widget.widthRatio,
                height: widget.heightRatio,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: screenWidth * 0.3,
                height: 15,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5,),
              Container(
                width: widget.widthRatio,
                height: widget.heightRatio,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: screenWidth * 0.3,
                    height: 15,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(5)
                    ),
                  ),
                  Container(
                    width: screenWidth * 0.3,
                    height: 15,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(5)
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5,),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: widget.heightRatio,
                      decoration: BoxDecoration(
                          color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                          borderRadius: BorderRadius.circular(5)
                      ),
                    ),
                  ),
                  const SizedBox(width: 4,),
                  Expanded(
                    child: Container(
                      height: widget.heightRatio,
                      decoration: BoxDecoration(
                          color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                          borderRadius: BorderRadius.circular(5)
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: screenWidth * 0.3,
                    height: 15,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(5)
                    ),
                  ),
                  Container(
                    width: screenWidth * 0.3,
                    height: 15,
                    decoration: BoxDecoration(
                        color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                        borderRadius: BorderRadius.circular(5)
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5,),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: widget.heightRatio,
                      decoration: BoxDecoration(
                          color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                          borderRadius: BorderRadius.circular(5)
                      ),
                    ),
                  ),
                  const SizedBox(width: 4,),
                  Expanded(
                    child: Container(
                      height: widget.heightRatio,
                      decoration: BoxDecoration(
                          color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                          borderRadius: BorderRadius.circular(5)
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: screenWidth * 0.3,
                height: 15,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5,),
              Container(
                width: widget.widthRatio,
                height: widget.heightRatio,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: screenWidth * 0.3,
                height: 15,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5,),
              Container(
                width: widget.widthRatio,
                height: widget.heightRatio,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: widget.widthRatio,
                height: 10,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 2),
              Container(
                width: widget.widthRatio,
                height: 10,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 2),
              Container(
                width: screenWidth * 0.3,
                height: 10,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5,),
              Container(
                width: widget.widthRatio,
                height: widget.heightRatio,
                decoration: BoxDecoration(
                    color:  isLightMode(context) ? Theme.of(context).primaryColor.withValues(alpha:0.8) : AppColors.primaryDarkSoftColor,
                    borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

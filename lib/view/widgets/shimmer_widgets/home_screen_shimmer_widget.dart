import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../../utils/app_colors.dart';

class HomeScreenShimmerWidget extends StatelessWidget {
  const HomeScreenShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: AppColors.whiteColor,
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).padding.top),
              Container(
                width: screenWidth(context),
                height: 80,
                decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withValues(alpha:0.8), borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: screenWidth(context),
                height: 300,
                decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withValues(alpha:0.8), borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5),
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 5),
                  child: AnimatedSmoothIndicator(
                    activeIndex: 1,
                    count: 5,
                    effect: ExpandingDotsEffect(
                        activeDotColor: Theme.of(context).primaryColor.withValues(alpha:0.8),
                        dotHeight: 3,
                        dotWidth: 15,
                        radius: 50
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index){
                    return Container(
                      margin: const EdgeInsets.only(right: 5),
                      width: screenWidth(context) * 0.85,
                      decoration: BoxDecoration(
                          color:  Theme.of(context).primaryColor.withValues(alpha:0.8),
                          borderRadius: BorderRadius.circular(5)
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10,),
              Container(
                width: screenWidth(context),
                height: 300,
                decoration: BoxDecoration(
                    color:  Theme.of(context).primaryColor.withValues(alpha:0.8), borderRadius: BorderRadius.circular(5)
                ),
              ),
              const SizedBox(height: 5,),
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 5),
                  child: AnimatedSmoothIndicator(
                    activeIndex: 1,
                    count: 5,
                    effect: ExpandingDotsEffect(
                        activeDotColor:  Theme.of(context).primaryColor.withValues(alpha:0.8),
                        dotHeight: 3,
                        dotWidth: 15,
                        radius: 50
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: screenWidth(context),
                height: 150,
                decoration: BoxDecoration(
                    color:  Theme.of(context).primaryColor.withValues(alpha:0.8),
                    borderRadius: BorderRadius.circular(5)
                ),

              )

            ],
          ),
        ),
      ),
    );
  }
}

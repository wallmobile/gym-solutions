import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/common_widgets.dart';

class ChallengeDescriptionWidget extends StatefulWidget {
  const ChallengeDescriptionWidget({super.key});

  @override
  State<ChallengeDescriptionWidget> createState() => _ChallengeDescriptionWidgetState();
}

class _ChallengeDescriptionWidgetState extends State<ChallengeDescriptionWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: AppColors.whiteColor,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerContainer(height: 200, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10,value: 0.3, context: context),
                    const SizedBox(height: 15),
                    shimmerContainer(height: 2, context: context),
                    const SizedBox(height: 20),
                    shimmerContainer(height: 10,value: 0.5, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 20),
                    shimmerContainer(height: 10,value: 0.5, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 20),
                    shimmerContainer(height: 10,value: 0.5, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 20),
                    shimmerContainer(height: 10,value: 0.5, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 20),
                    shimmerContainer(height: 10,value: 0.5, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 20),
                    shimmerContainer(height: 10,value: 0.5, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                    const SizedBox(height: 5),
                    shimmerContainer(height: 10, context: context),
                  ],
                ),
            ),
          ),
        ),
      ),
    );
  }
}

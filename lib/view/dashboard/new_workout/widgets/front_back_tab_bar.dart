import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../../../view_model/dashboard/new_workout/workout_view_model.dart';


class FrontBackTabBar extends StatefulWidget {
  const FrontBackTabBar({super.key});

  @override
  State<FrontBackTabBar> createState() => _FrontBackTabBarState();
}

class _FrontBackTabBarState extends State<FrontBackTabBar> with TickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = Provider.of<WorkoutTrackerViewModel>(context);
    return Consumer(
      builder: (context, value, child) {
        if (tabController.index != workoutTrackerViewModel.tabIndex) {
          tabController.animateTo(workoutTrackerViewModel.tabIndex);
        }
        return Container(
          height: 40,
          width: screenWidth(context)*.6,
          decoration: BoxDecoration(
            color: AppColors.secondaryColor.withValues(alpha:.2),
            borderRadius: BorderRadius.circular(24),
          ),
          child: TabBar(
            controller: tabController,
            indicator: BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: BorderRadius.circular(24),
            ),
            physics: const ClampingScrollPhysics(),
            splashBorderRadius: BorderRadius.circular(24),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            dividerHeight: 0,
            labelStyle: textStyleWidget(screenWidth(context) * .025, Colors.white, FontWeight.w600),
            unselectedLabelStyle: textStyleWidget(screenWidth(context) * .025, Colors.black87, FontWeight.w500),
            padding: EdgeInsets.zero,
            tabs:  <Widget>[
              Tab(
                text: AppString.front,
              ),
              Tab(
                text: AppString.back,
              ),
            ],
            onTap: (i) {
              workoutTrackerViewModel.setIsFrontBackToggle(i);
            },
          ),
        );
      },
    );
  }
}

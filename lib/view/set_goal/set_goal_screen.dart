import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/set_goal/goal_preference_screen.dart';
import 'package:strong_kiddo/view/set_goal/widget/option_popup.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../utils/data_persistence.dart';
import '../../utils/utils.dart';
import '../../view_model/set_goal/set_goal_view_model.dart';
import '../dashboard/home/normal_bottom_navigation_bar.dart';

class SetGoalScreen extends StatefulWidget {
  final bool isSignUpFlow;
  final bool isCouponAssigned;

  const SetGoalScreen({super.key, required this.isSignUpFlow, required this.isCouponAssigned});

  @override
  State<SetGoalScreen> createState() => _SetGoalScreenState();
}

class _SetGoalScreenState extends State<SetGoalScreen> {
  late SetGoalViewModel setGoalViewModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    if(widget.isCouponAssigned) {
      if (context.mounted) Utils().toastMessage( message: 'You have won 1 exclusive coupon, check it from homepage section', backgroundColor: Colors.green);
    }

    final setGoalViewModel = Provider.of<SetGoalViewModel>(context, listen: false);
    await setGoalViewModel.initMethod(isSignUpFlow: widget.isSignUpFlow);
  }

  @override
  void dispose() {
    if (context.mounted) {
      setGoalViewModel.clearData();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final setGoalViewModel = context.watch<SetGoalViewModel>();
    // final width = MediaQuery.of(context).size.width;

    return LayoutWidget(
      child: setGoalViewModel.loading
          ? loadingWidgetMaker(height: 45)
          : PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop) {
                  return;
                }
              },
              child: Scaffold(
                appBar: appBarWidget(
                  context: context,
                  icon: (!widget.isSignUpFlow) || (widget.isSignUpFlow && setGoalViewModel.currentPage != 0) ? Icons.arrow_back_ios_rounded : null,
                  elevation: 0,
                  onPressed: () {
                    if (!widget.isSignUpFlow && setGoalViewModel.currentPage == 0) {
                      navigateToPreviousScreen(context);
                    } else if (setGoalViewModel.currentPage != 0) {
                      setGoalViewModel.goToPreviousPage();
                    }
                  },
                  actions: [
                    GestureDetector(
                      onTap: () async {
                        showOptionPopup(
                          context: context,
                          onConfirm: () {
                            Navigator.pop(context);
                            navigateToScreen(context, const GoalPreferenceScreen());
                          },
                          onCancel: () async {
                            setGoalViewModel.clearData();
                            String customerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID") ?? "";
                            String trainerId = await retrieveStringFromSharedPreferences("TRAINER_ID") ?? "";
                            if (widget.isSignUpFlow) {
                              nextScreenReplace(
                                  context,
                                  NormalBottomNavigationBar(
                                    customerUserId: customerUserId,
                                    trainerId: trainerId,
                                  ));
                            } else {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            }
                          },
                        );
                      },
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: textWidget(
                            title: AppString.skip,
                            color: AppColors.primaryLightColor,
                            fontSize: screenWidth(context) * 0.034,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                body: Column(
                  children: [
                    const SizedBox(height: 20),
                    SmoothPageIndicator(
                      controller: setGoalViewModel.controller ?? PageController(),
                      count: setGoalViewModel.pages.length,
                      effect: CustomizableEffect(
                        activeDotDecoration: DotDecoration(
                          width: 24,
                          height: 6,
                          color: AppColors.primaryLightColor,
                          rotationAngle: 180,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        dotDecoration: DotDecoration(
                          width: 24,
                          height: 6,
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(16),
                          verticalOffset: 0,
                        ),
                        spacing: 6.0,
                        activeColorOverride: (i) => AppColors.primaryLightColor,
                        inActiveColorOverride: (i) => Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: PageView(
                        controller: setGoalViewModel.controller,
                        physics: const NeverScrollableScrollPhysics(),
                        children: setGoalViewModel.pages,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

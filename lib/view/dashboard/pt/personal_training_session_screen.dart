import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/model/dashboard/my_profile/membership_plans_model.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/pt/pt_details_screen.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../new_workout/widgets/layout_widget.dart';

class PersonalTrainingSessionScreen extends StatefulWidget {
  final String customerUserId, trainerId;
  final MembershipPlan membershipPlan;
  const PersonalTrainingSessionScreen({super.key, required this.customerUserId, required this.trainerId, required this.membershipPlan});

  @override
  State<PersonalTrainingSessionScreen> createState() => _PersonalTrainingSessionScreenState();
}

class _PersonalTrainingSessionScreenState extends State<PersonalTrainingSessionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    homeScreenViewModel.initIds(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    await homeScreenViewModel.customerPtSessions(context: context, membershipPlan: widget.membershipPlan);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
          centerTitle: true,
          mainWidget: Text(
            widget.membershipPlan.membershipPlanName,
            style: textStyle(fontWeight: FontWeight.w600, fontSize: screenWidth(context) * .043),
          ),
        ),
        body: homeScreenViewModel.isSingleLoading
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Builder(builder: (context) {
                      if (homeScreenViewModel.ptCustomerSubscriptionList.isEmpty) {
                        return EmptyWidget(title: AppString.noDataFound);
                      } else {
                        final plan = homeScreenViewModel.ptCustomerSubscriptionList.first;
                        return PtDetailsScreen(
                          customerUserId: widget.customerUserId,
                          trainerId: widget.trainerId,
                          membershipPlan: plan,
                          prevMembershipPlan: widget.membershipPlan,
                        );
                      }
                    }),
                  ],
                ),
              ),
      ),
    );
  }
}

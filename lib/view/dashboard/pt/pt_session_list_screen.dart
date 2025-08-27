import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/dashboard/my_profile/membership_plans_model.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../new_workout/my_workout_plan_screen.dart';
import '../new_workout/widgets/empty_widget.dart';

class PtSessionListScreen extends StatefulWidget {
  final String trainerId, customerUserId, type, title;
  final MembershipPlan membershipPlan;
  const PtSessionListScreen({
    super.key,
    required this.trainerId,
    required this.customerUserId,
    required this.type,
    required this.membershipPlan,
    required this.title,
  });

  @override
  State<PtSessionListScreen> createState() => _PtSessionListScreenState();
}

class _PtSessionListScreenState extends State<PtSessionListScreen> {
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
    await homeScreenViewModel.ptSessionList(context: context, subscriptionId: widget.membershipPlan.subscriptionId, type: widget.type);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            navigateToPreviousScreen(context);
          },
          child: Icon(Icons.arrow_back_ios_rounded),
        ),
        centerTitle: true,
        title: Text(
          widget.title,
          style: textStyle(fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (!homeScreenViewModel.loading && homeScreenViewModel.ptsessionList.isEmpty)
              Expanded(
                child: EmptyWidget(title: AppString.noDataFound),
              ),
            if (homeScreenViewModel.loading) Expanded(child: ListTileShimmer()),
            if (!homeScreenViewModel.loading && homeScreenViewModel.ptsessionList.isNotEmpty)
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => Divider(height: 1),
                  itemCount: homeScreenViewModel.ptsessionList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final model = homeScreenViewModel.ptsessionList[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        model.title,
                        style: textStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            model.recordTime,
                            style: textStyle(fontSize: screenWidth(context) * .025),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

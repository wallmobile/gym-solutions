import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/diet/widgets/view_pdf_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view_model/dashboard/diet/diet_view_model.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';

class DietUpcomingPlansScreen extends StatefulWidget {
  const DietUpcomingPlansScreen({super.key});

  @override
  State<DietUpcomingPlansScreen> createState() => _DietUpcomingPlansScreenState();
}

class _DietUpcomingPlansScreenState extends State<DietUpcomingPlansScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<DietViewModel>(context, listen: false);
  await classesViewModel.scheduleDietHistory(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(
            title: AppString.upcomingPlans,
            fontSize: screenWidth(context) * 0.04,
            fontWeight: FontWeight.w600,
          ),
          elevation: 0,
          icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          onPressed: () => navigateToPreviousScreen(context),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if(dietViewModel.isPlanLoading)
                       const ListTileShimmer(),
                  if(!dietViewModel.isPlanLoading && dietViewModel.scheduleDietHistoryList.isNotEmpty)
                  ListView.separated(
                      separatorBuilder: (context, index) => const SizedBox(height: 8),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: dietViewModel.scheduleDietHistoryList.length,
                      itemBuilder: (ctx, pos) {
                        final model = dietViewModel.scheduleDietHistoryList[pos];
                        return ViewPdfTile(
                          title: model.dietPlanName,
                          subtitle: "${AppString.planWillStartOn}: ${model.assignedDateFormat}",
                          pdfLink: model.pdfLink,
                        );
                      }),
                  if(!dietViewModel.isPlanLoading && dietViewModel.scheduleDietHistoryList.isEmpty)
                    EmptyWidget(title: AppString.noDataFound,imageSvg: AppString.upcomingPlanSvg,color: Colors.grey,)
                ],
              ),
            ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/widgets/app_search_bar.dart';
import 'package:strong_kiddo/view_model/authentication/authentication.dart';


class SelectFitnessCenterScreen extends StatefulWidget {
  final String customerUserId;

  const SelectFitnessCenterScreen({super.key, required this.customerUserId});

  @override
  State<SelectFitnessCenterScreen> createState() => _SelectFitnessCenterScreenState();
}

class _SelectFitnessCenterScreenState extends State<SelectFitnessCenterScreen> {
  @override
  Widget build(BuildContext context) {
    final logInProvider = context.watch<Authentication>();
    return LayoutWidget(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: appBarWidget(
          context: context,
          icon: Icons.arrow_back_ios_new,
          mainWidget: Text(
            AppString.selectFitnessCenter,
            style: textStyle(fontSize: screenWidth(context) * 0.043, fontWeight: FontWeight.w600),
          ),
          elevation: 0,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              AppSearchBar(
                controller: logInProvider.searchController,
                onChanged: (p0) => logInProvider.localSearchFitness(),
                hintText: AppString.searchFitnessCenter,
              ),
              const SizedBox(height: 16),
              if (!logInProvider.fitnessCenterListLoading && logInProvider.fitnessCenterDataList.isEmpty)
                const Expanded(child: EmptyWidget(title: "No fitness center available")),
              if (logInProvider.fitnessCenterListLoading)
                const Expanded(child: ListTileShimmer()),
              if (!logInProvider.fitnessCenterListLoading)
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(height: 1,color: Colors.grey),
                    itemCount: logInProvider.fitnessCenterDataList.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final fitness = logInProvider.fitnessCenterDataList[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        onTap: () =>  logInProvider.continueWithFitness(context,fitness),
                        dense: true,
                        leading: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: ImageTile(image: fitness.fitnessCenterLogo, fit: BoxFit.contain),
                          ),
                        ),
                        title: Text(
                          fitness.fitnessCenterName,
                          style: textStyle(),
                        ),
                        subtitle: Text(
                          fitness.fitnessLocality,
                          style: textStyle(fontSize: 12),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
        // bottomNavigationBar: Container(
        //   height: 48,
        //   margin: const EdgeInsets.fromLTRB(40, 0, 40, 16),
        //   child: SquareFilledButton(
        //     title: AppString.continueWord,
        //     onTap: () {
        //       logInProvider.continueWithFitness(context);
        //     },
        //   ),
        // ),
      ),
    );
  }
}

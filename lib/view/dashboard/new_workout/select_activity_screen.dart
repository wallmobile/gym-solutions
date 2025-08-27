import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/activity_details_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../../utils/common_widgets.dart';
import '../../widgets/reference_data_widget.dart';

class SelectActivityScreen extends StatefulWidget {
  const SelectActivityScreen({super.key});

  @override
  State<SelectActivityScreen> createState() => _SelectActivityScreenState();
}

class _SelectActivityScreenState extends State<SelectActivityScreen> {
  var activityList = [
    Activity(
      activityId: '1',
      activityName: "Walking",
      displayName: AppString.walking,
      imagePath: 'assets/svg/walking_activity.svg',
      metaValues: [3.0, 4.0, 5.0],
      repsController: TextEditingController(),
      hrsController: TextEditingController(),
      weightController: TextEditingController(),
      calorieController: TextEditingController(),
      minController: TextEditingController(),
    ),
    Activity(
      activityId: '2',
      activityName: "Running",
      displayName: AppString.running,
      imagePath: 'assets/svg/running_activity.svg',
      metaValues: [7.0, 7.5, 10.0],
      repsController: TextEditingController(),
      hrsController: TextEditingController(),
      weightController: TextEditingController(),
      calorieController: TextEditingController(),
      minController: TextEditingController(),
    ),
    Activity(
      activityId: '3',
      activityName: "Cycling",
      displayName: AppString.cycling,
      imagePath: 'assets/svg/cycling_activity.svg',
      metaValues: [7.0, 8.0, 10.0],
      repsController: TextEditingController(),
      hrsController: TextEditingController(),
      weightController: TextEditingController(),
      calorieController: TextEditingController(),
      minController: TextEditingController(),
    ),
    Activity(
      activityId: '4',
      activityName: "Yoga",
      displayName: AppString.yoga,
      imagePath: 'assets/svg/yoga_activity.svg',
      metaValues: [2.0, 3.5, 4.0],
      repsController: TextEditingController(),
      hrsController: TextEditingController(),
      weightController: TextEditingController(),
      calorieController: TextEditingController(),
      minController: TextEditingController(),
    ),
    Activity(
      activityId: '5',
      activityName: "Weight Training",
      displayName: AppString.weightTraining,
      imagePath: 'assets/svg/weight_training_activity.svg',
      metaValues: [4.0, 5.25, 7.0],
      repsController: TextEditingController(),
      hrsController: TextEditingController(),
      weightController: TextEditingController(),
      calorieController: TextEditingController(),
      minController: TextEditingController(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          centerTitle: true,
          onPressed: () => Navigator.pop(context),
          icon: Icons.arrow_back_ios_outlined,
          mainWidget: textWidget(
            title: AppString.selectActivity,
            fontSize: screenWidth(context) * .04,
            fontWeight: FontWeight.w600,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              textWidget(
                title: AppString.selectYourFitness,
                fontSize: screenWidth(context) * .03,
                fontWeight: FontWeight.w500,
                color: AppColors.instance.textColor.withValues(alpha:.5),
              ),
              const SizedBox(height: 14),
              ListView.builder(
                shrinkWrap: true,
                itemCount: activityList.length,
                itemBuilder: (context, index) {
                  final model = activityList[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    onTap: () {
                      model.repsController.clear();
                      model.hrsController.clear();
                      model.minController.clear();
                      model.weightController.clear();
                      model.calorieController.clear();
                      navigateToScreen(context, ActivityDetailsScreen(activity: model));
                    },
                    dense: true,
                    title: textWidget(title: model.displayName, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
                    trailing: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.greyColor.withValues(alpha:.1),
                      child: Icon(Icons.add, color: AppColors.primaryLightColor, size: 16),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              ReferenceDataWidget(),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class Activity {
  String activityId;
  String activityName;
  String displayName;
  String imagePath;
  List<double> metaValues;
  TextEditingController repsController;
  TextEditingController hrsController;
  TextEditingController minController;
  TextEditingController weightController;
  TextEditingController calorieController;

  Activity({
    required this.activityId,
    required this.activityName,
    required this.displayName,
    required this.imagePath,
    required this.metaValues,
    required this.repsController,
    required this.hrsController,
    required this.weightController,
    required this.minController,
    required this.calorieController,
  });
}

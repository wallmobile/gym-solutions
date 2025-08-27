import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/exercise_analysis_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../model/dashboard/new_workout/volume_graph_analysis.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';

class ExerciseGraphScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  const ExerciseGraphScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<ExerciseGraphScreen> createState() => _ExerciseGraphScreenState();
}

class _ExerciseGraphScreenState extends State<ExerciseGraphScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        initCall();
      },
    );
  }

  void initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.trainerId = widget.trainerId;
    classesViewModel.exerciseGraphStartDate = DateTime(DateTime.now().year, DateTime.now().month - 6, DateTime.now().day);
    ;
    classesViewModel.exerciseGraphEndDate = DateTime.now();
    await classesViewModel.recordSeesionNBodypart(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icons.arrow_back_ios_outlined,
          centerTitle: true,
          mainWidget: textWidget(title: AppString.exerciseGraph, fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          actions: [
            GestureDetector(
              onTap: () {
                workoutViewModel.showExerciseGraphCalender(context);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SvgPicture.asset(
                  AppString.calendar,
                  height: 24,
                  colorFilter: ColorFilter.mode(AppColors.instance.textColor, BlendMode.srcIn),
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 40,
                child: ListView.builder(
                  itemCount: workoutViewModel.recordBodyPartList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final model = workoutViewModel.recordBodyPartList[index];
                    return AbsorbPointer(
                      absorbing: workoutViewModel.isExerciseLoading,
                      child: GestureDetector(
                        onTap: () {
                          workoutViewModel.selectRecordBodypartList(context, model);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: model.isSelected ? AppColors.secondaryColor : Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: textWidget(
                            title: model.bodyPartName,
                            fontSize: screenWidth(context) * .025,
                            fontWeight: model.isSelected ? FontWeight.w600 : FontWeight.w500,
                            color: model.isSelected ? AppColors.secondaryColor : AppColors.instance.textColor.withValues(alpha:.5),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              if (workoutViewModel.isLoading)
                Expanded(
                  child: ListView.separated(
                    itemCount: 3,
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    separatorBuilder: (context, index) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return const MyProgressScreenShimmer();
                    },
                  ),
                ),
              if (workoutViewModel.volumeGraphAnalysis != null && !workoutViewModel.isLoading)
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "${AppString.exerciseGraph} : ",
                        style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.instance.textColor),
                      ),
                      TextSpan(
                        text: DateFormat("MMM dd, yyyy").format(workoutViewModel.exerciseGraphStartDate),
                        style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor, fontWeight: FontWeight.w500),
                      ),
                      TextSpan(
                        text: " ${AppString.to} ",
                        style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.instance.textColor),
                      ),
                      TextSpan(
                        text: DateFormat("MMM dd, yyyy").format(workoutViewModel.exerciseGraphEndDate),
                        style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              Divider(color: AppColors.instance.shadowColor),
              if ((workoutViewModel.volumeGraphAnalysis == null || workoutViewModel.volumeGraphAnalysis!.volumeGraphs.isEmpty) && workoutViewModel.isLoading == false)
                EmptyWidget(title: AppString.noDataFound),
              if (workoutViewModel.volumeGraphAnalysis != null && !workoutViewModel.isLoading)
                Expanded(
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemCount: workoutViewModel.volumeGraphAnalysis!.volumeGraphs.length,
                    itemBuilder: (context, index) {
                      final graph = workoutViewModel.volumeGraphAnalysis!.volumeGraphs[index];
                      return ShadowContainer(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  graph.name,
                                  style: textStyle(fontSize: screenWidth(context) * .03),
                                ),
                                if (workoutViewModel.recordBodyPartSelected != null && workoutViewModel.recordBodyPartSelected!.bodyPartName.isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                                    decoration: BoxDecoration(color: AppColors.instance.tabBackgroundColor, borderRadius: BorderRadius.circular(2)),
                                    child: Text(
                                      workoutViewModel.recordBodyPartSelected?.bodyPartName ?? '',
                                      style: textStyle(fontSize: screenWidth(context) * 0.025, fontWeight: FontWeight.w500),
                                    ),
                                  ),
                              ],
                            ),
                            if (graph.pr.isNotEmpty)
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "${AppString.personalRecord} : ",
                                      style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.instance.textColor),
                                    ),
                                    TextSpan(
                                      text: graph.pr,
                                      style: textStyle(fontSize: screenWidth(context) * .025, color: AppColors.secondaryColor),
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 14),
                            SizedBox(
                              height: 200,
                              child: SfCartesianChart(
                                plotAreaBorderWidth: 0,
                                borderColor: Colors.transparent,
                                primaryXAxis: CategoryAxis(
                                  axisLine: AxisLine(width: 1, color: AppColors.instance.antiScaffoldColor),
                                  majorGridLines: const MajorGridLines(width: 0),
                                  majorTickLines: const MajorTickLines(width: 0),
                                ),
                                primaryYAxis: NumericAxis(
                                  maximum: graph.maxValue,
                                  minimum: graph.minValue,
                                  interval: 1,
                                  axisLine: AxisLine(width: 0, color: AppColors.instance.antiScaffoldColor),
                                  majorGridLines: const MajorGridLines(width: 1, dashArray: [1000, 5]),
                                  majorTickLines: const MajorTickLines(width: 0),
                                  plotBands: <PlotBand>[
                                    PlotBand(
                                      isVisible: true,
                                      start: double.parse(graph.averageCalories),
                                      end: double.parse(graph.averageCalories),
                                      borderColor: Colors.redAccent,
                                      borderWidth: 1.3,
                                      dashArray: const [5, 5],
                                    )
                                  ],
                                ),
                                series: <CartesianSeries>[
                                  SplineAreaSeries<VolumeGraphValue, String>(
                                    dataSource: graph.volumeGraphValues,
                                    color: AppColors.secondaryColor,
                                    markerSettings: MarkerSettings(
                                      isVisible: true,
                                      shape: DataMarkerType.circle,
                                      color: AppColors.secondaryColor,
                                      width: 2,
                                      height: 2,
                                    ),
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [AppColors.secondaryColor, Colors.white],
                                    ),
                                    xValueMapper: (VolumeGraphValue datum, _) {
                                      return datum.date;
                                    },
                                    yValueMapper: (VolumeGraphValue datum, _) {
                                      return datum.value;
                                    },
                                  )
                                ],
                              ),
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
      ),
    );
  }
}

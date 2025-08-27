import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/glucose_tracker/glucose_history_screen.dart';
import 'package:strong_kiddo/view/widgets/app_graph_widget.dart';
import 'package:strong_kiddo/view_model/glucose_tracker/glucose_view_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../model/dashboard/new_workout/filter.dart';
import '../../model/glucose_tracker/glucose_graph.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../dashboard/new_workout/my_workout_plan_screen.dart';
import '../dashboard/new_workout/widgets/empty_widget.dart';

class GlucoseTrackerScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  const GlucoseTrackerScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<GlucoseTrackerScreen> createState() => _GlucoseTrackerScreenState();
}

class _GlucoseTrackerScreenState extends State<GlucoseTrackerScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final classViewModel = Provider.of<GlucoseViewModel>(context, listen: false);
    classViewModel.initData(context: context, customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    classViewModel.selectedDate = DateTime.now();
    classViewModel.graphStart = DateTime.now().subtract(Duration(days: 7));
    classViewModel.graphEnd = DateTime.now();
    Future.wait([
      classViewModel.listCustomerGlucoseData(context: context, startDate: DateTime.now(), endDate: DateTime.now()),
      classViewModel.glucoseGraph(context: context),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final glucoseViewModel = context.watch<GlucoseViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(Icons.arrow_back_ios, size: 24),
            ),
          ),
          centerTitle: true,
          title: Text(
            AppString.glucoseTracker,
            style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          elevation: 0,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(context, createTransition(GlucoseHistoryScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId))).then((value) {
                  if (value != null && value == "success") {
                    _tabController.animateTo(0);
                  }
                });
              },
              icon: Icon(Icons.history, color: AppColors.instance.antiScaffoldColor),
            ),
          ],
        ),
        body: glucoseViewModel.isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryLightColor,
                ),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 16),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.instance.shadowColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TabBar(
                        tabs: [
                          Tab(text: AppString.glucoseTracker),
                          Tab(text: AppString.glucoseGraph),
                        ],
                        indicatorSize: TabBarIndicatorSize.tab,
                        controller: _tabController,
                        unselectedLabelColor: AppColors.instance.labelColor,
                        labelStyle: textStyle(),
                        labelColor: AppColors.primaryLightColor,
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () => glucoseViewModel.selectDate(context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  margin: const EdgeInsets.symmetric(vertical: 16),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.instance.shadowColor),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        AppString.calenderSvg,
                                        width: 18,
                                        height: 18,
                                        colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(glucoseViewModel.date, style: textStyle()),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ListView.separated(
                                  separatorBuilder: (context, index) => SizedBox(height: 10),
                                  itemCount: glucoseViewModel.glucoseList.length,
                                  itemBuilder: (context, index) {
                                    final model = glucoseViewModel.glucoseList[index];
                                    return GlucoseItem(
                                      label: model.label,
                                      assetPath: model.assetPath,
                                      time: model.selectedTime,
                                      dropDownValue: model.unit,
                                      onUnitChanged: () {},
                                      onTimeTap: () {
                                        glucoseViewModel.selectTime(context: context, model: model);
                                      },
                                      controller: model.controller,
                                    );
                                  },
                                ),
                              ),
                              SquareFilledButton(
                                onTap: () {
                                  glucoseViewModel.addCustomerGlucoseData(context: context);
                                },
                                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                title: AppString.save,
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () => glucoseViewModel.selectGraphStart(context),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      margin: const EdgeInsets.symmetric(vertical: 16),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: AppColors.instance.shadowColor),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(glucoseViewModel.graphStartDate, style: textStyle()),
                                          const SizedBox(width: 8),
                                          SvgPicture.asset(AppString.calenderSvg, width: 18, height: 18),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Text(
                                    AppString.to.capitalizeFirst,
                                    style: textStyle(fontWeight: FontWeight.w500, fontSize: 14),
                                  ),
                                  GestureDetector(
                                    onTap: () => glucoseViewModel.selectGraphEnd(context),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      margin: const EdgeInsets.symmetric(vertical: 16),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: AppColors.instance.shadowColor),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(glucoseViewModel.graphEndDate, style: textStyle()),
                                          const SizedBox(width: 8),
                                          SvgPicture.asset(AppString.calenderSvg, width: 18, height: 18),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Visibility(
                                visible: !glucoseViewModel.graphLoading && glucoseViewModel.glucoseGraphList.every((element) => element.graphValues.isEmpty),
                                replacement: SizedBox.shrink(),
                                child: Expanded(
                                  child: EmptyWidget(
                                    title: AppString.noDataFound,
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: glucoseViewModel.graphLoading,
                                replacement: SizedBox.shrink(),
                                child: Expanded(
                                  child: ShimmerContainer(height: screenWidth(context)),
                                ),
                              ),
                              Visibility(
                                visible: !glucoseViewModel.graphLoading,
                                replacement: SizedBox.shrink(),
                                child: Expanded(
                                  child: ListView.separated(
                                    separatorBuilder: (context, index) => SizedBox(height: 16),
                                    itemCount: glucoseViewModel.glucoseGraphList.length,
                                    shrinkWrap: true,
                                    padding: EdgeInsets.symmetric(horizontal: 6),
                                    itemBuilder: (context, index) {
                                      final model = glucoseViewModel.glucoseGraphList[index];
                                      return model.graphValues.isEmpty
                                          ? SizedBox.shrink()
                                          : ShadowContainer(
                                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          model.name,
                                                          style: textStyle(fontWeight: FontWeight.w500),
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        model.image,
                                                        colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn),
                                                      ),
                                                      SizedBox(width: 8),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  AppGraphWidget(
                                                    maximum: model.maxValue,
                                                    interval: model.interval,
                                                    minimum: model.minValue,
                                                    average: model.average,
                                                    series: [
                                                      SplineAreaSeries<GraphValue, String>(
                                                        dataSource: model.graphValues,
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
                                                        xValueMapper: (GraphValue datum, _) {
                                                          return datum.date;
                                                        },
                                                        yValueMapper: (GraphValue datum, _) {
                                                          return datum.glucoseValue;
                                                        },
                                                      )
                                                    ],
                                                    tooltipBehavior: tooltipBehavior,
                                                  ),
                                                ],
                                              ),
                                            );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class GlucoseItem extends StatelessWidget {
  final String label;
  final String assetPath;
  final TimeOfDay time;
  final VoidCallback onTimeTap;
  final VoidCallback onUnitChanged;
  final Filter? dropDownValue;
  final TextEditingController controller;

  const GlucoseItem({
    super.key,
    required this.label,
    required this.assetPath,
    required this.time,
    required this.onTimeTap,
    required this.controller,
    required this.onUnitChanged,
    required this.dropDownValue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: SvgPicture.asset(
            assetPath,
            colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: textStyle(fontSize: 14),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: CommonTextField(
                    controller: controller,
                    onChanged: (v) {},
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    onUnitChanged.call();
                  },
                  child: Text(
                    dropDownValue?.name ?? "unit",
                    style: textStyle(fontSize: 10, color: AppColors.primaryLightColor),
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: GestureDetector(
            onTap: onTimeTap,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.access_time, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    formatTimeOfDay(time),
                    style: textStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

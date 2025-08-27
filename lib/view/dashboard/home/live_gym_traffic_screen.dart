import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/membership_plan/half_border_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/title_subtitle_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../model/dashboard/gym_traffic_meter.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../new_workout/widgets/text_cloud.dart';

class LiveGymTrafficScreen extends StatefulWidget {
  final String trainerId, customerUserId;

  const LiveGymTrafficScreen({super.key, required this.trainerId, required this.customerUserId});

  @override
  State<LiveGymTrafficScreen> createState() => _LiveGymTrafficScreenState();
}

class _LiveGymTrafficScreenState extends State<LiveGymTrafficScreen> {
  final _tooltipBehavior = TooltipBehavior(enable: true);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    Future.wait([
      homeScreenViewModel.gymTrafficMeterApi(customerUserId: widget.customerUserId, context: context),
      homeScreenViewModel.gymTrafficMeterStatsApi(customerUserId: widget.customerUserId, context: context),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              navigateToPreviousScreen(context);
            },
            child: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
          title: textWidget(
            title: AppString.liveGymTraffic,
            fontSize: screenWidth(context) * 0.04,
            color: AppColors.instance.textColor,
            fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
        ),
        body: Visibility(
          visible: homeScreenViewModel.gymTrafficMeter != null && homeScreenViewModel.gymTrafficMeterStats != null,
          replacement: Center(
            child: CircularProgressIndicator(),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Builder(builder: (context) {
                  final data = homeScreenViewModel.gymTrafficMeter!;
                  return Column(
                    children: [
                      Stack(
                        children: [
                          Positioned(
                            right: 60,
                            bottom: 0,
                            child: CustomPaint(
                              painter: ChatBubbleTriangle(),
                            ),
                          ),
                          Container(
                            width: double.maxFinite,
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.primaryLightColor,
                                  AppColors.secondaryColor,
                                ],
                              ),
                            ),
                            child: Text(
                              '${data.totalCheckins} ${AppString.peopleWorkingOut}',
                              style: textStyle(color: Colors.white, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 14),
                      HalfBorderContainer(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            TitleSubtitle(
                              title: AppString.male,
                              subtitle: data.totalMaleCheckins,
                              subTitleColor: Colors.blue,
                              subTitleFontWeight: FontWeight.w600,
                              titleFontWeight: FontWeight.w500,
                              titleSize: .03,
                              subTitleSize: .034,
                              crossAxisAlignment: CrossAxisAlignment.center,
                            ),
                            TitleSubtitle(
                              title: AppString.female,
                              subtitle: data.totalFemaleCheckins,
                              titleFontWeight: FontWeight.w500,
                              subTitleFontWeight: FontWeight.w600,
                              subTitleColor: Colors.redAccent,
                              titleSize: .03,
                              subTitleSize: .034,
                              crossAxisAlignment: CrossAxisAlignment.center,
                            ),
                            TitleSubtitle(
                              title: AppString.other,
                              titleFontWeight: FontWeight.w500,
                              subTitleFontWeight: FontWeight.w600,
                              subtitle: data.totalOtherCheckins,
                              titleSize: .03,
                              subTitleSize: .034,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              subTitleColor: Colors.green,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: AppString.liveGymTrafficNote,
                              style: textStyle(),
                            ),
                            TextSpan(
                              text: data.timeNow,
                              style: textStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
                SizedBox(height: 18),
                ShadowContainer(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: textWidget(title: AppString.lastWeeksTraffic, fontSize: screenWidth(context) * 0.032, fontWeight: FontWeight.w600),
                        trailing: DropdownButton(
                          style: textStyle(fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
                          iconEnabledColor: AppColors.secondaryColor,
                          dropdownColor: Theme.of(context).cardColor,
                          value: homeScreenViewModel.dropDown,
                          items: homeScreenViewModel.dropDownList.map(((String, String) value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(value.$1),
                            );
                          }).toList(),
                          underline: const SizedBox.shrink(),
                          padding: EdgeInsets.zero,
                          iconSize: 20,
                          icon: Icon(Icons.keyboard_arrow_down_outlined),
                          focusColor: Colors.transparent,
                          onChanged: (newValue) {
                            homeScreenViewModel.onDropDownChanged(newValue);
                          },
                        ),
                      ),
                      Divider(),
                      if(homeScreenViewModel.traffic != null)
                      SfCartesianChart(
                        selectionType: SelectionType.series,
                        enableAxisAnimation: true,
                        enableMultiSelection: true,
                        borderColor: Colors.transparent,
                        plotAreaBorderColor: Colors.transparent,
                        plotAreaBackgroundColor: Colors.transparent,
                        enableSideBySideSeriesPlacement: false,
                        tooltipBehavior: _tooltipBehavior,
                        primaryYAxis: NumericAxis(
                          isVisible: false,
                          maximum: homeScreenViewModel.traffic!.maxValue,
                          interval: homeScreenViewModel.traffic!.interval,
                          minimum: homeScreenViewModel.traffic!.minValue,
                        ),
                        zoomPanBehavior: ZoomPanBehavior(
                          enablePanning: false,
                          enablePinching: false,
                          enableDoubleTapZooming: false,
                          enableMouseWheelZooming: false,
                          enableSelectionZooming: false,
                          selectionRectBorderColor: AppColors.primaryLightColor,
                          selectionRectColor: AppColors.primaryLightColor,
                        ),
                        primaryXAxis: CategoryAxis(
                          axisLine: AxisLine(width: 1, color: Colors.transparent),
                          isVisible: true,
                          axisLabelFormatter: (AxisLabelRenderDetails details) {
                            if (details.text == DateFormat.E().format(DateTime.now())) {
                              return ChartAxisLabel(
                                details.text,
                                textStyle(color: AppColors.primaryLightColor, fontWeight: FontWeight.w600, fontSize: 12),
                              );
                            }
                            return ChartAxisLabel(details.text, textStyle(fontSize: 12));
                          },
                          autoScrollingMode: AutoScrollingMode.start,
                          edgeLabelPlacement: EdgeLabelPlacement.shift,
                          majorGridLines: const MajorGridLines(width: 0),
                          majorTickLines: const MajorTickLines(width: 0),
                          labelStyle: textStyle(color: AppColors.instance.textColor, fontSize: 12),
                        ),
                        series: <CartesianSeries<MeterDatum, String>>[
                          ColumnSeries<MeterDatum, String>(
                            dataSource: homeScreenViewModel.traffic!.meterData,
                            xValueMapper: (MeterDatum data, _) => data.day,
                            yValueMapper: (MeterDatum data, _) => data.totalCheckIns,
                            borderRadius: BorderRadius.all(Radius.circular(24)),
                            pointColorMapper: (MeterDatum data, _) => data.color,
                            isTrackVisible: true,
                            trackColor: AppColors.instance.tabBackgroundColor,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

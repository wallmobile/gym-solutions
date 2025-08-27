import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../utils/app_colors.dart';

class CalorieCircularProgressBar extends StatelessWidget {
  final  List<ChartData> chartData;
  final double maxValue;
  const CalorieCircularProgressBar({super.key,required this.chartData, required this.maxValue});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenWidth(context)*.3,
      width: screenWidth(context)*.35,
      child: SfCircularChart(
        margin: EdgeInsets.zero,
        borderWidth: 0,
        legend: Legend(isVisible: false),
        series: <CircularSeries>[
          RadialBarSeries<ChartData, String>(
            dataSource: chartData,
            xValueMapper: (ChartData data, _) => data.x,
            yValueMapper: (ChartData data, _) => data.y,
            pointColorMapper: (ChartData data, _) => data.color,
            cornerStyle: CornerStyle.bothCurve,
            maximumValue: maxValue,
            trackColor: AppColors.instance.trackColor,
            gap: '12%',
          ),
        ],
      ),
    );
  }
}

class ChartData {
  ChartData({required this.x, required this.y, required this.color});

  final String x;
  final double y;
  final Color color;
}

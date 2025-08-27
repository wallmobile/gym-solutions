import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../utils/app_colors.dart';
import '../../utils/common_widgets.dart';


class AppGraphWidget extends StatefulWidget {
  final double maximum;
  final double interval;
  final double minimum;
  final String average;
  final dynamic series;
  final TooltipBehavior tooltipBehavior;

  const AppGraphWidget({
    super.key,
    required this.maximum,
    required this.interval,
    required this.minimum,
    required this.average,
    required this.series,
    required this.tooltipBehavior,
  });

  @override
  State<AppGraphWidget> createState() => _AppGraphWidgetState();
}

class _AppGraphWidgetState extends State<AppGraphWidget> {
  @override
  Widget build(BuildContext context) {
    return   SizedBox(
      height: 200,
      child: SfCartesianChart(
        selectionType: SelectionType.series,
        enableAxisAnimation: true,
        enableMultiSelection: true,
        borderColor: Colors.transparent,
        plotAreaBorderColor: Colors.transparent,
        plotAreaBackgroundColor: Colors.transparent,
        enableSideBySideSeriesPlacement: false,
        tooltipBehavior: widget.tooltipBehavior,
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
          axisLine: AxisLine(width: 1, color: AppColors.instance.shadowColor),
          isVisible: true,
          autoScrollingMode: AutoScrollingMode.start,
          edgeLabelPlacement: EdgeLabelPlacement.shift,
          majorGridLines: const MajorGridLines(width: 0),
          majorTickLines: const MajorTickLines(width: 0),
          labelStyle: textStyle(color: AppColors.instance.textColor, fontSize: 12),
        ),
        primaryYAxis: NumericAxis(
          maximum: widget.maximum,
          interval: widget.interval,
          minimum: widget.minimum,
          axisLine: AxisLine(width: 1, color: AppColors.instance.shadowColor),
          majorGridLines: const MajorGridLines(width: 1, dashArray: [1000, 5]),
          majorTickLines: const MajorTickLines(width: 0),
          labelStyle: textStyle(color: AppColors.secondaryColor, fontSize: 12),
          plotBands: <PlotBand>[
            PlotBand(
              isVisible: true,
              start: double.parse(widget.average),
              end: double.parse(widget.average),
              borderColor: Colors.redAccent,
              borderWidth: 1.3,
              dashArray: const [5, 5],
            )
          ],
        ),
        series: widget.series,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/widgets/app_graph_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../model/dashboard/diet/customer_diet_analysis_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/data_persistence.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../new_workout/exercise_analysis_screen.dart';
import '../new_workout/widgets/push_up_tile.dart';

class DietInsightsScreen extends StatefulWidget {
  const DietInsightsScreen({super.key, required this.customerUserId});

  final String customerUserId;

  @override
  State<DietInsightsScreen> createState() => _DietInsightsScreenState();
}

class _DietInsightsScreenState extends State<DietInsightsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    dietViewModel.dietGraphSelectedFilter = dietViewModel.graphFilterDropDownList.first;
    dietViewModel.onDropDownChanged(context, dietViewModel.dietGraphSelectedFilter, widget.customerUserId, true);
    // await dietViewModel.fetchCustomerDietData(widget.customerUserId, context, DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidget(
        context: context,
        mainWidget: textWidget(
          title: AppString.dietInsight,
          fontSize: screenWidth(context) * 0.05,
          fontWeight: FontWeight.w600,
        ),
        elevation: 0,
        icon: Icons.arrow_back_ios_rounded,
        centerTitle: true,
        onPressed: () {
          navigateToPreviousScreen(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Consumer<DietViewModel>(
          builder: (context, dietViewModel, child) {
            if (dietViewModel.customerDietAnalysis.dailyCaloriesIntake.isEmpty || dietViewModel.itemPercentages.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  DietInsightGraphWidget(dietViewModel: dietViewModel),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          textWidget(title: AppString.macronutrientsBreakDown, fontSize: 14),
                          const Divider(color: Colors.black),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Visibility(
                                visible: dietViewModel.dietTotal > 0,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                                  child: Row(
                                    children: [
                                      CircularPercentIndicator(
                                          radius: 30,
                                          center: CircleAvatar(
                                              backgroundColor: Colors.transparent,
                                              radius: 15,
                                              child: Image.asset(
                                                AppString.restaurent,
                                                color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                                              )),
                                          animation: true,
                                          animationDuration: 1000,
                                          lineWidth: 5,
                                          progressColor: AppColors.primaryLightColor,
                                          backgroundColor: const Color(0xff696969).withValues(alpha:0.3),
                                          percent: dietViewModel.dietPercentage),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            RichText(
                                              text: TextSpan(
                                                text: dietViewModel.dietConsumed.toStringAsFixed(2),
                                                style: textStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    color: dietViewModel.consumeCalorie == 0
                                                        ? isLightMode(context)
                                                            ? AppColors.blackColor
                                                            : AppColors.whiteColor
                                                        : AppColors.primaryLightColor),
                                                children: [
                                                  TextSpan(
                                                    text: ' of ${dietViewModel.customerDietAnalysis.weeklyConsumeTarget.replaceAll(",", "")}',
                                                    style: textStyle(fontSize: 16, fontWeight: FontWeight.w600, color: getTextColor(context)),
                                                  )
                                                ],
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              AppString.caloriesConsumed,
                                              style: textStyle(fontSize: 10, fontWeight: FontWeight.normal),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SvgPicture.asset('assets/svg/beans.svg'),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              AppString.protein,
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              '${dietViewModel.itemPercentages[0].toStringAsFixed(2)}%',
                                              style: textStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                        LinearPercentIndicator(
                                          padding: EdgeInsets.zero,
                                          animation: true,
                                          animationDuration: 1000,
                                          progressColor: AppColors.primaryLightColor,
                                          backgroundColor: AppColors.instance.shadowColor,
                                          lineHeight: 5,
                                          percent: dietViewModel.itemPercentages[0] / 100,
                                          barRadius: const Radius.circular(5),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SvgPicture.asset('assets/svg/grain.svg'),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              AppString.carbs,
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              '${dietViewModel.itemPercentages[1].toStringAsFixed(2)}%',
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        LinearPercentIndicator(
                                          padding: EdgeInsets.zero,
                                          animation: true,
                                          animationDuration: 1000,
                                          progressColor: AppColors.primaryLightColor,
                                          backgroundColor: AppColors.instance.shadowColor,
                                          lineHeight: 5,
                                          percent: dietViewModel.itemPercentages[1] / 100,
                                          barRadius: const Radius.circular(5),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SvgPicture.asset('assets/svg/juice.svg'),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              AppString.fats,
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              '${dietViewModel.itemPercentages[2].toStringAsFixed(2)}%',
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        LinearPercentIndicator(
                                          padding: EdgeInsets.zero,
                                          animation: true,
                                          animationDuration: 1000,
                                          progressColor: AppColors.primaryLightColor,
                                          backgroundColor: AppColors.instance.shadowColor,
                                          lineHeight: 5,
                                          percent: dietViewModel.itemPercentages[2] / 100,
                                          barRadius: const Radius.circular(5),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: SvgPicture.asset('assets/svg/fruits.svg'),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              AppString.fiber,
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              '${dietViewModel.itemPercentages[3].toStringAsFixed(2)}%',
                                              style: textStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        LinearPercentIndicator(
                                          padding: EdgeInsets.zero,
                                          animation: true,
                                          animationDuration: 1000,
                                          progressColor: AppColors.primaryLightColor,
                                          backgroundColor: AppColors.instance.shadowColor,
                                          lineHeight: 5,
                                          percent: dietViewModel.itemPercentages[3] / 100,
                                          barRadius: const Radius.circular(5),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const ProTipWidget()
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProTipWidget extends StatelessWidget {
  const ProTipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: screenWidth(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(child: SvgPicture.asset('assets/svg/light_bulb.svg')),
          Text(
            "${AppString.proTip} : ",
            style: textStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          Flexible(
            child: Text(
              AppString.proTipMessage,
              style: textStyle(
                fontSize: 12,
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}

class DietInsightGraphWidget extends StatefulWidget {
  final DietViewModel dietViewModel;
  const DietInsightGraphWidget({super.key, required this.dietViewModel});

  @override
  State<DietInsightGraphWidget> createState() => _DietInsightGraphWidgetState();
}

class _DietInsightGraphWidgetState extends State<DietInsightGraphWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          leading: textWidget(title: AppString.weeklyCaloriesAnalysis, fontSize: screenWidth(context) * 0.032, fontWeight: FontWeight.w600),
          trailing: DropdownButton(
            style: textStyle(fontSize: screenWidth(context) * 0.03, fontWeight: FontWeight.w500, color: AppColors.secondaryColor),
            iconEnabledColor: AppColors.secondaryColor,
            dropdownColor: Theme.of(context).cardColor,
            value: widget.dietViewModel.dietGraphSelectedFilter,
            items: widget.dietViewModel.graphFilterDropDownList.map(((String, String) value) {
              return DropdownMenuItem(
                value: value,
                child: Text(value.$1),
              );
            }).toList(),
            underline: const SizedBox.shrink(),
            focusColor: Colors.transparent,
            onChanged: (newValue) async {
              String customerUserId = await retrieveStringFromSharedPreferences("CUSTOMER_USER_ID") ?? "";
              widget.dietViewModel.onDropDownChanged(context, newValue, customerUserId, false);
            },
          ),
        ),
        if (widget.dietViewModel.isExerciseLoading) const MyProgressScreenShimmer(),
        if (!widget.dietViewModel.isExerciseLoading) ...[
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              if (widget.dietViewModel.isCurrentWeek) ...[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: (double.tryParse(widget.dietViewModel.customerDietAnalysis.caloriesConsumed ?? "0") ?? 0.0) > 0.0
                                ? (double.tryParse(widget.dietViewModel.customerDietAnalysis.caloriesConsumed ?? "0") ?? 0.0).toStringAsFixed(2)
                                : "0",
                            // text:   dietViewModel.customerDietAnalysis.caloriesConsumed != '0' ? (dietViewModel.customerDietAnalysis.caloriesConsumed ?? "0").toStringAsFixed(2) : "- -",
                            style: textStyleWidget(screenWidth(context) * .032, AppColors.secondaryColor, FontWeight.w700),
                          ),
                          TextSpan(
                            text: "  ${AppString.kcal}",
                            style: textStyleWidget(screenWidth(context) * .032, AppColors.instance.textColor, FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      AppString.weeklyTotal,
                      style: textStyleWidget(screenWidth(context) * .03, AppColors.instance.textColor, FontWeight.w500),
                    ),
                  ],
                ),
                const SizedBox(width: 30),
              ],
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: (double.tryParse(widget.dietViewModel.customerDietAnalysis.avgCaloriesPerDay ?? "0") ?? 0.0) > 0.0
                              ? (double.tryParse(widget.dietViewModel.customerDietAnalysis.avgCaloriesPerDay ?? "0") ?? 0.0).toStringAsFixed(2)
                              : "0",
                          // text: dietViewModel.customerDietAnalysis.avgCaloriesPerDay != '0' ? dietViewModel.customerDietAnalysis.avgCaloriesPerDay : '0',
                          style: textStyleWidget(screenWidth(context) * .032, AppColors.secondaryColor, FontWeight.w700),
                        ),
                        TextSpan(
                          text: "  ${AppString.kcal}",
                          style: textStyleWidget(screenWidth(context) * .032, AppColors.instance.textColor, FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    AppString.averagePerDay,
                    style: textStyleWidget(screenWidth(context) * .03, AppColors.instance.textColor, FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (widget.dietViewModel.customerDietAnalysis.dailyCaloriesIntake.isNotEmpty && widget.dietViewModel.customerDietAnalysis.dailyCaloriesIntake.isNotEmpty)
            AppGraphWidget(
              interval: widget.dietViewModel.intervalValue != 0.0 ? widget.dietViewModel.intervalValue : 50,
              minimum: 0,
              maximum: widget.dietViewModel.maxValue != 0.0 ? widget.dietViewModel.maxValue : 200,
              average: widget.dietViewModel.customerDietAnalysis.avgCaloriesPerDay ?? '0',
              tooltipBehavior: tooltipBehavior,
              series: <CartesianSeries>[
                SplineAreaSeries<DailyCaloriesIntake, String>(
                  dataSource: widget.dietViewModel.customerDietAnalysis.dailyCaloriesIntake,
                  color: AppColors.primaryLightColor,
                  markerSettings: MarkerSettings(isVisible: true, color: AppColors.primaryLightColor),
                  name: AppString.caloriesConsumed,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primaryLightColor.withValues(alpha:0.5),
                      Colors.white,
                    ],
                  ),
                  xValueMapper: (DailyCaloriesIntake datum, _) {
                    return datum.recordDate;
                  },
                  yValueMapper: (DailyCaloriesIntake data, _) {
                    return data.calorie;
                  },
                )
              ],
            ),
        ],
      ],
    );
  }
}

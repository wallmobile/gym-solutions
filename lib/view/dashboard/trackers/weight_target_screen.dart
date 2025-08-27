import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/widgets/app_graph_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../model/dashboard/trackers/customer_weight_list_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../../view_model/dashboard/trackers/trackers_view_model.dart';
import '../../widgets/bottom_sheets/datepicker_bottom_sheet.dart';
import '../measurement/client_measurement_screen.dart';
import '../new_workout/exercise_analysis_screen.dart';
import '../new_workout/my_workout_plan_screen.dart';
import '../new_workout/widgets/next_listtile.dart';
import '../new_workout/widgets/push_up_tile.dart';

class WeightTargetScreen extends StatefulWidget {
  final String trainerId, customerUserId, currentWeight;

  const WeightTargetScreen({super.key, required this.trainerId, required this.customerUserId, required this.currentWeight});

  @override
  State<WeightTargetScreen> createState() => _WeightTargetScreenState();
}

class _WeightTargetScreenState extends State<WeightTargetScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final targetsViewModel = Provider.of<TrackersViewModel>(context, listen: false);
    targetsViewModel.initData(customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    await targetsViewModel.customerWeightGraphNew(widget.customerUserId, context);
  }

  @override
  Widget build(BuildContext context) {
    final targetsViewModel = context.watch<TrackersViewModel>();
    final homeScreenViewModel = context.watch<HomeScreenViewModel>();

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
          mainWidget: textWidget(title: AppString.weightTracker, fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          actions: [
            GestureDetector(
              onTap: () {
                targetsViewModel.showCalender(context);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: SvgPicture.asset(
                  AppString.calendar,
                  height: 24,
                  colorFilter: ColorFilter.mode(AppColors.instance.textColor, BlendMode.srcIn),
                ),
              ),
            ),
          ],
        ),
        body: targetsViewModel.loading || targetsViewModel.customerWeightListModel == null
            ? const SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [MyProgressScreenShimmer(), ListTileShimmer(itemCount: 7)],
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppString.progressChart,
                      style: textStyle(fontWeight: FontWeight.w600, fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    ShadowContainer(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: homeScreenViewModel.currentWeightInKg != null && homeScreenViewModel.currentWeightInKg!.isNotEmpty ? '${homeScreenViewModel.currentWeightInKg} ' : "0 ",
                                          style: textStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                                        ),
                                        TextSpan(
                                          text: AppString.kg.toLowerCase(),
                                          style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(AppString.currentWeight, style: textStyle()),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '${targetsViewModel.customerWeightListModel?.targetWeightFormatted} ',
                                          style: textStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primaryLightColor),
                                        ),
                                        TextSpan(
                                          text: AppString.kg.toLowerCase(),
                                          style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(AppString.targetWeight, style: textStyle()),
                                ],
                              ),
                              Image.asset(AppString.weightImg, width: 28),
                            ],
                          ),
                          const SizedBox(height: 24),
                          AppGraphWidget(
                            maximum: targetsViewModel.customerWeightListModel?.maxValue ?? 200,
                            interval: targetsViewModel.customerWeightListModel?.interval ?? 20,
                            minimum: 0.0,
                            tooltipBehavior: tooltipBehavior,
                            average: targetsViewModel.customerWeightListModel?.average ?? '0',
                            series: <CartesianSeries>[
                              LineSeries<ClientMeasurement, String>(
                                dataSource: targetsViewModel.customerWeightListModel?.clientMeasurements ?? [],
                                xValueMapper: (ClientMeasurement graphValues, index) => graphValues.date,
                                yValueMapper: (ClientMeasurement graphValues, _) => graphValues.weight,
                                name: AppString.weight,
                                color: AppColors.primaryLightColor,
                                markerSettings: MarkerSettings(isVisible: true,color: AppColors.secondaryColor),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    NextListTile(
                      imagePath: AppString.measurementsImg,
                      title: AppString.viewMyMeasurements,
                      onTap: () {
                        navigateToScreen(context, ClientMeasurementScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                      },
                      onIconTap: () {
                        navigateToScreen(context, ClientMeasurementScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId));
                      },
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppString.logHistory,
                      style: textStyle(fontWeight: FontWeight.w600, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    if (targetsViewModel.customerWeightListModel != null)
                      ListView.separated(
                        separatorBuilder: (context, index) => const SizedBox(height: 8),
                        itemCount: targetsViewModel.customerWeightListModel!.clientMeasurements.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final model = targetsViewModel.customerWeightListModel!.clientMeasurements[index];
                          return ShadowContainer(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '${model.weightKg} ',
                                            style: textStyle(color: AppColors.primaryLightColor),
                                          ),
                                          TextSpan(
                                            text: AppString.kg.toLowerCase(),
                                            style: textStyle(),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      model.dateWithMont,
                                      style: textStyle(),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    showDeletePopUp(
                                      context: context,
                                      onConfirm: () {
                                        Navigator.pop(context);
                                        targetsViewModel.deleteWeight(measurementId: model.measurementId, context: context);
                                      },
                                      onCancel: () {
                                        Navigator.pop(context);
                                      },
                                      title: AppString.deleteWeight,
                                      subTitle: AppString.deleteWeightMsg,
                                    );
                                  },
                                  child: const Icon(CupertinoIcons.delete, color: Colors.redAccent, size: 24),
                                ),
                                const SizedBox(width: 4),
                              ],
                            ),
                          );
                        },
                      ),
                    if (targetsViewModel.customerWeightListModel != null && targetsViewModel.customerWeightListModel!.clientMeasurements.isEmpty) EmptyWidget(title: AppString.noDataFound)
                  ],
                ),
              ),
        floatingActionButton: extendedFloatingButtonWidget(
          context: context,
          label: AppString.addWeight,
          icon: Icons.add,
          iconColor: Colors.white,
          backgroundColor: AppColors.primaryLightColor,
          onPressed: () {
            showModalBottomSheet(
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                side: BorderSide(
                  color: Color(0xffe5eefd),
                ),
              ),
              context: context,
              isScrollControlled: true,
              builder: (BuildContext context) {
                return DatePickerBottomSheet(
                  title: AppString.weightInKg,
                  hintText: AppString.enterWeightInKg,
                  prefixIcon: Icons.monitor_weight_outlined,
                  prefixIconColor: AppColors.greenColor,
                  initialChildSize: 0.6,
                  suffixText: AppString.kg,
                  controller: targetsViewModel.weightController,
                  selectedDate: targetsViewModel.recordDateTime,
                  onDatePickerPress: () async {
                    targetsViewModel.dateSelection(context);
                  },
                  onSubmit: () {
                    targetsViewModel.addCustomerCurrentWeight(customerUserId: widget.customerUserId, trainerId: widget.trainerId, context: context);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

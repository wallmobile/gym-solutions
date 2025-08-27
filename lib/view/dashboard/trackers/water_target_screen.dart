import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/widgets/banners_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../model/dashboard/trackers/water_intake_target_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/trackers/trackers_view_model.dart';
import '../../widgets/bottom_sheets/datepicker_bottom_sheet.dart';
import '../../widgets/shimmer_widgets/water_target_shimmer_widget.dart';
import '../new_workout/widgets/push_up_tile.dart';

class WaterTargetScreen extends StatefulWidget {
  final String trainerId, customerUserId, challengeId, taskId;

  const WaterTargetScreen({super.key, required this.trainerId, required this.customerUserId, required this.challengeId, required this.taskId});

  @override
  State<WaterTargetScreen> createState() => _WaterTargetScreenState();
}

class _WaterTargetScreenState extends State<WaterTargetScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final targetsViewModel = Provider.of<TrackersViewModel>(context, listen: false);
    Future.wait([
      targetsViewModel.fetchWaterInTakeData("", context),
      targetsViewModel.getBanners(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final targetsViewModel = context.watch<TrackersViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.logWaterIntake, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          elevation: 0,
          centerTitle: true,
          icon: Icons.arrow_back_ios_new_outlined,
          actions: [
            IconButton(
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
                            title: AppString.setWaterTarget,
                            hintText: AppString.enterWaterIntakeTarget,
                            prefixIcon: Icons.water_drop_outlined,
                            prefixIconColor: AppColors.secondaryColor,
                            initialChildSize: 0.6,
                            suffixText: AppString.litre,
                            selectedDate: null,
                            controller: targetsViewModel.waterTargetController,
                            onSubmit: () {
                              targetsViewModel.addWaterTarget(trainerId: widget.trainerId, customerUserId: widget.customerUserId, waterTarget: targetsViewModel.waterTargetController.text, context: context);
                            },
                            onDatePickerPress: () async {});
                      });
                },
                icon: const FaIcon(
                  FontAwesomeIcons.penToSquare,
                ))
          ],
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 6),
          child: targetsViewModel.loading
              ? WaterTargetShimmerWidget(widthRatio: screenWidth(context))
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: GestureDetector(
                            onTap: widget.challengeId.isEmpty
                                ? () {
                                    targetsViewModel.minusWaterIntakeAndLog(waterValue: targetsViewModel.waterInTakeTargetModel?.currentConsumption ?? "", customerUserId: widget.customerUserId, challengeId: "", taskId: "", context: context);
                                  }
                                : () {},
                            child: CircleAvatar(radius: 18, backgroundColor: widget.challengeId.isEmpty ? AppColors.secondaryColor : AppColors.greyColor.withValues(alpha: 0.5), child: const FaIcon(FontAwesomeIcons.minus, size: 16, color: AppColors.whiteColor)),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 15, right: 8, left: 8),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: AppColors.secondaryColor, width: 1.0),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      textWidget(title: targetsViewModel.waterInTakeTargetModel?.currentConsumption ?? "", fontSize: screenWidth(context) * 0.04, color: AppColors.secondaryColor, fontWeight: FontWeight.w600),
                                      textWidget(title: AppString.litre, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  textWidget(title: AppString.yourDailyGoal, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
                                  textWidget(title: targetsViewModel.waterInTakeTargetModel?.waterTarget ?? "", fontSize: screenWidth(context) * 0.04, color: AppColors.secondaryColor, fontWeight: FontWeight.w600),
                                  textWidget(title: AppString.litre, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: GestureDetector(
                            onTap: () {
                              targetsViewModel.updateWaterIntakeAndLog(waterValue: "0.25", customerUserId: widget.customerUserId, challengeId: widget.challengeId, taskId: widget.taskId, context: context);
                            },
                            child: CircleAvatar(radius: 18, backgroundColor: AppColors.secondaryColor, child: const FaIcon(FontAwesomeIcons.plus, size: 16, color: AppColors.whiteColor)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            children: [
                              Image.asset(AppString.glassImg, width: 30),
                              const SizedBox(
                                height: 5,
                              ),
                              textWidget(title: "250 ml", fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w500),
                              const SizedBox(
                                height: 10,
                              ),
                              InkWell(
                                onTap: () {
                                  targetsViewModel.updateWaterIntakeAndLog(waterValue: "0.25", customerUserId: widget.customerUserId, challengeId: widget.challengeId, taskId: widget.taskId, context: context);
                                },
                                child: CircleAvatar(
                                    radius: 15,
                                    backgroundColor: AppColors.borderColor,
                                    child: FaIcon(
                                      FontAwesomeIcons.plus,
                                      size: 15,
                                      color: AppColors.secondaryColor,
                                    )),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Image.asset(
                                AppString.bottle1Image,
                                width: 35,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              textWidget(title: "500 ml", fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w500),
                              const SizedBox(
                                height: 10,
                              ),
                              InkWell(
                                onTap: () {
                                  targetsViewModel.updateWaterIntakeAndLog(waterValue: "0.5", customerUserId: widget.customerUserId, challengeId: widget.challengeId, taskId: widget.taskId, context: context);
                                },
                                child: CircleAvatar(
                                    radius: 15,
                                    backgroundColor: AppColors.borderColor,
                                    child: FaIcon(
                                      FontAwesomeIcons.plus,
                                      size: 15,
                                      color: AppColors.secondaryColor,
                                    )),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Image.asset(
                                AppString.bottle2Image,
                                width: 45,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              textWidget(title: "1000 ml", fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w500),
                              const SizedBox(
                                height: 10,
                              ),
                              InkWell(
                                onTap: () {
                                  targetsViewModel.updateWaterIntakeAndLog(waterValue: "1", customerUserId: widget.customerUserId, challengeId: widget.challengeId, taskId: widget.taskId, context: context);
                                },
                                child: CircleAvatar(
                                    radius: 15,
                                    backgroundColor: AppColors.borderColor,
                                    child: FaIcon(
                                      FontAwesomeIcons.plus,
                                      size: 15,
                                      color: AppColors.secondaryColor,
                                    )),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Image.asset(
                                AppString.bottle3Image,
                                width: 65,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              textWidget(title: AppString.custom, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w500),
                              const SizedBox(
                                height: 10,
                              ),
                              GestureDetector(
                                onTap: () {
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
                                        return StatefulBuilder(builder: (BuildContext context, StateSetter setState) {
                                          return DraggableScrollableSheet(
                                            expand: false,
                                            initialChildSize: 0.6,
                                            maxChildSize: 0.9,
                                            minChildSize: 0.3,
                                            builder: (context, scrollController) => SingleChildScrollView(
                                                controller: scrollController,
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Stack(
                                                      alignment: AlignmentDirectional.topCenter,
                                                      clipBehavior: Clip.none,
                                                      children: [
                                                        Positioned(
                                                            top: 13,
                                                            child: Container(
                                                              width: 90,
                                                              height: 6,
                                                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: const Color(0xffb2b2b2)),
                                                            )),
                                                        Column(
                                                          children: [
                                                            const SizedBox(
                                                              height: 27,
                                                            ),
                                                            textWidget(title: AppString.dailyWaterIntake, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w500),
                                                            const Divider(),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          textFormFieldWidget(
                                                            context: context,
                                                            labelText: AppString.enterWaterIntake,
                                                            fontSize: screenWidth(context) * 0.037,
                                                            autoFocus: true,
                                                            textEditingController: targetsViewModel.waterController,
                                                            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                                                            keyboardType: numberKeyboard,
                                                            maxLines: 1,
                                                            maxLength: 4,
                                                            border: OutlineInputBorder(
                                                                borderSide: BorderSide(
                                                              color: AppColors.hintLabelTextColor,
                                                            )),
                                                            prefixWidget: const Icon(Icons.water_drop_outlined),
                                                            validator: (value) {
                                                              if (value == null || value.isEmpty) {
                                                                return 'Please ${AppString.enterWaterIntake}';
                                                              }
                                                              return null;
                                                            },
                                                          ),
                                                          const SizedBox(height: 10),
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                child: SizedBox(
                                                                    height: 45,
                                                                    child: customElevatedButton(
                                                                        label: AppString.cancel,
                                                                        context: context,
                                                                        backgroundColor: AppColors.redColor,
                                                                        fontWeight: FontWeight.w600,
                                                                        onPressed: () {
                                                                          navigateToPreviousScreen(context);
                                                                        })),
                                                              ),
                                                              const SizedBox(
                                                                width: 5,
                                                              ),
                                                              Expanded(
                                                                child: SizedBox(
                                                                    height: 45,
                                                                    child: customElevatedButton(
                                                                        label: AppString.submit,
                                                                        context: context,
                                                                        backgroundColor: AppColors.secondaryColor,
                                                                        fontWeight: FontWeight.w600,
                                                                        onPressed: () {
                                                                          if (targetsViewModel.waterController.text.isNotEmpty) {
                                                                            targetsViewModel.passLogWaterIntake(customerUserId: widget.customerUserId, challengeId: widget.challengeId, taskId: widget.taskId, context: context);
                                                                          } else {
                                                                            Utils().toastMessage(message: "Please enter water intake", backgroundColor: AppColors.redColor);
                                                                          }
                                                                        })),
                                                              )
                                                            ],
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                )),
                                          );
                                        });
                                      });
                                },
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: AppColors.borderColor,
                                  child: FaIcon(
                                    FontAwesomeIcons.plus,
                                    size: 15,
                                    color: AppColors.secondaryColor,
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    BannersWidget(content: targetsViewModel.advertisementContent),
                    const SizedBox(height: 20),
                    Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      child: ListView(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        children: [
                          (targetsViewModel.waterInTakeTargetModel?.analysis?.length ?? 0) >= 2
                              ? Container(
                                  padding: const EdgeInsets.only(right: 8, top: 15, bottom: 15),
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.only(left: 10),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                textWidget(title: AppString.dailyWaterIntake, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.w600),
                                                textWidget(title: AppString.lastDay, fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.normal),
                                              ],
                                            ),
                                          ),
                                          Image.asset(AppString.glassImg, width: 25),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      targetsViewModel.waterInTakeTargetModel!.analysis!.length >= 2
                                          ? SizedBox(
                                              height: 200,
                                              child: SfCartesianChart(
                                                primaryXAxis: const CategoryAxis(),
                                                enableSideBySideSeriesPlacement: false,
                                                tooltipBehavior: tooltipBehavior,
                                                primaryYAxis: NumericAxis(
                                                  isVisible: true,
                                                  anchorRangeToVisiblePoints: true,
                                                  labelFormat: '{value} ${AppString.ltr}',
                                                ),
                                                series: <CartesianSeries>[
                                                  LineSeries<Analysis, String>(
                                                    dataSource: targetsViewModel.waterInTakeTargetModel!.analysis!,
                                                    xValueMapper: (Analysis analysis, _) => analysis.date!,
                                                    yValueMapper: (Analysis analysis, _) => double.parse(analysis.totalConsumption!),
                                                    name: AppString.totalConsumption,
                                                    color: AppColors.secondaryColor,
                                                    markerSettings: MarkerSettings(isVisible: true, color: AppColors.secondaryColor),
                                                  ),
                                                ],
                                              ),
                                            )
                                          // SizedBox(
                                          //   height: 200,
                                          //   child: buildCustomCartesianChart(
                                          //     series: <CartesianSeries>[
                                          //       LineSeries<Analysis, String>(
                                          //         dataSource: targetsViewModel.waterInTakeTargetModel!.analysis!,
                                          //         xValueMapper: (Analysis analysis, _) => analysis.date!,
                                          //         yValueMapper: (Analysis analysis, _) => double.parse(analysis.totalConsumption!),
                                          //         name: AppString.totalConsumption,
                                          //         color: AppColors.blueColor,
                                          //         markerSettings: const MarkerSettings(isVisible: true),
                                          //       ),
                                          //     ],
                                          //     tooltipBehavior: _tooltipBehavior,
                                          //     unit: AppString.ltr,
                                          //   )
                                          // )
                                          : Center(child: Text(AppString.noChartsAvailable))
                                    ],
                                  ),
                                )
                              : const SizedBox(height: 1)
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

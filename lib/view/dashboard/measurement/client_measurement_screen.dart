import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/measurement/update_measurement_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/push_up_tile.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/shadow_container.dart';
import 'package:strong_kiddo/view/widgets/app_graph_widget.dart';
import 'package:strong_kiddo/view/widgets/full_screen_image_view_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../model/dashboard/measurement/client_measurement_graph_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/empty_list_widgets.dart';
import '../../../view_model/dashboard/measurement/client_measurement_view_model.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../new_workout/widgets/empty_widget.dart';
import 'add_customer_measurement_screen.dart';

class ClientMeasurementScreen extends StatefulWidget {
  final String customerUserId, trainerId;

  const ClientMeasurementScreen({super.key, required this.customerUserId, required this.trainerId});


  @override
  State<ClientMeasurementScreen> createState() => _ClientMeasurementScreenState();
}

class _ClientMeasurementScreenState extends State<ClientMeasurementScreen> with SingleTickerProviderStateMixin {
  final _tabs = [
    Tab(text: AppString.graph),
    Tab(text: AppString.logs),
  ];

  late TabController tabController = TabController(length: 2, vsync: this);
  final GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final clientMeasurementViewModel = Provider.of<ClientMeasurementViewModel>(context, listen: false);
    await clientMeasurementViewModel.setMeasurementSelectedTab(0);
    await clientMeasurementViewModel.fetchCustomerMeasurementGraph(widget.customerUserId, context);
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clientMeasurementViewModel = context.watch<ClientMeasurementViewModel>();
    return LayoutWidget(
      child: Scaffold(
          appBar: appBarWidget(
            context: context,
            mainWidget: textWidget(title: AppString.measurementTracker, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
            elevation: 0,
            icon: Icons.arrow_back_ios_rounded,
            centerTitle: true,
            onPressed: () {
              navigateToPreviousScreen(context);
            },
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: screenWidth(context) * 0.9,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isLightMode(context) ? Colors.grey.shade200 : AppColors.secondaryDarkColor.withValues(alpha:0.6),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: TabBar(
                    controller: tabController,
                    indicator: BoxDecoration(borderRadius: BorderRadius.circular(50), color: AppColors.primaryLightColor),
                    tabs: _tabs,
                    onTap: (index) {
                      clientMeasurementViewModel.setMeasurementSelectedTab(index);
                      switch (index) {
                        case 0:
                          clientMeasurementViewModel.fetchCustomerMeasurementGraph(widget.customerUserId, context);
                          break;
                        case 1:
                          break;
                        default:
                          break;
                      }
                    },
                  ),
                ),
                const SizedBox(height: 10),
                clientMeasurementViewModel.measurementSelectedTab == 0 ? graphWidget() : logWidget(),
              ],
            ),
          ),
          floatingActionButton: extendedFloatingButtonWidget(
              context: context,
              label: AppString.addNewMeasurement,
              icon: Icons.add,
              iconColor: Colors.white,
              backgroundColor: AppColors.primaryLightColor,
              onPressed: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(
                    builder: (context) => AddCustomerMeasurementScreen(
                      customerUserID: widget.customerUserId,
                      trainerID: widget.trainerId,
                      challengeId: "",
                      taskId: "",
                    )))
                    .then((value) => paginationGlobalKey.currentState?.changeState(
                    pageLoadFuture: (int page) => clientMeasurementViewModel.fetchCustomerMeasurementList(page: page, customerUserID: widget.customerUserId, context: context),
                    resetState: true));
              })),
    );
  }

  Widget graphWidget() {
    final clientMeasurementViewModel = context.watch<ClientMeasurementViewModel>();
    return Column(
      children: [
        clientMeasurementViewModel.loading
            ? loadingWidgetMaker(height: 80)
            : ListView.separated(
                physics: const ClampingScrollPhysics(),
                separatorBuilder: (context, index) => SizedBox(height: 16),
                shrinkWrap: true,
                padding: EdgeInsets.all(16),
                itemCount: clientMeasurementViewModel.customerMeasurementsGraph?.measurementGraphs?.length ?? 0,
                itemBuilder: (context, index) {
                  final measurementGraphList = clientMeasurementViewModel.customerMeasurementsGraph?.measurementGraphs?[index];
                  if (measurementGraphList!.graphValues != null && measurementGraphList.graphValues!.isNotEmpty) {
                    return ShadowContainer(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Column(
                        children: [
                          AppGraphWidget(
                            maximum: measurementGraphList.maxValue,
                            interval: measurementGraphList.interval,
                            minimum: measurementGraphList.minValue,
                            average: measurementGraphList.average,
                            tooltipBehavior: tooltipBehavior,
                            series: <CartesianSeries>[
                              LineSeries<GraphValues, String>(
                                dataSource: measurementGraphList.graphValues,
                                xValueMapper: (GraphValues graphValues, index) => graphValues.date,
                                yValueMapper: (GraphValues graphValues, _) => graphValues.value,
                                name: measurementGraphList.name ?? AppString.measurement,
                                color: AppColors.primaryLightColor,
                                markerSettings: MarkerSettings(isVisible: true,color: AppColors.secondaryColor),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          textWidget(title: measurementGraphList.name, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.normal),
                        ],
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
        if (clientMeasurementViewModel.customerMeasurementsGraph != null && (clientMeasurementViewModel.customerMeasurementsGraph?.measurementGraphs?.first.graphValues?.isEmpty ?? false))
          EmptyWidget(title: AppString.noDataFound)
      ],
    );
  }

  Widget logWidget() {
    final clientMeasurementViewModel = context.watch<ClientMeasurementViewModel>();
    return Column(
      children: [
        SizedBox(
          child: Paginator.listView(
            key: paginationGlobalKey,
            pageLoadFuture: (int page) => clientMeasurementViewModel.fetchCustomerMeasurementList(page: page, customerUserID: widget.customerUserId, context: context),
            pageItemsGetter: clientMeasurementViewModel.listItemsGetter,
            listItemBuilder: listItemBuilder,
            loadingWidgetBuilder: () => loadingWidgetMaker(height: 80),
            errorWidgetBuilder: measurementErrorWidgetMaker,
            emptyListWidgetBuilder: measurementEmptyListWidgetMaker,
            totalItemsGetter: clientMeasurementViewModel.totalPagesGetter,
            pageErrorChecker: clientMeasurementViewModel.pageErrorChecker,
            scrollPhysics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            // scrollPhysics: const BouncingScrollPhysics(),
          ),
        ),
        const SizedBox(height: 60)
      ],
    );
  }
  
  Widget listItemBuilder(value, int index) {
    final clientMeasurementViewModel = context.watch<ClientMeasurementViewModel>();
    return ShadowContainer(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      margin: EdgeInsets.fromLTRB(10, 0, 10, 10),
      borderRadius: 12,
      blurRadius: 4,
      spreadRadius: 1,
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.zero,
        leading: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            textWidget(title: value.recordDateFormatted, fontSize: 14, fontWeight: FontWeight.w500,color: AppColors.primaryLightColor),
            textWidget(title: value.recordedBy, fontSize: 13, fontWeight: FontWeight.w500),
          ],
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) => UpdateMeasurementScreen(trainerID: widget.trainerId, customerUserID: widget.customerUserId, clientMeasurements: value)))
                      .then((value) => paginationGlobalKey.currentState!.changeState(pageLoadFuture: (int page) => clientMeasurementViewModel.fetchCustomerMeasurementList(page: page, customerUserID: widget.customerUserId, context: context), resetState: true));
                },
                child: FaIcon(
                  FontAwesomeIcons.penToSquare,
                  color: AppColors.secondaryColor,
                  size: 19,
                )),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                showDeletePopUp(
                    context: context,
                    onConfirm: () {
                      Navigator.pop(context);
                      clientMeasurementViewModel.deleteMeasurements(value.measurementId!, widget.customerUserId, paginationGlobalKey, context);
                    },
                    onCancel: () {
                      Navigator.pop(context);
                    },
                    title: AppString.deleteMeasurement,
                    subTitle: AppString.deleteMeasurementMes);
              },
              child: FaIcon(
                FontAwesomeIcons.trashCan,
                color: AppColors.redColor,
                size: 19,
              ),
            ),
          ],
        ),
        shape: InputBorder.none,
        iconColor: AppColors.primaryLightColor,
        collapsedIconColor: AppColors.primaryLightColor,
        children: [
          const SizedBox(height: 17),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (value.weeklyImage.toString().replaceAll('-', '').isNotEmpty
                  && value.imageTwo.toString().replaceAll('-', '').isNotEmpty
                  && value.imageThree.toString().replaceAll('-', '').isNotEmpty)...[
                SizedBox(
                  height: 120,
                  child: ListView(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    children: [
                      if (value.weeklyImage.toString().replaceAll('-', '').isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            navigateToScreen(context, FullScreenImageViewWidget(imageUrl: value.weeklyImage.toString()));
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: ImageTile(image: value.weeklyImage,fit: BoxFit.cover,width: 80,),
                          ),
                        ),
                      const SizedBox(width: 14),
                      if (value.imageTwo.toString().replaceAll('-', '').isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            navigateToScreen(context, FullScreenImageViewWidget(imageUrl: value.imageTwo.toString()));
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: ImageTile(image: value.imageTwo, fit: BoxFit.cover, width: 80),
                          ),
                        ),
                      const SizedBox(width: 14),
                      if (value.imageThree.toString().replaceAll('-', '').isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            navigateToScreen(context, FullScreenImageViewWidget(imageUrl: value.imageThree.toString()));
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: ImageTile(image: value.imageThree, fit: BoxFit.cover, width: 80),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
              value.weightKG!.contains("--") || value.weightKG! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bodyWeightSvg,
                      title: AppString.bodyWeight,
                      subTitle: value.weightKG!,
                      unit: AppString.kg,
                      context: context,
                    ),
              value.chest!.contains("--") || value.chest! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.chestSvg,
                      title: AppString.chest,
                      subTitle: value.chest!,
                      unit: value.unit,
                      context: context,
                    ),
              value.waist!.contains("--") || value.waist! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.waistSvg,
                      title: AppString.waist,
                      subTitle: value.waist!,
                      unit: value.unit,
                      context: context,
                    ),
              value.bodyFat!.contains("--") || value.bodyFat! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bodyFatSvg,
                      title: AppString.bodyFat,
                      subTitle: value.bodyFat!,
                      unit: AppString.inWord,
                      context: context,
                    ),
              value.hips!.contains("--") || value.hips! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.hipSvg,
                      title: AppString.hips,
                      subTitle: value.hips!,
                      unit: value.unit,
                      context: context,
                    ),
              value.bMI!.contains("--") || value.bMI! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bmiSvg,
                      title: AppString.bmi,
                      subTitle: value.bMI!,
                      unit: "kg/m2",
                      context: context,
                    ),
              value.heartRate!.contains("--") || value.heartRate! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.heartBeatSvg,
                      title: AppString.heartRate,
                      subTitle: value.heartRate!,
                      unit: AppString.bpm,
                      context: context,
                    ),
              value.bloodPressure!.contains("--") || value.bloodPressure! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.medicalSvg,
                      title: AppString.bp,
                      subTitle: value.bloodPressure!,
                      unit: AppString.mmHg,
                      context: context,
                    ),
              value.visceralFat!.contains("--") || value.visceralFat! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bodyFatSvg,
                      title: AppString.visceralFat,
                      subTitle: value.visceralFat!,
                      unit: AppString.inWord,
                      context: context,
                    ),
              value.subCutaneousFat!.contains("--") || value.subCutaneousFat! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.footSvg,
                      title: AppString.subCutaneous,
                      subTitle: value.subCutaneousFat!,
                      unit: AppString.inWord,
                      context: context,
                    ),
              value.muscleMass!.contains("--") || value.muscleMass! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.muscleSvg,
                      title: AppString.muscleMass,
                      subTitle: value.muscleMass!,
                      unit: AppString.kg,
                      context: context,
                    ),
              value.bust!.contains("--") || value.bust! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.femaleSvg,
                      title: AppString.bust,
                      subTitle: value.bust!,
                      unit: value.unit,
                      context: context,
                    ),
              value.midway!.contains("--") || value.midway! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.slimBodySvg,
                      title: AppString.midWay,
                      subTitle: value.midway!,
                      unit: value.unit,
                      context: context,
                    ),
              value.thighs!.contains("--") || value.thighs! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.thigstSvg,
                      title: AppString.thighs,
                      subTitle: value.thighs!,
                      unit: value.unit,
                      context: context,
                    ),
              value.knees!.contains("--") || value.knees! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.kneeSvg,
                      title: AppString.knees,
                      subTitle: value.knees!,
                      unit: value.unit,
                      context: context,
                    ),
              value.calves!.contains("--") || value.calves! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.legsSvg,
                      title: AppString.calves,
                      subTitle: value.calves!,
                      unit: value.unit,
                      context: context,
                    ),
              value.upperArm!.contains("--") || value.upperArm! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.neckSvg,
                      title: AppString.upperArm,
                      subTitle: value.upperArm!,
                      unit: value.unit,
                      context: context,
                    ),
              value.forearm!.contains("--") || value.forearm! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.armSvg,
                      title: AppString.foreArm,
                      subTitle: value.forearm!,
                      unit: value.unit,
                      context: context,
                    ),
              value.neck!.contains("--") || value.neck! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.neckSvg,
                      title: AppString.neck,
                      subTitle: value.neck!,
                      unit: value.unit,
                      context: context,
                    ),
              value.shoulder!.contains("--") || value.shoulder! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.shoulderSvg,
                      title: AppString.shoulder,
                      subTitle: value.shoulder!,
                      unit: value.unit,
                      context: context,
                    ),
              value.wrist!.contains("--") || value.wrist! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.wristSvg,
                      title: AppString.wrist,
                      subTitle: value.wrist!,
                      unit: value.unit,
                      context: context,
                    ),
              value.upperAbdomen!.contains("--") || value.upperAbdomen! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bodySvg,
                      title: AppString.upperAbd,
                      subTitle: value.upperAbdomen!,
                      unit: value.unit,
                      context: context,
                    ),
              value.bMR!.contains("--") || value.bMR! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bmrSvg,
                      title: AppString.bmr,
                      subTitle: value.bMR!,
                      unit: '',
                      context: context,
                    ),
              value.lowerAbdomen!.contains("--") || value.lowerAbdomen! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bodySvg,
                      title: AppString.lowerAbd,
                      subTitle: value.lowerAbdomen!,
                      unit: value.unit,
                      context: context,
                    ),
              value.bodyMetabolicAge!.contains("--") || value.bodyMetabolicAge! == ""
                  ? Container()
                  : rowContainerWidget(
                      leadingImg: AppString.bodyMetabolicAgeSvg,
                      title: AppString.bodyMetabolicAge,
                      subTitle: value.bodyMetabolicAge!,
                      unit: AppString.yr,
                      context: context,
                    ),
              value.heightFeet!.contains("--") || value.heightFeet! == "" || value.heightFeet == "0.00"
                  ? Container()
                  : Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: AppColors.greyColor.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppString.heightSvg,
                            width: 30,
                            placeholderBuilder: (BuildContext context) => const ContainerDeskTopShimmerWidget(widthRatio: 50, heightRatio: 50),
                            colorFilter: ColorFilter.mode(
                              AppColors.primaryLightColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 10),
                          textWidget(title: AppString.height, fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                textWidget(title: "${value.heightFeet!}", fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                                const SizedBox(width: 5),
                                textWidget(title: AppString.ft, fontSize: screenWidth(context) * 0.038, color: AppColors.primaryLightColor, fontWeight: FontWeight.w600),
                                const SizedBox(width: 3),
                                value.heightInch == "--" || value.heightInch == "" || value.heightInch == "0.00"
                                    ? Container()
                                    : Row(
                                        children: [
                                          textWidget(title: "${value.heightInch!}", fontSize: screenWidth(context) * 0.038, fontWeight: FontWeight.normal),
                                          const SizedBox(width: 5),
                                          textWidget(title: AppString.inWord, fontSize: screenWidth(context) * 0.038, color: AppColors.primaryLightColor, fontWeight: FontWeight.w600),
                                        ],
                                      ),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
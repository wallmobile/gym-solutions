import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_string.dart';
import '../../utils/common_widgets.dart';
import '../../view_model/glucose_tracker/glucose_view_model.dart';
import '../dashboard/new_workout/widgets/delete_popup.dart';
import '../dashboard/new_workout/widgets/edit_delete_popup_menu.dart';

class GlucoseHistoryScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  const GlucoseHistoryScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<GlucoseHistoryScreen> createState() => _GlucoseHistoryScreenState();
}

class _GlucoseHistoryScreenState extends State<GlucoseHistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    final classViewModel = Provider.of<GlucoseViewModel>(context, listen: false);
    classViewModel.initData(context: context, customerUserId: widget.customerUserId, trainerId: widget.trainerId);
    classViewModel.historyStart = DateTime.now().subtract(Duration(days: 7));
    classViewModel.historyEnd = DateTime.now();
    classViewModel.glucoseHistoryList(context: context);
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
            AppString.myGlucoseHistory,
            style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => glucoseViewModel.selectHistoryStart(context),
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
                          Text(
                            glucoseViewModel.historyStartDate,
                            style: textStyle(),
                          ),
                          const SizedBox(width: 8),
                          SvgPicture.asset(
                            AppString.calenderSvg,
                            width: 18,
                            height: 18,
                            colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    AppString.to.capitalizeFirst,
                    style: textStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () => glucoseViewModel.selectHistoryEnd(context),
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
                          Text(
                            glucoseViewModel.historyEndDate,
                            style: textStyle(),
                          ),
                          const SizedBox(width: 8),
                          SvgPicture.asset(
                            AppString.calenderSvg,
                            colorFilter: ColorFilter.mode(AppColors.instance.antiScaffoldColor, BlendMode.srcIn),
                            width: 18,
                            height: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: !glucoseViewModel.historyLoading && glucoseViewModel.glucoseHistory.isEmpty,
                replacement: SizedBox.shrink(),
                child: Expanded(
                  child: EmptyWidget(
                    title: AppString.noDataFound,
                  ),
                ),
              ),
              Visibility(
                visible: glucoseViewModel.historyLoading,
                replacement: SizedBox.shrink(),
                child: Expanded(
                  child: ListTileShimmer(),
                ),
              ),
              Visibility(
                visible: !glucoseViewModel.historyLoading,
                replacement: SizedBox.shrink(),
                child: Expanded(
                  child: ListView.builder(
                    itemCount: glucoseViewModel.glucoseHistory.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final model = glucoseViewModel.glucoseHistory[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                model.recordDateFormatted,
                                style: textStyle(fontWeight: FontWeight.w500),
                              ),
                              EditDeletePopupMenu(
                                onEdit: () {
                                  showDeletePopUp(
                                    context: context,
                                    icon: Icons.edit_note_outlined,
                                    iconColor: AppColors.primaryLightColor,
                                    onCancel: () {
                                      Navigator.pop(context);
                                    },
                                    onConfirm: () {
                                      Navigator.pop(context, "success");
                                      Navigator.pop(context, "success");
                                      final selectedDate = model.recordDateTime;
                                      glucoseViewModel.selectedDate = model.recordDateTime;
                                      glucoseViewModel.listCustomerGlucoseData(context: context, startDate: selectedDate, endDate: selectedDate);
                                    },
                                    title: AppString.edit,
                                    subTitle: AppString.editGlucose,
                                  );
                                },
                                onDelete: () {
                                  showDeletePopUp(
                                    context: context,
                                    onCancel: () {
                                      Navigator.pop(context);
                                    },
                                    onConfirm: () {
                                      Navigator.pop(context);
                                      glucoseViewModel.deleteGlucoseData(context: context, date: model.recordDateTime);
                                    },
                                    title: AppString.delete,
                                    subTitle: AppString.deleteGlucose,
                                  );
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Container(
                            padding: EdgeInsets.only(left: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.instance.scaffoldBack,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Column(
                                children: [
                                  GlucoseHistoryItem(
                                    sugar: model.fbsFastingBloodSugar,
                                    unit: model.fbsFastingBloodSugarUnit,
                                    name: AppString.fbs,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.fbsFastingBloodSugarRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.preBreakfast,
                                    unit: model.preBreakfastUnit,
                                    name: AppString.preBreakfast,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.preBreakfastRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.postBreakfast,
                                    unit: model.postBreakfastUnit,
                                    name: AppString.postBreakfast,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.postBreakfastRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.preLunch,
                                    unit: model.preLunchUnit,
                                    name: AppString.preLunch,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.preLunchRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.postLunch,
                                    unit: model.postLunchUnit,
                                    name: AppString.postLunch,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.postLunchRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.preDinner,
                                    unit: model.preDinnerUnit,
                                    name: AppString.preDinner,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.preDinnerRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.postDinner,
                                    unit: model.postDinnerUnit,
                                    name: AppString.postDinner,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.postDinnerRecordTime),
                                  ),
                                  GlucoseHistoryItem(
                                    sugar: model.rbsRandomBloodSugar,
                                    unit: model.rbsRandomBloodSugarUnit,
                                    name: AppString.rbsRandomBloodSugar,
                                    date: model.recordDateFormatted,
                                    time: model.timeFormatted(model.rbsRandomBloodSugarRecordTime),
                                    isLast: true,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GlucoseHistoryItem extends StatelessWidget {
  final String sugar;
  final String unit;
  final String name;
  final String date;
  final String time;
  final bool isLast;
  const GlucoseHistoryItem({
    super.key,
    required this.sugar,
    required this.unit,
    required this.name,
    required this.date,
    required this.time,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return sugar.isEmpty || sugar == "0"
        ? SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          sugar,
                          style: textStyle(color: AppColors.primaryLightColor, fontWeight: FontWeight.w400, fontSize: 12),
                        ),
                        SizedBox(width: 4),
                        Text(
                          unit,
                          style: textStyle(fontWeight: FontWeight.w500, fontSize: 12),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "|",
                          style: textStyle(fontWeight: FontWeight.w400, fontSize: 12, color: Colors.grey),
                        ),
                        SizedBox(width: 4),
                        Text(
                          name,
                          style: textStyle(fontWeight: FontWeight.w400, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  subtitle: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        date,
                        style: textStyle(color: AppColors.secondaryColor, fontWeight: FontWeight.w400, fontSize: 12),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "\u2022",
                        style: textStyle(fontWeight: FontWeight.w400, fontSize: 12, color: Colors.grey),
                      ),
                      SizedBox(width: 4),
                      Text(
                        time,
                        style: textStyle(fontWeight: FontWeight.w400, fontSize: 12, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
                if (!isLast) Divider(height: 1),
              ],
            ),
          );
  }
}

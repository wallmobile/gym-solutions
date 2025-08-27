import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
//import 'package:image_compression_flutter/image_compression_flutter.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/diet/diet_insights.dart';
import 'package:strong_kiddo/view/dashboard/diet/standard_diet_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/widgets/banners_widget.dart';
import 'package:strong_kiddo/view/widgets/read_more_bottomsheet.dart';

import '../../../model/dashboard/diet/customer_diet_model.dart';
import '../../../model/dashboard/diet/diet_plan_screen_action_model.dart';
import '../../../model/dashboard/diet/save_food_data_locally.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../utils/utils.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';
import '../../widgets/full_screen_image_view_widget.dart';
import '../../widgets/reference_data_widget.dart';
import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
import '../new_workout/my_workout_plan_screen.dart';
import '../new_workout/widgets/push_up_tile.dart';
import '../recipes/recipe_detail_screen.dart';

class DietPlansScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const DietPlansScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<DietPlansScreen> createState() => _DietPlansScreenState();
}

class _DietPlansScreenState extends State<DietPlansScreen> {
  late final AppLifecycleListener lifeCycleListener;
  DatePickerController datePickerController = DatePickerController();
  @override
  void initState() {
    lifeCycleListener = AppLifecycleListener(onStateChange: _onLifeCycleChanged);
    super.initState();
    final classesViewModel = Provider.of<DietViewModel>(context, listen: false);
    classesViewModel.period = "";
    classesViewModel.selectedDateTime = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([
        initCall(),
        classesViewModel.getBanners(),
      ]);
    });
  }

  void _onLifeCycleChanged(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.detached:
        mujjafarLog("detached");
      case AppLifecycleState.resumed:
        mujjafarLog("resumed");
        initCall();
      case AppLifecycleState.inactive:
        mujjafarLog("inactive");
      case AppLifecycleState.hidden:
        mujjafarLog("hidden");
      case AppLifecycleState.paused:
        mujjafarLog("paused");
    }
  }

  @override
  void dispose() {
    lifeCycleListener.dispose();
    super.dispose();
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<DietViewModel>(context, listen: false);
    datePickerController.animateToDate(classesViewModel.selectedDateTime.subtract(Duration(days: 2)));
    classesViewModel.editCompleted = false;
    classesViewModel.trainerId = widget.trainerId;
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.init(context, widget.customerUserId);
    await classesViewModel.fetchDietDetails(customerUserId: widget.customerUserId, context: context);
    if (classesViewModel.dietModel.dietPlanDays!.isEmpty) {
      if (mounted) await classesViewModel.getAddCalorieBudget(customerUserId: widget.customerUserId, context: context);
    }
    if (classesViewModel.isSucess == true) {
      if (mounted) await classesViewModel.fetchDietDetails(customerUserId: widget.customerUserId, context: context);
    }
    if (mounted) await classesViewModel.fetchCustomerDietPlan(customerUserId: widget.customerUserId, context: context);
  }

  reSet() {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
    dietViewModel.mealNameController.clear();
    dietViewModel.mealImageDescController.clear();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();
    final originalUrl = dietViewModel.customerDietModel.pdfLink;
    final updatedUrl = originalUrl?.replaceFirst('https://www.yourdigitallift.com/', 'https://crm.proultimategyms.in/');
    // print(updatedUrl);
    return LayoutWidget(
      child: SafeArea(
        child: Scaffold(
          appBar: appBarWidget(
              context: context,
              mainWidget: textWidget(title: AppString.dietT, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
              elevation: 0,
              icon: Icons.arrow_back_ios_rounded,
              centerTitle: true,
              onPressed: () {
                navigateToPreviousScreen(context);
              },
              actions: [
                if ((updatedUrl ?? "").isNotEmpty)
                  GestureDetector(
                    onTap: () => kIsWeb ? Utils.launchUrlINAppBrowser(updatedUrl ?? "") : Utils.launchUrlUtils(updatedUrl ?? ""),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: SvgPicture.asset(
                        AppString.pdgSvg,
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                  child: PopupMenuButton(
                    onSelected: (String result) {
                      if (result == 'Add Meal') {
                        dietViewModel.mealNameController.clear();
                        dietViewModel.period = '';
                        showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (BuildContext context) {
                              return Consumer<DietViewModel>(builder: (context, dietViewModel, child) {
                                return Padding(
                                  padding: EdgeInsets.only(top: 14.0, left: 14, right: 14, bottom: (MediaQuery.of(context).viewInsets.bottom + 20)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppString.addMeal,
                                        style: textStyle(fontSize: screenWidth(context) * 0.035, fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 10),
                                      TextField(
                                        controller: dietViewModel.mealNameController,
                                        cursorColor: AppColors.instance.antiScaffoldColor,
                                        decoration: InputDecoration(
                                          hintText: AppString.mealName,
                                          border: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                                          focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                                          enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                                        ),
                                        style: textStyle(fontSize: screenWidth(context) * 0.033, fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Text(AppString.enterMealTime, style: textStyle(fontSize: screenWidth(context) * 0.033, fontWeight: FontWeight.w600)),
                                          const SizedBox(width: 30),
                                          GestureDetector(
                                            onTap: () async {
                                              final TimeOfDay? timeOfDay = await showTimePicker(context: context, initialTime: dietViewModel.selectedTime);
                                              if (timeOfDay != null) {
                                                dietViewModel.selectedTime = timeOfDay;
                                                dietViewModel.hour = dietViewModel.selectedTime.hour;
                                                dietViewModel.min = dietViewModel.selectedTime.minute;
                                                dietViewModel.period = dietViewModel.formatTimeOfDay(timeOfDay);
                                                dietViewModel.dd();
                                              }
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(15)),
                                              child: Padding(
                                                padding: const EdgeInsets.all(5.0),
                                                child: Row(
                                                  children: [
                                                    const SizedBox(width: 5),
                                                    SvgPicture.asset(
                                                      'assets/svg/clock.svg',
                                                      height: 20,
                                                      width: 20,
                                                      fit: BoxFit.cover,
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      dietViewModel.period != null && dietViewModel.period!.isNotEmpty ? dietViewModel.period! : 'Select Time',
                                                      style: textStyle(fontSize: screenWidth(context) * 0.030, fontWeight: FontWeight.w600, color: Colors.black87),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 20),
                                      FractionallySizedBox(
                                        widthFactor: 1,
                                        child: SquareFilledButton(
                                          onTap: () async {
                                            if (dietViewModel.period.toString().isNotEmpty && dietViewModel.mealNameController.text.isNotEmpty) {
                                              Navigator.pop(context);
                                              await dietViewModel.changeMealInformation(
                                                customerUserId: widget.customerUserId,
                                                mealTime: dietViewModel.period.toString(),
                                                mealName: dietViewModel.mealNameController.text,
                                                context: context,
                                                dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                              );
                                            } else {
                                              if (dietViewModel.mealNameController.text.isEmpty) {
                                                Utils().toastMessage(message: "Please enter meal name", backgroundColor: AppColors.redCherry);
                                              } else if (dietViewModel.period.toString().isEmpty) {
                                                Utils().toastMessage(message: "Please select time", backgroundColor: AppColors.redCherry);
                                              }
                                            }
                                          },
                                          title: AppString.submit,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              });
                            });
                      } else if (result == 'changeDietPlan') {
                        showDeletePopUp(
                          context: context,
                          onConfirm: () {
                            Navigator.pop(context);
                            navigateToScreen(context, const StandardDietPlanScreen());
                          },
                          title: AppString.changeDietPlan,
                          subTitle: AppString.changePlanMsg,
                          icon: Icons.change_circle_outlined,
                          iconColor: AppColors.primaryLightColor,
                          onCancel: () {
                            Navigator.pop(context);
                          },
                        );
                      }
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem(
                        value: 'Add Meal',
                        child: Text(AppString.addMeal, style: textStyle()),
                      ),
                      if (dietViewModel.customerDietModel.dietPlanId.isNotEmpty && dietViewModel.customerDietModel.dietPlanId != '144')
                        PopupMenuItem(
                          value: 'changeDietPlan',
                          child: Text(AppString.changeDietPlan, style: textStyle()),
                        ),
                    ],
                  ),
                ),
              ]),
          body: dietViewModel.dietModel.dietPlanDays != null && dietViewModel.dietModel.dietPlanDays!.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: DatePicker(
                    controller: datePickerController,
                    width: screenWidth(context) / 8,
                    locale: context.locale.toStringWithSeparator(),
                    DateTime.now().subtract(Duration(days: 90)),
                    initialSelectedDate: dietViewModel.selectedDateTime,
                    selectionColor: AppColors.primaryLightColor,
                    selectedTextColor: AppColors.whiteColor,
                    dayTextStyle: textStyle(fontSize: 9, color: getTextColor(context)),
                    dateTextStyle: textStyle(fontSize: 19, fontWeight: FontWeight.w600, color: getTextColor(context)),
                    monthTextStyle: textStyle(fontSize: 9, color: getTextColor(context)),
                    daysCount: dietViewModel.daysCount,
                    onDateChange: (date) {
                      dietViewModel.selectedDateTime = date;
                      dietViewModel.setDateTime(date);
                      dietViewModel.validDate = dietViewModel.selectedDateTime.compareTo(DateTime.now());
                      dietViewModel.selectedDayId = dietViewModel.getDayId(DateFormat('EEEE').format(date));
                      dietViewModel.fetchCustomerDietPlan(
                        customerUserId: widget.customerUserId,
                        context: context,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                showActionButtonList(dietViewModel.dietPlansActionList),
                const SizedBox(height: 14),
                BannersWidget(content: dietViewModel.advertisementContent),
                if (dietViewModel.dayNote.isNotEmpty || dietViewModel.customerDietModel.notes.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: RichText(
                        textAlign: TextAlign.left,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:AppString.note.replaceAll(":", ""),
                              style: textStyleWidget(screenWidth(context) * .033, const Color(0xFF2E95F4), FontWeight.w600),
                            ),
                            WidgetSpan(
                              child: ReadMoreTextWidget(text:  "${dietViewModel.customerDietModel.notes} ${dietViewModel.dayNote}".capitalizeFirst,style: textStyle(fontSize: 12),),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                Padding(
                  padding: const EdgeInsets.only(right: 10, left: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        elevation: 1,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Visibility(
                                    visible: dietViewModel.showTargetValues,
                                    child: CircularPercentIndicator(
                                        radius: screenWidth(context) * 0.07,
                                        center: CircleAvatar(
                                          backgroundColor: Colors.transparent,
                                          radius: screenWidth(context) * 0.028,
                                          child: Image.asset(
                                            'assets/images/spoons.png',
                                            color: isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor,
                                          ),
                                        ),
                                        animation: true,
                                        animationDuration: 1000,
                                        lineWidth: 5,
                                        progressColor: AppColors.primaryLightColor,
                                        backgroundColor: const Color(0xff696969).withValues(alpha:0.3),
                                        percent: dietViewModel.caloriePercentage),
                                  ),
                                  const SizedBox(height: 5),
                                  Visibility(
                                    visible: dietViewModel.showTargetValues,
                                    child: const SizedBox(width: 20),
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              dietViewModel.consumeCalorie.toStringAsFixed(0),
                                              style: textStyle(
                                                  fontSize: screenWidth(context) * .033,
                                                  fontWeight: FontWeight.w600,
                                                  color: dietViewModel.consumeCalorie == 0
                                                      ? isLightMode(context)
                                                      ? AppColors.blackColor
                                                      : AppColors.whiteColor
                                                      : AppColors.primaryLightColor),
                                            ),
                                            Text(
                                              ' ${AppString.outOf} ${dietViewModel.targetCalories.replaceAll(",", "")}',
                                              style: textStyle(fontSize: screenWidth(context) * .033, fontWeight: FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          AppString.caloriesConsumed,
                                          style: textStyle(fontSize: screenWidth(context) * 0.025, fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 50),
                                  GestureDetector(
                                    onTap: () {
                                      navigateToScreen(context, DietInsightsScreen(customerUserId: widget.customerUserId));
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: AppColors.primaryLightColor,
                                      radius: 16,
                                      child: const Icon(Icons.bar_chart_rounded, color: AppColors.whiteColor),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ExpansionTile(
                                trailing: const SizedBox.shrink(),
                                dense: true,
                                shape: Border.all(color: Colors.transparent, width: 0),
                                collapsedShape: Border.all(color: Colors.transparent, width: 0),
                                backgroundColor: Colors.transparent,
                                title: CircleAvatar(
                                  radius: 14,
                                  backgroundColor: AppColors.instance.lightBackgroundColor,
                                  child: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: AppColors.instance.antiScaffoldColor,
                                    size: 24,
                                  ),
                                ),
                                // const Icon(Icons.keyboard_arrow_down_outlined),
                                children: <Widget>[
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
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
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '${dietViewModel.consumeProtein.toStringAsFixed(2)}${AppString.g}', //${dietViewModel.consumeProtein.toStringAsFixed(2)}${AppString.g}
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(height: 2),
                                                LinearPercentIndicator(
                                                  padding: EdgeInsets.zero,
                                                  animation: true,
                                                  animationDuration: 1000,
                                                  progressColor: AppColors.primaryLightColor,
                                                  backgroundColor: AppColors.instance.shadowColor,
                                                  lineHeight: 5,
                                                  percent: dietViewModel.proteinPercentage,
                                                  barRadius: const Radius.circular(5),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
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
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '${dietViewModel.consumeCarbs.toStringAsFixed(2)}${AppString.g}', //${dietViewModel.showMicroNutrients ? ' / ${dietViewModel.targetCarbs.toStringAsFixed(2)}${AppString.g}' : ''}
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(height: 2),
                                                LinearPercentIndicator(
                                                  padding: EdgeInsets.zero,
                                                  animation: true,
                                                  animationDuration: 1000,
                                                  progressColor: AppColors.primaryLightColor,
                                                  backgroundColor: AppColors.instance.shadowColor,
                                                  lineHeight: 5,
                                                  percent: dietViewModel.carbsPercentage,
                                                  barRadius: const Radius.circular(5),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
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
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '${dietViewModel.consumeFats.toStringAsFixed(2)}${AppString.g}',
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(height: 2),
                                                LinearPercentIndicator(
                                                  padding: EdgeInsets.zero,
                                                  animation: true,
                                                  animationDuration: 1000,
                                                  progressColor: AppColors.primaryLightColor,
                                                  backgroundColor: AppColors.instance.shadowColor,
                                                  lineHeight: 5,
                                                  percent: dietViewModel.fatsPercentage,
                                                  barRadius: const Radius.circular(5),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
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
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '${dietViewModel.consumeFibre.toStringAsFixed(2)}${AppString.g}', //${dietViewModel.showMicroNutrients ? ' / ${dietViewModel.targetFibre.toStringAsFixed(2)}${AppString.g}' : ''}
                                                      style: textStyle(fontSize: 11, fontWeight: FontWeight.w500),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(height: 2),
                                                LinearPercentIndicator(
                                                  padding: EdgeInsets.zero,
                                                  animation: true,
                                                  animationDuration: 1000,
                                                  progressColor: AppColors.primaryLightColor,
                                                  backgroundColor: AppColors.instance.shadowColor,
                                                  lineHeight: 5,
                                                  percent: dietViewModel.fibrePercentage,
                                                  barRadius: const Radius.circular(5),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
                if (dietViewModel.loading) ...[
                  const SizedBox(height: 10),
                  ListTileShimmer(itemCount: 8),
                ],
                if (!dietViewModel.loading)
                  Consumer<DietViewModel>(
                    builder: (context, dietViewModel, child) {
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: dietViewModel.customerDietModel.dietPlanList.length,
                        itemBuilder: (context, index) {
                          var dietList = dietViewModel.customerDietModel.dietPlanList;
                          double myConsumedCalories = 0.0;
                          double originalTargetCalories = 0.0;
                          for (MealItem data in dietList[index].mealItems) {
                            if (data.calories!.isNotEmpty && data.recordId!.isNotEmpty) {
                              myConsumedCalories += double.parse(data.calories!);
                            }
                            if (data.ogTargetCalories!.isNotEmpty) {
                              originalTargetCalories += double.parse(data.ogTargetCalories!);
                            }
                          }
                          String title = "";
                          if (dietList[index].mealTotalCalories != null && dietList[index].mealTotalCalories! > originalTargetCalories) {
                            title = "${myConsumedCalories.toStringAsFixed(0)} ${AppString.of} ${dietList[index].mealTotalCalories!.toStringAsFixed(0)} ${AppString.kcal}";
                          } else {
                            if (originalTargetCalories > 0.0) {
                              title = "${myConsumedCalories.toStringAsFixed(0)} ${AppString.of} ${originalTargetCalories.toStringAsFixed(0)} ${AppString.kcal}";
                            } else {
                              title = "${myConsumedCalories.toStringAsFixed(0)} ${AppString.kcal}";
                            }
                          }

                          return dietList[index].showMealToCustomer == "1"
                              ? Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      Expanded(
                                        child: RichText(
                                          textAlign: TextAlign.left,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                  text: dietList[index].mealName,
                                                  style: textStyleWidget(screenWidth(context) * .04, isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor, FontWeight.w500)),
                                              TextSpan(
                                                  text: "  ${dietList[index].mealTime} ",
                                                  style: textStyleWidget(screenWidth(context) * .032,
                                                      isLightMode(context) ? const Color(0xff000000).withValues(alpha:0.5) : AppColors.whiteColor, FontWeight.w500)),
                                            ],
                                          ),
                                        ),
                                      ),
                                      textWidget(title: title, fontSize: screenWidth(context) * 0.032, fontWeight: FontWeight.w500),
                                      const SizedBox(width: 10),
                                      GestureDetector(
                                        onTap: () {
                                          dietViewModel.navigateToAddFoodScreen(
                                            context: context,
                                            customerUserId: widget.customerUserId,
                                            mealId: dietList[index].mealId.toString(),
                                            dietCategoryId: '',
                                          );
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(4),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primaryLightColor),
                                          child: const Icon(Icons.add, color: AppColors.whiteColor, size: 16),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      PopupMenuButton(
                                        child: Container(
                                          height: 24,
                                          width: 24,
                                          alignment: Alignment.centerRight,
                                          child: const Icon(Icons.more_vert),
                                        ),
                                        onSelected: (String result) async {
                                          if (result == 'Edit') {
                                            dietViewModel.mealNameController.text = dietList[index].mealName!;
                                            dietViewModel.period = dietList[index].mealTime;
                                            showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                builder: (BuildContext context) {
                                                  return Consumer<DietViewModel>(builder: (context, dietViewModel, child) {
                                                    return Padding(
                                                      padding: EdgeInsets.only(top: 14.0, left: 14, right: 14, bottom: (MediaQuery.of(context).viewInsets.bottom + 20)),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Text(
                                                            AppString.editMeal,
                                                            style: textStyle(fontSize: screenWidth(context) * 0.033, fontWeight: FontWeight.w600),
                                                          ),
                                                          const SizedBox(height: 10),
                                                          TextField(
                                                            controller: dietViewModel.mealNameController,
                                                            cursorColor: AppColors.instance.antiScaffoldColor,
                                                            decoration: InputDecoration(
                                                              hintText: AppString.mealName,
                                                              contentPadding: const EdgeInsets.all(5.0),
                                                              border: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                                                              focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                                                              enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                                                            ),
                                                            style: textStyle(fontSize: screenWidth(context) * 0.033),
                                                          ),
                                                          const SizedBox(height: 10),
                                                          Row(
                                                            children: [
                                                              Text(
                                                                AppString.enterMealTime,
                                                                style: textStyle(fontSize: screenWidth(context) * 0.033, fontWeight: FontWeight.w600),
                                                              ),
                                                              const SizedBox(width: 30),
                                                              GestureDetector(
                                                                onTap: () async {
                                                                  final TimeOfDay? timeOfDay = await showTimePicker(
                                                                    context: context,
                                                                    initialTime: dietViewModel.selectedTime,
                                                                  );
                                                                  if (timeOfDay != null) {
                                                                    dietViewModel.selectedTime = timeOfDay;
                                                                    dietViewModel.hour = dietViewModel.selectedTime.hour;
                                                                    dietViewModel.min = dietViewModel.selectedTime.minute;
                                                                    dietViewModel.period = dietViewModel.formatTimeOfDay(timeOfDay);
                                                                    dietViewModel.dd();
                                                                  }
                                                                },
                                                                child: Container(
                                                                  decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(15)),
                                                                  width: 130,
                                                                  child: Padding(
                                                                    padding: const EdgeInsets.all(5.0),
                                                                    child: Row(
                                                                      children: [
                                                                        const SizedBox(width: 5),
                                                                        SvgPicture.asset('assets/svg/clock.svg', height: 20, width: 20, fit: BoxFit.cover),
                                                                        const SizedBox(width: 8),
                                                                        Text(
                                                                          dietViewModel.period != null && dietViewModel.period!.isNotEmpty ? dietViewModel.period! : 'Select Time',
                                                                          style: textStyle(fontSize: screenWidth(context) * 0.030, fontWeight: FontWeight.w600, color: Colors.black87),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          const SizedBox(height: 20),
                                                          FractionallySizedBox(
                                                            widthFactor: 1,
                                                            child: SquareFilledButton(
                                                              onTap: () async {
                                                                if (dietViewModel.period.toString().isNotEmpty && dietViewModel.mealNameController.text.isNotEmpty) {
                                                                  await dietViewModel.changeMealInformation(
                                                                    customerUserId: widget.customerUserId,
                                                                    mealTime: dietViewModel.period.toString(),
                                                                    mealName: dietViewModel.mealNameController.text,
                                                                    context: context,
                                                                    imageUrl: dietList[index].mealImage,
                                                                    imageDescription: dietList[index].mealImageDescription,
                                                                    clientNotes: dietList[index].clientMealNotes,
                                                                    dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                                                    mealId: dietList[index].mealId,
                                                                  );
                                                                  Navigator.pop(context);
                                                                } else {
                                                                  if (dietViewModel.mealNameController.text.isEmpty) {
                                                                    Utils().toastMessage(message: "Please enter meal name", backgroundColor: AppColors.redCherry);
                                                                  } else if (dietViewModel.period.toString().isEmpty) {
                                                                    Utils().toastMessage(message: "Please select time", backgroundColor: AppColors.redCherry);
                                                                  }
                                                                }
                                                              },
                                                              title: AppString.submit,
                                                            ),
                                                          ),
                                                          const SizedBox(height: 10),
                                                        ],
                                                      ),
                                                    );
                                                  });
                                                });
                                          } else if (result == 'RemoveClientNotes') {
                                            dietViewModel.changeMealInformation(
                                                customerUserId: widget.customerUserId,
                                                mealTime: dietList[index].mealTime.toString(),
                                                mealName: dietList[index].mealName.toString(),
                                                context: context,
                                                deleteNote: true,
                                                dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                                mealId: dietList[index].mealId,
                                                imageUrl: dietList[index].mealImage,
                                                imageDescription: dietList[index].mealImageDescription,
                                                clientNotes: " ");
                                          } else if (result == 'RemoveMealImage') {
                                            dietViewModel.changeMealInformation(
                                                customerUserId: widget.customerUserId,
                                                mealTime: dietList[index].mealTime.toString(),
                                                mealName: dietList[index].mealName.toString(),
                                                context: context,
                                                deleteImage: true,
                                                dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                                mealId: dietList[index].mealId,
                                                imageUrl: "",
                                                imageDescription: "",
                                                clientNotes: dietList[index].clientMealNotes);
                                          } else if (result == 'ChangeMealImage' || result == 'AddMealImage') {
                                            // String selectedImage = await dietViewModel.selectImageFromGalleryOrCamera(customerUserId: widget.customerUserId, trainerId: '', selectedFileOption: AppString.gallery, context: context);
                                            // if (selectedImage != null && selectedImage.isNotEmpty) {
                                            //   dietViewModel.changeMealInformation(
                                            //       customerUserId: widget.customerUserId,
                                            //       mealTime: dietList[index].mealTime.toString(),
                                            //       mealName: dietList[index].mealName.toString(),
                                            //       context: context,
                                            //       dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                            //       mealId: dietList[index].mealId,
                                            //       imageUrl: selectedImage, //dietViewModel.imageLink,
                                            //       clientNotes: dietList[index].clientMealNotes);
                                            // dietViewModel.fetchCustomerDietPlan(customerUserId: widget.customerUserId, date: dietViewModel.selectedDateTime!, context: context);
                                            // Utils().showSuccessMessage(context, AppString.message, "MEAL IMAGE CHANGED");
                                            // } else {
                                            //   Utils().showErrorMessage(context, AppString.message, "FAILED TO UPLOAD IMAGE");
                                            // }
                                          } else if (result == 'ViewMealImage') {
                                            showMealImage(dietList[index].mealImage.toString(), context);
                                          }
                                        },
                                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                                          PopupMenuItem(value: 'Edit', child: Text(AppString.editMeal)),
                                          if (dietList[index].clientMealNotes!.isNotEmpty && dietList[index].clientMealNotes!.length >= 2)
                                            PopupMenuItem(value: 'RemoveClientNotes', child: Text(AppString.removeClientNotes)),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                if (dietList[index].mealNotes!.isNotEmpty && dietList[index].mealNotes!.length >= 2)
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(3, 10, 3, 4),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: RichText(
                                        textAlign: TextAlign.left,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: AppString.note,
                                              style: textStyleWidget(screenWidth(context) * .033, const Color(0xFF2E95F4), FontWeight.w600),
                                            ),
                                            WidgetSpan(
                                              child: ReadMoreTextWidget(text: dietList[index].mealNotes ?? "",style: textStyle(fontSize: 12),),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 10, bottom: 20),
                                  child: Column(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade50)),
                                        width: screenHeight(context),
                                        alignment: Alignment.center,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: Padding(
                                              padding: const EdgeInsets.only(top: 15, bottom: 10),
                                              child: dietList[index].mealItems.isEmpty
                                                  ? GestureDetector(
                                                onTap: () {
                                                  dietViewModel.navigateToAddFoodScreen(
                                                    context: context,
                                                    customerUserId: widget.customerUserId,
                                                    mealId: dietList[index].mealId.toString(),
                                                    dietCategoryId: '',
                                                  );
                                                },
                                                child: Padding(
                                                  padding: const EdgeInsets.only(bottom: 5.0),
                                                  child: textWidget(title: AppString.grabABite, fontSize: 13),
                                                ),
                                              )
                                                  : Padding(
                                                padding: const EdgeInsets.only(left: 12, right: 12),
                                                child: Column(
                                                  children: dietList[index].mealItems.map((mealItemList) {
                                                    String dValue = mealItemList.quantityUnits ?? "";
                                                    return Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        if (mealItemList.itemName != null && mealItemList.itemName!.isNotEmpty)
                                                          GestureDetector(
                                                            onTap: () {
                                                              dietViewModel.quantityController = TextEditingController(text: mealItemList.quantity);
                                                              mealItemList.totalCalForDietPlan = double.tryParse(mealItemList.calories ?? '') ?? 0;
                                                              dietViewModel.mealQuantityUnit = mealItemList.quantityUnits ?? '';
                                                              showModalBottomSheet(
                                                                  context: context,
                                                                  isScrollControlled: true,
                                                                  builder: (BuildContext context) {
                                                                    dietViewModel.createList(mealItemList);
                                                                    return Consumer<DietViewModel>(builder: (context1, dietViewModel, child) {
                                                                      return Padding(
                                                                        padding: EdgeInsets.only(top: 10.0, left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom),
                                                                        child: Column(
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          mainAxisSize: MainAxisSize.min,
                                                                          children: [
                                                                            Row(
                                                                              children: [
                                                                                ClipOval(
                                                                                  child: Image.network(
                                                                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxzMywjq5k76bga0UVaFPCpCygBWHceLK0VA&s',
                                                                                    width: 40,
                                                                                    height: 40,
                                                                                    fit: BoxFit.cover,
                                                                                  ),
                                                                                ),
                                                                                const SizedBox(width: 10),
                                                                                Expanded(
                                                                                  child: Column(
                                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                                    children: [
                                                                                      Row(
                                                                                        children: [
                                                                                          Image.asset(mealItemList.isVeg == "1" ? AppString.vegImg : AppString.nonVegImg, width: 10),
                                                                                          const SizedBox(
                                                                                            width: 8,
                                                                                          ),
                                                                                          Expanded(child: textWidget(title: mealItemList.itemName, fontSize: 14)),
                                                                                        ],
                                                                                      ),
                                                                                      Text("${mealItemList.dietCategoryName}")
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                                Column(
                                                                                  children: [
                                                                                    textWidget(title: mealItemList.totalCalForDietPlan.toStringAsFixed(2), fontSize: 16),
                                                                                    Text(AppString.kcal)
                                                                                  ],
                                                                                ),
                                                                              ],
                                                                            ),
                                                                            Row(
                                                                              children: [
                                                                                if (mealItemList.isRecipe == '1')
                                                                                  TextButton(
                                                                                    onPressed: () {
                                                                                      navigateToScreen(context, RecipeDetailScreen(masterItemId: mealItemList.masterItemId.toString()));
                                                                                    },
                                                                                    child: Text(
                                                                                      AppString.viewRecipe,
                                                                                      style: textStyle(fontSize: 12, color: AppColors.primaryLightColor),
                                                                                    ),
                                                                                  ),
                                                                                Spacer(),
                                                                                if (mealItemList.quantityUnits != null && mealItemList.quantityUnits!.toLowerCase() != 'gm' && mealItemList.quantityInGms.toString().isNotEmpty) ...[
                                                                                  SvgPicture.asset(AppString.infoSvg, colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn), height: 16),
                                                                                  const SizedBox(width: 6),
                                                                                  textWidget(title: "${mealItemList.quantity} ${mealItemList.quantityUnits} : ${mealItemList.quantityInGms} ${AppString.gm}", fontSize: 12),
                                                                                ],
                                                                              ],
                                                                            ),
                                                                            textWidget(title: AppString.pickQuantity, fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w400),
                                                                            const SizedBox(height: 5),
                                                                            Container(
                                                                              decoration:
                                                                              BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey)),
                                                                              child: Row(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  Expanded(
                                                                                    child: TextFormField(
                                                                                      controller: dietViewModel.quantityController,
                                                                                      onChanged: (value) {
                                                                                        dietViewModel.calculateCalories(
                                                                                            mealItemList.quantity!,
                                                                                            value,
                                                                                            mealItemList.protiensInGms!,
                                                                                            mealItemList.carbsInGms!,
                                                                                            mealItemList.fibersInGms!,
                                                                                            mealItemList.fatsInGms!,
                                                                                            mealItemList.quantityInGms,
                                                                                            mealItemList.quantityInMl);
                                                                                        mealItemList.totalCalForDietPlan = dietViewModel.totalKcalorie ?? 0;
                                                                                      },
                                                                                      cursorColor: AppColors.instance.antiScaffoldColor,
                                                                                      inputFormatters: [
                                                                                        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                                                                                        FilteringTextInputFormatter.deny(RegExp(r'^0+')),
                                                                                      ],
                                                                                      keyboardType: numberKeyboard,
                                                                                      decoration: const InputDecoration(
                                                                                        border: InputBorder.none,
                                                                                        contentPadding: EdgeInsets.fromLTRB(10, 10, 0, 10),
                                                                                        enabledBorder: InputBorder.none,
                                                                                        focusedBorder: InputBorder.none,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                  if (dietViewModel.result.isNotEmpty)
                                                                                    Expanded(
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(5),
                                                                                        child: SizedBox(
                                                                                          height: 40,
                                                                                          child: buildDropdownFormField(
                                                                                            items: dietViewModel.result.map((String items) {
                                                                                              return DropdownMenuItem(
                                                                                                  value: items,
                                                                                                  child: Text(
                                                                                                    items,
                                                                                                    style: textStyle(color: AppColors.primaryLightColor),
                                                                                                  ));
                                                                                            }).toList(),
                                                                                            value: dValue,
                                                                                            onChanged: (String? updateValue) {
                                                                                              if (mealItemList.quantityInGms!.isNotEmpty) {
                                                                                                dietViewModel.quantityController.text = mealItemList.quantityInGms!;
                                                                                                dietViewModel.mealQuantityUnit = updateValue.toString();
                                                                                                dietViewModel.calculationInGms = true;
                                                                                                dietViewModel.calculationInMl = false;
                                                                                                dietViewModel.createList(mealItemList);
                                                                                              }
                                                                                              if (mealItemList.quantityInMl!.isNotEmpty) {
                                                                                                dietViewModel.mealQuantityUnit = updateValue.toString();
                                                                                                dietViewModel.quantityController.text = mealItemList.quantityInMl!;
                                                                                                dietViewModel.calculationInMl = true;
                                                                                                dietViewModel.calculationInGms = false;
                                                                                                dietViewModel.createList(mealItemList);
                                                                                              }
                                                                                              if (updateValue == dValue) {
                                                                                                dietViewModel.mealQuantityUnit = updateValue.toString();
                                                                                                dietViewModel.quantityController.text = mealItemList.quantity!;
                                                                                                dietViewModel.calculationInMl = false;
                                                                                                dietViewModel.calculationInGms = false;
                                                                                              }
                                                                                            },
                                                                                            context: context,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                            const SizedBox(height: 15),
                                                                            Row(
                                                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                              children: [
                                                                                Column(
                                                                                  children: <Widget>[
                                                                                    Text(
                                                                                      AppString.protein,
                                                                                      style: textStyle(fontSize: 10),
                                                                                    ),
                                                                                    Card(
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(8.0),
                                                                                        child: SvgPicture.asset(
                                                                                          "assets/svg/beans.svg",
                                                                                          height: 24,
                                                                                          width: 24,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Text("${dietViewModel.proteinintake}${AppString.g}"),
                                                                                  ],
                                                                                ),
                                                                                Column(
                                                                                  children: [
                                                                                    Text(
                                                                                      AppString.carbs,
                                                                                      style: textStyle(fontSize: 10),
                                                                                    ),
                                                                                    Card(
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(8.0),
                                                                                        child: SvgPicture.asset(
                                                                                          "assets/svg/grain.svg",
                                                                                          height: 24,
                                                                                          width: 24,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Text("${dietViewModel.carbsintake}${AppString.g}"),
                                                                                  ],
                                                                                ),
                                                                                Column(
                                                                                  children: [
                                                                                    Text(
                                                                                      AppString.fats,
                                                                                      style: textStyle(fontSize: 10),
                                                                                    ),
                                                                                    Card(
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(8.0),
                                                                                        child: SvgPicture.asset(
                                                                                          "assets/svg/juice.svg",
                                                                                          height: 24,
                                                                                          width: 24,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Text("${dietViewModel.fatsintake}${AppString.g}"),
                                                                                  ],
                                                                                ),
                                                                                Column(
                                                                                  children: [
                                                                                    Text(
                                                                                      AppString.fibre,
                                                                                      style: textStyle(fontSize: 10),
                                                                                    ),
                                                                                    Card(
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(8.0),
                                                                                        child: SvgPicture.asset(
                                                                                          "assets/svg/fruits.svg",
                                                                                          height: 24,
                                                                                          width: 24,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Text("${dietViewModel.fibreintake}${AppString.g}"),
                                                                                  ],
                                                                                ),
                                                                              ],
                                                                            ),
                                                                            const SizedBox(
                                                                              height: 20,
                                                                            ),
                                                                            Padding(
                                                                              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                                                                              child: FractionallySizedBox(
                                                                                  widthFactor: 1,
                                                                                  child: ElevatedButton(
                                                                                    onPressed: () async {
                                                                                      dietViewModel.totalKcalorie = mealItemList.totalCalForDietPlan;
                                                                                      await dietViewModel.submitMealItem(
                                                                                        customerUserId: widget.customerUserId,
                                                                                        mealId: dietList[index].mealId.toString(),
                                                                                        itemId: mealItemList.itemId.toString(),
                                                                                        recordId: mealItemList.recordId.toString(),
                                                                                        quantity: dietViewModel.quantityController.text,
                                                                                        quantityUnits: dietViewModel.mealQuantityUnit,
                                                                                        protiensInGms: dietViewModel.proteinintake == ""
                                                                                            ? mealItemList.protiensInGms.toString()
                                                                                            : dietViewModel.proteinintake,
                                                                                        fatsInGms: dietViewModel.fatsintake == ""
                                                                                            ? mealItemList.fatsInGms.toString()
                                                                                            : dietViewModel.fatsintake,
                                                                                        carbsInGms: dietViewModel.carbsintake == ""
                                                                                            ? mealItemList.carbsInGms.toString()
                                                                                            : dietViewModel.carbsintake,
                                                                                        fibersInGms: dietViewModel.fibreintake == " "
                                                                                            ? mealItemList.fibersInGms.toString()
                                                                                            : dietViewModel.fibreintake,
                                                                                        calories: dietViewModel.totalKcalorie?.toStringAsFixed(0) == null
                                                                                            ? mealItemList.calories.toString()
                                                                                            : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                                                                        masterItemId: mealItemList.masterItemId.toString(),
                                                                                        primarySource: "None",
                                                                                        isVeg: mealItemList.isVeg.toString(),
                                                                                        quantityInMl: dietViewModel.mealQuantityInMl != null
                                                                                            ? dietViewModel.mealQuantityInMl.toString()
                                                                                            : mealItemList.quantityInMl.toString(),
                                                                                        quantityInGms: dietViewModel.mealQuantityInGram != null
                                                                                            ? dietViewModel.mealQuantityInGram.toString()
                                                                                            : mealItemList.quantityInGms.toString(),
                                                                                        dietCategoryId: mealItemList.dietCategoryId.toString(),
                                                                                        foodSubType: mealItemList.foodSubType.toString(),
                                                                                        isAddedByTrainer: mealItemList.isAddedByTrainer ?? "0",
                                                                                        challenged: "",
                                                                                        recordDate: dietViewModel.selectedDateTime,
                                                                                        taskId: "",
                                                                                        context: context,
                                                                                      );

                                                                                      LocalMealData localMealData = LocalMealData(
                                                                                        itemName: mealItemList.itemName!,
                                                                                        mealId: dietList[index].mealId.toString(),
                                                                                        itemId: mealItemList.itemId.toString(),
                                                                                        recordId: mealItemList.recordId.toString(),
                                                                                        quantity: dietViewModel.quantityController.text,
                                                                                        quantityUnits: dietViewModel.mealQuantityUnit,
                                                                                        protiensInGms: dietViewModel.proteinintake == ""
                                                                                            ? mealItemList.protiensInGms.toString()
                                                                                            : dietViewModel.proteinintake,
                                                                                        fatsInGms: dietViewModel.fatsintake == ""
                                                                                            ? mealItemList.fatsInGms.toString()
                                                                                            : dietViewModel.fatsintake,
                                                                                        carbsInGms: dietViewModel.carbsintake == ""
                                                                                            ? mealItemList.carbsInGms.toString()
                                                                                            : dietViewModel.carbsintake,
                                                                                        fibersInGms: dietViewModel.fibreintake == " "
                                                                                            ? mealItemList.fibersInGms.toString()
                                                                                            : dietViewModel.fibreintake,
                                                                                        calories: dietViewModel.totalKcalorie?.toStringAsFixed(0) == null
                                                                                            ? mealItemList.calories.toString()
                                                                                            : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                                                                        masterItemId: mealItemList.masterItemId.toString(),
                                                                                        primarySource: "None",
                                                                                        isVeg: mealItemList.isVeg.toString(),
                                                                                        quantityInMl: dietViewModel.mealQuantityInMl != null
                                                                                            ? dietViewModel.mealQuantityInMl.toString()
                                                                                            : mealItemList.quantityInMl.toString(),
                                                                                        quantityInGms: dietViewModel.mealQuantityInGram != null
                                                                                            ? dietViewModel.mealQuantityInGram.toString()
                                                                                            : mealItemList.quantityInGms.toString(),
                                                                                        foodSubType: mealItemList.foodSubType.toString(),
                                                                                        isVerified: "0",
                                                                                        isFavorite: false,
                                                                                        catergoryId: mealItemList.dietCategoryId.toString(),
                                                                                        isAddedByTrainer: "0",
                                                                                        challenged: "",
                                                                                        taskId: "",
                                                                                        image: '',
                                                                                        isLogged: "0",
                                                                                        isRecipe: '0',
                                                                                        catergoryName: mealItemList.dietCategoryName.toString(),
                                                                                        isSelfAdded: "0",
                                                                                      );
                                                                                      dietViewModel.addMealData(localMealData);
                                                                                      if (dietViewModel.foodSubmitted) {
                                                                                        dietViewModel.dd();
                                                                                        dietViewModel.fetchCustomerDietPlan(customerUserId: widget.customerUserId, context: context);
                                                                                      }
                                                                                    },
                                                                                    style: ElevatedButton.styleFrom(
                                                                                      backgroundColor: AppColors.primaryLightColor,
                                                                                    ),
                                                                                    child: Padding(
                                                                                      padding: const EdgeInsets.only(
                                                                                        top: 10,
                                                                                        bottom: 10,
                                                                                      ),
                                                                                      child: Text(
                                                                                        AppString.trackFood,
                                                                                        style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                                                                                      ),
                                                                                    ),
                                                                                  )),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      );
                                                                    });
                                                                  });
                                                            },
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child: textWidget(
                                                                        title: mealItemList.itemName,
                                                                        fontSize: screenWidth(context) * 0.04,
                                                                        fontWeight: FontWeight.w500,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(width: 10),
                                                                    mealItemList.recordId!.isEmpty
                                                                        ? SvgPicture.asset(AppString.selectedFood, width: 24)
                                                                        : GestureDetector(
                                                                      onTap: () {
                                                                        showDeletePopUp(
                                                                          context: context,
                                                                          onConfirm: () async {
                                                                            Navigator.pop(context);
                                                                            mealItemList.recordId;
                                                                            await dietViewModel.deleteMealItem(context, mealItemList.recordId);
                                                                            dietViewModel.fetchCustomerDietPlan(customerUserId: widget.customerUserId, context: context);
                                                                          },
                                                                          onCancel: () {
                                                                            Navigator.pop(context);
                                                                          },
                                                                          title: AppString.delete,
                                                                          subTitle: AppString.deleteFood,
                                                                        );
                                                                      },
                                                                      child: SvgPicture.asset('assets/svg/cancel.svg', width: 24),
                                                                    ),
                                                                    Visibility(
                                                                      visible: false,
                                                                      child: IconButton(
                                                                        onPressed: () {
                                                                          showModalBottomSheet(
                                                                              context: context,
                                                                              isScrollControlled: true,
                                                                              builder: (BuildContext context) {
                                                                                dietViewModel.createList(mealItemList);

                                                                                TextEditingController quantityController = TextEditingController(text: mealItemList.quantity);
                                                                                return Consumer<DietViewModel>(builder: (context, dietViewModel, child) {
                                                                                  return Padding(
                                                                                    padding: EdgeInsets.only(
                                                                                        top: 10.0, left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom),
                                                                                    child: Column(
                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                      children: [
                                                                                        Row(
                                                                                          children: [
                                                                                            ClipOval(
                                                                                                child: Image.network(
                                                                                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxzMywjq5k76bga0UVaFPCpCygBWHceLK0VA&s',
                                                                                                  width: 40,
                                                                                                  height: 40,
                                                                                                  fit: BoxFit.cover,
                                                                                                )),
                                                                                            const SizedBox(
                                                                                              width: 10,
                                                                                            ),
                                                                                            Expanded(
                                                                                              child: Column(
                                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                children: [
                                                                                                  Row(
                                                                                                    children: [
                                                                                                      Image.asset(mealItemList.isVeg == "1" ? AppString.vegImg : AppString.nonVegImg,
                                                                                                          width: 10),
                                                                                                      const SizedBox(
                                                                                                        width: 8,
                                                                                                      ),
                                                                                                      Flexible(child: textWidget(title: mealItemList.itemName, fontSize: 14)),
                                                                                                    ],
                                                                                                  ),
                                                                                                  Text("${mealItemList.dietCategoryName}")
                                                                                                ],
                                                                                              ),
                                                                                            ),
                                                                                            Column(
                                                                                              children: [
                                                                                                textWidget(
                                                                                                    title: dietViewModel.totalKcalorie == null
                                                                                                        ? mealItemList.calories
                                                                                                        : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                                                                                    fontSize: 16),
                                                                                                const Text('Kcal')
                                                                                              ],
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        Row(
                                                                                          children: [
                                                                                            if (mealItemList.isRecipe == '1')
                                                                                              TextButton(
                                                                                                onPressed: () {
                                                                                                  navigateToScreen(context, RecipeDetailScreen(masterItemId: mealItemList.masterItemId.toString()));
                                                                                                },
                                                                                                child: Text(
                                                                                                  AppString.viewRecipe,
                                                                                                  style: textStyle(fontSize: 12, color: AppColors.primaryLightColor),
                                                                                                ),
                                                                                              ),
                                                                                            Spacer(),
                                                                                            if (mealItemList.quantityUnits != null && mealItemList.quantityUnits!.toLowerCase() != 'gm' && mealItemList.quantityInGms.toString().isNotEmpty) ...[
                                                                                              SvgPicture.asset(AppString.infoSvg, colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn), height: 16),
                                                                                              const SizedBox(width: 6),
                                                                                              textWidget(title: "${mealItemList.quantity} ${mealItemList.quantityUnits} : ${mealItemList.quantityInGms} ${AppString.gm}", fontSize: 12),
                                                                                            ],
                                                                                          ],
                                                                                        ),
                                                                                        textWidget(
                                                                                            title: AppString.pickQuantity,
                                                                                            fontSize: 10,
                                                                                            color: Colors.grey,
                                                                                            fontWeight: FontWeight.w400),
                                                                                        const SizedBox(height: 5),
                                                                                        Container(
                                                                                          decoration: BoxDecoration(
                                                                                              borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey)),
                                                                                          width: 300,
                                                                                          height: 40,
                                                                                          child: Row(
                                                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                            children: [
                                                                                              SizedBox(
                                                                                                width: 100,
                                                                                                child: Padding(
                                                                                                  padding: const EdgeInsets.all(10.0),
                                                                                                  child: TextField(
                                                                                                    controller: quantityController,
                                                                                                    onChanged: (value) {
                                                                                                      dietViewModel.calculateCalories(
                                                                                                          mealItemList.quantity!,
                                                                                                          value,
                                                                                                          mealItemList.protiensInGms!,
                                                                                                          mealItemList.carbsInGms!,
                                                                                                          mealItemList.fibersInGms!,
                                                                                                          mealItemList.fatsInGms!,
                                                                                                          mealItemList.quantityInGms,
                                                                                                          mealItemList.quantityInMl);
                                                                                                    },
                                                                                                    maxLines: 1,
                                                                                                    cursorColor: AppColors.instance.antiScaffoldColor,
                                                                                                    inputFormatters: [
                                                                                                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                                                                                                      FilteringTextInputFormatter.deny(RegExp(r'^0+')),
                                                                                                    ],
                                                                                                    keyboardType: numberKeyboard,
                                                                                                    decoration: const InputDecoration(
                                                                                                        border: InputBorder.none,
                                                                                                        enabledBorder: InputBorder.none,
                                                                                                        focusedBorder: InputBorder.none),
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                              Padding(
                                                                                                padding: const EdgeInsets.all(5),
                                                                                                child: SizedBox(
                                                                                                  width: 150,
                                                                                                  child: buildDropdownFormField(
                                                                                                    items: dietViewModel.result.map((String items) {
                                                                                                      return DropdownMenuItem(
                                                                                                          value: items,
                                                                                                          child: Text(
                                                                                                            items,
                                                                                                            style: textStyle(color: AppColors.primaryLightColor),
                                                                                                          ));
                                                                                                    }).toList(),
                                                                                                    value: dValue,
                                                                                                    onChanged: (String? updateValue) {
                                                                                                      debugPrint("dropdown=====>$updateValue");
                                                                                                      if (mealItemList.quantityInGms!.isNotEmpty) {
                                                                                                        quantityController.text = mealItemList.quantityInGms!;
                                                                                                        // dietViewModel.calculateCalories(recipeList.quantityInGms,"", recipeList.protiensInGms, recipeList.carbsInGms,recipeList.fibersInGms,recipeList.fatsInGms);
                                                                                                        dietViewModel.calculationInGms = true;
                                                                                                        dietViewModel.calculationInMl = false;
                                                                                                        dietViewModel.createList(mealItemList);
                                                                                                      }
                                                                                                      if (mealItemList.quantityInMl!.isNotEmpty) {
                                                                                                        quantityController.text = mealItemList.quantityInMl!;
                                                                                                        dietViewModel.calculationInMl = true;
                                                                                                        dietViewModel.calculationInGms = false;
                                                                                                        dietViewModel.createList(mealItemList);
                                                                                                      }
                                                                                                      if (updateValue == dValue) {
                                                                                                        quantityController.text = mealItemList.quantity!;
                                                                                                        dietViewModel.calculationInMl = false;
                                                                                                        dietViewModel.calculationInGms = false;
                                                                                                      }
                                                                                                    },
                                                                                                    context: context,
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                        const SizedBox(height: 15),
                                                                                        Row(
                                                                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                                          children: [
                                                                                            Column(
                                                                                              children: [
                                                                                                Text(
                                                                                                  AppString.protein,
                                                                                                  style: textStyle(fontSize: 10),
                                                                                                ),
                                                                                                Card(
                                                                                                    child: SvgPicture.asset(
                                                                                                      "assets/svg/beans.svg",
                                                                                                      height: 40,
                                                                                                      width: 40,
                                                                                                    )),
                                                                                                Text("${dietViewModel.proteinintake}${AppString.g}"),
                                                                                                // Text("${dietViewModel.calculateCalories(dietList[index].mealItems![i].protiensInGms.toString(), quantityController.text)}")
                                                                                              ],
                                                                                            ),
                                                                                            Column(
                                                                                              children: [
                                                                                                Text(
                                                                                                  AppString.carbs,
                                                                                                  style: textStyle(fontSize: 10),
                                                                                                ),
                                                                                                Card(
                                                                                                    child: SvgPicture.asset(
                                                                                                      "assets/svg/grain.svg",
                                                                                                      height: 40,
                                                                                                      width: 40,
                                                                                                    )),
                                                                                                Text("${dietViewModel.carbsintake}${AppString.g}"),
                                                                                              ],
                                                                                            ),
                                                                                            Column(
                                                                                              children: [
                                                                                                Text(
                                                                                                  AppString.fats,
                                                                                                  style: textStyle(fontSize: 10),
                                                                                                ),
                                                                                                Card(
                                                                                                  child: SvgPicture.asset(
                                                                                                    "assets/svg/juice.svg",
                                                                                                    height: 40,
                                                                                                    width: 40,
                                                                                                  ),
                                                                                                ),
                                                                                                Text("${dietViewModel.fatsintake}${AppString.g}"),
                                                                                              ],
                                                                                            ),
                                                                                            Column(
                                                                                              children: [
                                                                                                Text(
                                                                                                  AppString.fiber,
                                                                                                  style: textStyle(fontSize: 10),
                                                                                                ),
                                                                                                Card(
                                                                                                    child: SvgPicture.asset(
                                                                                                      "assets/svg/fruits.svg",
                                                                                                      height: 40,
                                                                                                      width: 40,
                                                                                                    )),
                                                                                                Text("${dietViewModel.fibreintake}${AppString.g}"),
                                                                                              ],
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        const Spacer(),
                                                                                        Padding(
                                                                                          padding: const EdgeInsets.only(
                                                                                            left: 30,
                                                                                            right: 30,
                                                                                          ),
                                                                                          child: FractionallySizedBox(
                                                                                              widthFactor: 1,
                                                                                              child: ElevatedButton(
                                                                                                onPressed: () {
                                                                                                  dietViewModel.submitMealItem(
                                                                                                      customerUserId: widget.customerUserId,
                                                                                                      mealId: dietList[index].mealId.toString(),
                                                                                                      itemId: mealItemList.itemId.toString(),
                                                                                                      recordId: mealItemList.recordId.toString(),
                                                                                                      quantity: mealItemList.quantity.toString(),
                                                                                                      quantityUnits: mealItemList.quantityUnits.toString(),
                                                                                                      protiensInGms: dietViewModel.proteinintake == ""
                                                                                                          ? mealItemList.protiensInGms.toString()
                                                                                                          : dietViewModel.proteinintake,
                                                                                                      fatsInGms: dietViewModel.fatsintake == ""
                                                                                                          ? mealItemList.fatsInGms.toString()
                                                                                                          : dietViewModel.fatsintake,
                                                                                                      carbsInGms: dietViewModel.carbsintake == ""
                                                                                                          ? mealItemList.carbsInGms.toString()
                                                                                                          : dietViewModel.carbsintake,
                                                                                                      fibersInGms: dietViewModel.fibreintake == ""
                                                                                                          ? mealItemList.fibersInGms.toString()
                                                                                                          : dietViewModel.fibreintake,
                                                                                                      calories: dietViewModel.totalKcalorie?.toStringAsFixed(0) == null
                                                                                                          ? mealItemList.calories.toString()
                                                                                                          : dietViewModel.totalKcalorie!.toStringAsFixed(0),
                                                                                                      masterItemId: mealItemList.masterItemId.toString(),
                                                                                                      primarySource: "None",
                                                                                                      recordDate: dietViewModel.selectedDateTime,
                                                                                                      isVeg: mealItemList.isVeg.toString(),
                                                                                                      quantityInMl: mealItemList.quantityInMl.toString(),
                                                                                                      quantityInGms: mealItemList.quantityInGms.toString(),
                                                                                                      dietCategoryId: mealItemList.dietCategoryId.toString(),
                                                                                                      foodSubType: mealItemList.foodSubType.toString(),
                                                                                                      isAddedByTrainer: mealItemList.isAddedByTrainer ?? "0",
                                                                                                      challenged: "",
                                                                                                      taskId: "",
                                                                                                      context: context);
                                                                                                  dietViewModel.fetchCustomerDietPlan(
                                                                                                      customerUserId: widget.customerUserId, context: context);
                                                                                                },
                                                                                                style: ElevatedButton.styleFrom(
                                                                                                  backgroundColor: AppColors.primaryLightColor,
                                                                                                ),
                                                                                                child: Padding(
                                                                                                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                                                                                                  child: Text(
                                                                                                    AppString.trackFood,
                                                                                                    style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                                                                                                  ),
                                                                                                ),
                                                                                              )),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  );
                                                                                });
                                                                              });
                                                                        },
                                                                        icon: Icon(
                                                                          Icons.mode_edit,
                                                                          size: screenWidth(context) * 0.04,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                Align(
                                                                  alignment: Alignment.centerLeft,
                                                                  child: RichText(
                                                                    textAlign: TextAlign.left,
                                                                    text: TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text: '${AppString.qty}: ${mealItemList.quantity} ${mealItemList.quantityUnits}',
                                                                          style: textStyleWidget(screenWidth(context) * 0.025, AppColors.instance.textColor, FontWeight.w500),
                                                                        ),
                                                                        TextSpan(
                                                                          text: ' ${double.parse(mealItemList.calories!).toStringAsFixed(0)} ${AppString.kcal}',
                                                                          style: textStyleWidget(screenWidth(context) * .033, AppColors.secondaryColor, FontWeight.w600),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                                const SizedBox(height: 4),
                                                              ],
                                                            ),
                                                          ),
                                                        Visibility(
                                                          visible: (mealItemList.alternateFoods ?? []).isNotEmpty,
                                                          child: GestureDetector(
                                                            onTap: () {
                                                              showModalBottomSheet(
                                                                  context: context,
                                                                  isScrollControlled: true,
                                                                  builder: (BuildContext context) {
                                                                    return Consumer<DietViewModel>(builder: (context, dietViewModel, child) {
                                                                      return Padding(
                                                                        padding: EdgeInsets.only(top: 10.0, left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom),
                                                                        child: Column(
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          mainAxisSize: MainAxisSize.min,
                                                                          children: [
                                                                            Row(
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              children: [
                                                                                textWidget(
                                                                                    title: AppString.viewAlternateFood,
                                                                                    fontSize: screenWidth(context) * 0.040,
                                                                                    fontWeight: FontWeight.w600),
                                                                                const SizedBox(width: 10),
                                                                                const CloseButton(),
                                                                              ],
                                                                            ),
                                                                            const SizedBox(height: 8),
                                                                            ListView.separated(
                                                                                shrinkWrap: true,
                                                                                itemCount: (mealItemList.alternateFoods ?? []).length,
                                                                                separatorBuilder: (BuildContext context, int index) => const Divider(),
                                                                                itemBuilder: (ctx, pos) {
                                                                                  AlternateFoods data = mealItemList.alternateFoods![pos];
                                                                                  return Column(
                                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                                    children: [
                                                                                      Row(
                                                                                        children: [
                                                                                          Expanded(
                                                                                            child: Column(
                                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              children: [
                                                                                                Row(
                                                                                                  children: [
                                                                                                    Image.asset(data.isVeg == "1" ? AppString.vegImg : AppString.nonVegImg,
                                                                                                        width: 10),
                                                                                                    const SizedBox(
                                                                                                      width: 8,
                                                                                                    ),
                                                                                                    textWidget(title: data.itemName, fontSize: 14),
                                                                                                  ],
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                      const SizedBox(height: 6),
                                                                                      textWidget(
                                                                                          title: "${AppString.quantity}: ${data.quantity} ${data.quantityUnits}", fontSize: 13.5),
                                                                                      const SizedBox(height: 6),
                                                                                      GestureDetector(
                                                                                        onTap: () async {
                                                                                          await dietViewModel.submitMealItem(
                                                                                              customerUserId: widget.customerUserId,
                                                                                              mealId: dietList[index].mealId.toString(),
                                                                                              itemId: data.itemId.toString(),
                                                                                              recordId: data.recordId.toString(),
                                                                                              quantity: data.quantity ?? "",
                                                                                              quantityUnits: data.quantityUnits ?? "",
                                                                                              protiensInGms: data.protiensInGms.toString(),
                                                                                              fatsInGms: data.fatsInGms.toString(),
                                                                                              carbsInGms: data.carbsInGms.toString(),
                                                                                              fibersInGms: data.fibersInGms.toString(),
                                                                                              calories: data.calories.toString(),
                                                                                              masterItemId: data.masterItemId.toString(),
                                                                                              primarySource: "None",
                                                                                              isVeg: data.isVeg.toString(),
                                                                                              quantityInMl: data.quantityInMl.toString(),
                                                                                              quantityInGms: data.quantityInGms.toString(),
                                                                                              dietCategoryId: data.dietCategoryId.toString(),
                                                                                              foodSubType: data.foodSubType.toString(),
                                                                                              isAddedByTrainer: data.isAddedByTrainer ?? "0",
                                                                                              challenged: "",
                                                                                              recordDate: dietViewModel.selectedDateTime,
                                                                                              taskId: "",
                                                                                              context: context);

                                                                                          LocalMealData localMealData = LocalMealData(
                                                                                            itemName: data.itemName!,
                                                                                            mealId: dietList[index].mealId.toString(),
                                                                                            itemId: data.itemId.toString(),
                                                                                            recordId: data.recordId.toString(),
                                                                                            quantity: data.quantity ?? "",
                                                                                            quantityUnits: data.quantityUnits ?? "",
                                                                                            protiensInGms: data.protiensInGms.toString(),
                                                                                            fatsInGms: data.fatsInGms.toString(),
                                                                                            carbsInGms: data.carbsInGms.toString(),
                                                                                            fibersInGms: data.fibersInGms.toString(),
                                                                                            calories: data.calories.toString(),
                                                                                            masterItemId: data.masterItemId.toString(),
                                                                                            primarySource: "None",
                                                                                            isVeg: data.isVeg.toString(),
                                                                                            quantityInMl: data.quantityInMl.toString(),
                                                                                            quantityInGms: data.quantityInGms.toString(),
                                                                                            foodSubType: data.foodSubType.toString(),
                                                                                            isVerified: "0",
                                                                                            isFavorite: false,
                                                                                            catergoryId: data.dietCategoryId.toString(),
                                                                                            isAddedByTrainer: "0",
                                                                                            challenged: "",
                                                                                            taskId: "",
                                                                                            image: '',
                                                                                            isLogged: "0",
                                                                                            isRecipe: "0",
                                                                                            catergoryName: data.dietCategoryName.toString(),
                                                                                            isSelfAdded: "0",
                                                                                          );
                                                                                          dietViewModel.addMealData(localMealData);

                                                                                          if (dietViewModel.foodSubmitted) {
                                                                                            dietViewModel.dd();
                                                                                            dietViewModel.fetchCustomerDietPlan(
                                                                                                customerUserId: widget.customerUserId, context: context);
                                                                                          }
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: const EdgeInsets.symmetric(vertical: 4),
                                                                                          child: textWidget(
                                                                                              title: AppString.clickHereToLog,
                                                                                              fontSize: 13.5,
                                                                                              color: AppColors.instance.textColor,
                                                                                              fontWeight: FontWeight.w600),
                                                                                        ),
                                                                                      ),
                                                                                      const SizedBox(height: 10),
                                                                                    ],
                                                                                  );
                                                                                })
                                                                          ],
                                                                        ),
                                                                      );
                                                                    });
                                                                  });
                                                            },
                                                            child: textWidget(
                                                                title: AppString.viewAlternateFood,
                                                                color: Theme.of(context).primaryColor,
                                                                fontSize: screenWidth(context) * 0.030,
                                                                fontWeight: FontWeight.w600),
                                                          ),
                                                        ),
                                                        // const SizedBox(height: 4),
                                                        const Divider(color: Colors.grey)
                                                      ],
                                                    );
                                                  }).toList(),
                                                ),
                                              )),
                                        ),
                                      ),
                                      Visibility(
                                          visible: dietList[index].clientMealNotes!.length >= 2 ? true : false,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 12.0, right: 12, bottom: 12, top: 12),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Align(
                                                        alignment: Alignment.centerLeft,
                                                        child: RichText(
                                                          textAlign: TextAlign.left,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: '${AppString.myNote}: ',
                                                                style: textStyleWidget(screenWidth(context) * 0.033, const Color(0xFF2E95F4), FontWeight.w500),
                                                              ),
                                                              TextSpan(
                                                                text: dietList[index].clientMealNotes,
                                                                style: textStyleWidget(
                                                                    screenWidth(context) * 0.033, isLightMode(context) ? AppColors.blackColor : AppColors.whiteColor, FontWeight.w500),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        /* GestureDetector(
                                                                      onTap: () => addEditMealNote(
                                                                        dietViewModel: dietViewModel,
                                                                        dietPlanList: dietList[index],
                                                                        context: context,
                                                                      ),
                                                                      child: SvgPicture.asset(
                                                                        AppString.editSvg,
                                                                        colorFilter: ColorFilter.mode(AppColors.secondaryColor, BlendMode.srcIn),
                                                                        width: 24,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(width: 8),*/
                                                        GestureDetector(
                                                          onTap: () {
                                                            showDeletePopUp(
                                                                context: context,
                                                                onConfirm: () {
                                                                  dietViewModel.changeMealInformation(
                                                                    customerUserId: widget.customerUserId,
                                                                    mealTime: dietList[index].mealTime.toString(),
                                                                    mealName: dietList[index].mealName.toString(),
                                                                    context: context,
                                                                    dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                                                    mealId: dietList[index].mealId,
                                                                    imageUrl: dietList[index].mealImage,
                                                                    deleteNote: true,
                                                                    imageDescription: dietList[index].mealImageDescription,
                                                                    clientNotes: " ",
                                                                  );
                                                                  Navigator.pop(context);
                                                                },
                                                                onCancel: () {
                                                                  Navigator.pop(context);
                                                                },
                                                                title: AppString.deleteNotes,
                                                                subTitle: AppString.youWantToDeleteNotes);
                                                          },
                                                          child: SvgPicture.asset(
                                                            AppString.deleteSvg,
                                                            colorFilter: const ColorFilter.mode(Colors.redAccent, BlendMode.srcIn),
                                                            width: 24,
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          )),
                                      Visibility(
                                        visible: (dietList[index].mealImage ?? "").isNotEmpty || (dietList[index].mealImageDescription ?? "").isNotEmpty,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Visibility(
                                                          visible: (dietList[index].mealImage ?? "").isNotEmpty,
                                                          child: textWidget(title: AppString.myMealImage, fontSize: screenWidth(context) * 0.030, fontWeight: FontWeight.w600),
                                                        ),
                                                        Visibility(
                                                          visible: (dietList[index].mealImageDescription ?? "").isNotEmpty,
                                                          child: textWidget(title: dietList[index].mealImageDescription ?? "", fontSize: screenWidth(context) * 0.028),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Visibility(
                                                        visible: (dietList[index].mealImage ?? "").isNotEmpty,
                                                        child: GestureDetector(
                                                          onTap: () => navigateToScreen(
                                                            context,
                                                            FullScreenImageViewWidget(imageUrl: dietList[index].mealImage.toString()),
                                                          ),
                                                          child: const Icon(
                                                            Icons.remove_red_eye_outlined,
                                                            color: Colors.blue,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      GestureDetector(
                                                        onTap: () {
                                                          showDeletePopUp(
                                                              context: context,
                                                              onConfirm: () {
                                                                dietViewModel.changeMealInformation(
                                                                  customerUserId: widget.customerUserId,
                                                                  mealTime: dietList[index].mealTime.toString(),
                                                                  mealName: dietList[index].mealName.toString(),
                                                                  context: context,
                                                                  dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                                                                  mealId: dietList[index].mealId,
                                                                  imageUrl: "",
                                                                  deleteImage: true,
                                                                  imageDescription: "",
                                                                  clientNotes: dietList[index].clientMealNotes,
                                                                );
                                                                Navigator.pop(context);
                                                              },
                                                              onCancel: () {
                                                                Navigator.pop(context);
                                                              },
                                                              title: AppString.deleteMealPhoto,
                                                              subTitle: AppString.youWantToDeleteMealPhoto);
                                                        },
                                                        child: SvgPicture.asset(
                                                          AppString.deleteSvg,
                                                          colorFilter: const ColorFilter.mode(Colors.redAccent, BlendMode.srcIn),
                                                          width: 24,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: dietList[index].mealItems.isNotEmpty ? true : false,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: GestureDetector(
                                                  onTap: () => addEditMealNote(
                                                    dietViewModel: dietViewModel,
                                                    dietPlanList: dietList[index],
                                                    context: context,
                                                  ),
                                                  child: Visibility(
                                                    visible: dietList[index].clientMealNotes!.length >= 2 ? false : true,
                                                    replacement: Padding(
                                                      padding: const EdgeInsets.only(top: 10),
                                                      child: Row(
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Icon(Icons.edit_outlined, color: AppColors.primaryLightColor, size: 18),
                                                          const SizedBox(width: 2),
                                                          textWidget(
                                                            title: AppString.editNote,
                                                            fontSize: screenWidth(context) * 0.035,
                                                            color: AppColors.primaryLightColor,
                                                            fontWeight: FontWeight.w500,
                                                            textAlign: TextAlign.start,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(top: 10),
                                                      child: textWidget(
                                                        title: AppString.plusAddNotes,
                                                        fontSize: screenWidth(context) * 0.035,
                                                        color: AppColors.primaryLightColor,
                                                        fontWeight: FontWeight.w500,
                                                        textAlign: TextAlign.start,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                flex: 2,
                                                child: GestureDetector(
                                                  onTap: () async {
                                                    addEditViewRemoveMealPhoto(
                                                      dietViewModel: dietViewModel,
                                                      dietPlanList: dietList[index],
                                                      context: context,
                                                    );
                                                  },
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top: 10),
                                                    child: textWidget(
                                                      title: dietList[index].mealImage!.isEmpty ? AppString.plusAddMealPhoto : "+ ${AppString.replaceImage}",
                                                      fontSize: screenWidth(context) * 0.035,
                                                      color: AppColors.primaryLightColor,
                                                      fontWeight: FontWeight.w500,
                                                      textAlign: TextAlign.end,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                              : const SizedBox.shrink();
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Container(
                            height: 5,
                            color: const Color(0xff000000).withValues(alpha:0.03),
                          );
                        },
                      );
                    },
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16.0, 16, 20),
                  child: ReferenceDataWidget(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  showMealImage(String mealImage, BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext ctx) => ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                visualDensity: const VisualDensity(horizontal: -1, vertical: -1),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: cachedNetworkImageWidget(imageUrl: mealImage, context: context),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  addEditMealNote({
    required DietViewModel dietViewModel,
    required DietPlanList dietPlanList,
    required BuildContext context,
  }) {
    if (dietPlanList.clientMealNotes!.isNotEmpty) {
      dietViewModel.noteController.text = dietPlanList.clientMealNotes!;
    } else {
      dietViewModel.noteController.text = "";
    }

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (BuildContext context) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 12, right: 12, top: 10),
            child: ListView(
              shrinkWrap: true,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(child: textWidget(title: AppString.addYourMealNotes, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                        visualDensity: const VisualDensity(horizontal: -1, vertical: -1),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: dietViewModel.noteController,
                  cursorColor: AppColors.instance.antiScaffoldColor,
                  decoration: InputDecoration(
                    hintText: AppString.writeNotes,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  style: textStyle(fontSize: screenWidth(context) * 0.033),
                ),
                const SizedBox(height: 10),
                FractionallySizedBox(
                  widthFactor: 0.8,
                  child: ElevatedButton(
                    onPressed: () async {
                      dietViewModel.changeMealInformation(
                        customerUserId: widget.customerUserId,
                        mealTime: dietPlanList.mealTime.toString(),
                        mealName: dietPlanList.mealName.toString(),
                        context: context,
                        dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                        mealId: dietPlanList.mealId,
                        imageUrl: dietPlanList.mealImage,
                        imageDescription: dietPlanList.mealImageDescription,
                        clientNotes: dietViewModel.noteController.text,
                        dismissBottomSheet: true,
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLightColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                        bottom: 10,
                      ),
                      child: Text(
                        AppString.submit,
                        style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          );
        });
  }

  addEditViewRemoveMealPhoto({
    required DietViewModel dietViewModel,
    required DietPlanList dietPlanList,
    required BuildContext context,
  }) async {
    dietViewModel.editMealDescription(false);
    dietViewModel.mealSelectedImage = null;
    dietViewModel.mealImageUrl = "";
    dietViewModel.mealImageDescController.text = "";

    if ((dietPlanList.mealImage ?? "").isEmpty) {
      return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (BuildContext context) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Consumer<DietViewModel>(builder: (context, data, child) {
            return ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
              children: [
                Column(
                  children: [
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(child: textWidget(title: AppString.addMealImage, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                          visualDensity: const VisualDensity(horizontal: -1, vertical: -1),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    dietViewModel.mealSelectedImage != null ? MobileAndWebImage(file: dietViewModel.mealSelectedImage!) : const SizedBox(),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () async {
                        await changeMealPhoto(
                          dietViewModel: dietViewModel,
                          dietPlanList: dietPlanList,
                          context: context,
                        ).then((value) {
                          setState(() {
                            dietViewModel.mealSelectedImage = value;
                          });
                          if (dietViewModel.mealSelectedImage != null) {
                            Utils().toastMessage(message: 'Meal image uploaded. Please submit to proceed', backgroundColor: AppColors.primaryLightColor);
                          }
                          setState(() {});
                        });
                      },
                      child: Container(
                        width: screenWidth(context),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Theme.of(context).primaryColor),
                          borderRadius: const BorderRadius.all(Radius.circular(6)),
                        ),
                        child: customElevatedButtonIcon(
                          context: context,
                          label: dietViewModel.mealSelectedImage != null ? AppString.clickHereToReplaceImage : AppString.clickHereToUploadTheMealImage,
                          backgroundColor: Colors.transparent,
                          icon: Icons.file_upload,
                          textColor: AppColors.secondaryColor,
                          iconColor: AppColors.secondaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: dietViewModel.mealImageDescController,
                      cursorColor: AppColors.instance.antiScaffoldColor,
                      decoration: const InputDecoration(
                        hintText: "Write Description",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                      style: textStyle(fontSize: screenWidth(context) * 0.033),
                    ),
                    const SizedBox(height: 10),
                    FractionallySizedBox(
                      widthFactor: 0.8,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (dietViewModel.mealSelectedImage != null) {
                            dietViewModel.mealImageUrl = await dietViewModel.uploadImage(dietViewModel.mealSelectedImage);

                            dietViewModel.changeMealInformation(
                              customerUserId: widget.customerUserId,
                              mealTime: dietPlanList.mealTime.toString(),
                              mealName: dietPlanList.mealName.toString(),
                              context: context,
                              dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                              mealId: dietPlanList.mealId,
                              imageUrl: dietViewModel.mealImageUrl ?? "",
                              imageDescription: dietViewModel.mealImageDescController.text,
                              clientNotes: dietViewModel.noteController.text,
                              dismissBottomSheet: true,
                            );
                          } else {
                            Utils().toastMessage(message: "Please select Meal Photo", backgroundColor: AppColors.redColor);
                          }
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLightColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 10),
                          child: Text(
                            AppString.submit,
                            style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ],
            );
          }),
        ),
      );
    } else {
      dietViewModel.mealImageDescController.text = dietPlanList.mealImageDescription ?? "";

      return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (BuildContext context) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Consumer<DietViewModel>(builder: (context, data, child) {
            return ListView(
              shrinkWrap: true,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: textWidget(
                          title: AppString.replaceMealImage,
                          fontSize: screenWidth(context) * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                        visualDensity: const VisualDensity(horizontal: -1, vertical: -1),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CachedNetworkImage(
                    imageUrl: dietPlanList.mealImage.toString(),
                    fit: BoxFit.cover,
                    height: screenWidth(context) / 2,
                    width: screenWidth(context) / 3,
                    //screenWidth(context),
                    placeholder: (context, url) => ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 300),
                    errorWidget: (context, url, error) => Image.asset(AppString.noChallengeImg, fit: BoxFit.fill),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GestureDetector(
                    onTap: () async {
                      XFile? selectedImage = await changeMealPhoto(
                        dietViewModel: dietViewModel,
                        dietPlanList: dietPlanList,
                        context: context,
                      );

                      if (selectedImage != null) {
                        dietViewModel.mealSelectedImage = selectedImage;
                        dietViewModel.mealImageUrl = await dietViewModel.uploadImage(dietViewModel.mealSelectedImage);

                        dietViewModel.changeMealInformation(
                          customerUserId: widget.customerUserId,
                          mealTime: dietPlanList.mealTime.toString(),
                          mealName: dietPlanList.mealName.toString(),
                          context: context,
                          dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                          mealId: dietPlanList.mealId,
                          imageUrl: dietViewModel.mealImageUrl ?? "",
                          imageDescription: dietViewModel.mealImageDescController.text,
                          clientNotes: dietViewModel.noteController.text,
                          dismissBottomSheet: true,
                        );
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(color: Theme.of(context).primaryColor),
                        borderRadius: const BorderRadius.all(Radius.circular(6)),
                      ),
                      child: customElevatedButtonIcon(
                        context: context,
                        label: AppString.clickHereToUploadTheMealImage,
                        backgroundColor: Colors.transparent,
                        icon: Icons.file_upload,
                        textColor: AppColors.secondaryColor,
                        iconColor: AppColors.secondaryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Visibility(
                  visible: (dietPlanList.mealImageDescription ?? "").isNotEmpty && !dietViewModel.editMealDesc,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(color: Colors.grey),
                        borderRadius: const BorderRadius.all(Radius.circular(6)),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => dietViewModel.editMealDescription(true),
                            padding: EdgeInsets.zero,
                            icon: Icon(Icons.edit, size: 20, color: Theme.of(context).primaryColor),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: textWidget(
                              title: dietPlanList.mealImageDescription ?? "",
                              fontSize: screenWidth(context) * 0.032,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: (dietPlanList.mealImageDescription ?? "").isEmpty || dietViewModel.editMealDesc,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: dietViewModel.mealImageDescController,
                      cursorColor: AppColors.instance.antiScaffoldColor,
                      decoration: const InputDecoration(
                        hintText: "Write Description",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                      style: textStyle(fontSize: screenWidth(context) * 0.033),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Visibility(
                  visible: (dietPlanList.mealImageDescription ?? "").isEmpty || dietViewModel.editMealDesc,
                  child: FractionallySizedBox(
                    widthFactor: 0.8,
                    child: ElevatedButton(
                      onPressed: () async {
                        dietViewModel.changeMealInformation(
                          customerUserId: widget.customerUserId,
                          mealTime: dietPlanList.mealTime.toString(),
                          mealName: dietPlanList.mealName.toString(),
                          context: context,
                          dietPlanId: dietViewModel.customerDietModel.dietPlanId.toString(),
                          mealId: dietPlanList.mealId,
                          imageUrl: dietPlanList.mealImage ?? "",
                          imageDescription: dietViewModel.mealImageDescController.text,
                          clientNotes: dietViewModel.noteController.text,
                          dismissBottomSheet: true,
                        );
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLightColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 10,
                          bottom: 10,
                        ),
                        child: Text(
                          AppString.submit,
                          style: textStyle(fontWeight: FontWeight.w500, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            );
          }),
        ),
      );
    }
  }

  Future changeMealPhoto({
    required DietViewModel dietViewModel,
    required dietPlanList,
    required BuildContext context,
  }) async {
    XFile? selectedImage;

    await cupertinoDialogWidget(
      title: AppString.uploadPhoto,
      description: AppString.uploadPhotoQuestion,
      icon: FontAwesomeIcons.photoFilm,
      screenWidth: screenWidth(context),
      onYesTap: () async {
        selectedImage = await dietViewModel.selectImageFromGalleryOrCamera(customerUserId: widget.customerUserId, trainerId: '', selectedFileOption: AppString.gallery, context: context);
      },
      onNoTap: () async {
        selectedImage = await dietViewModel.selectImageFromGalleryOrCamera(customerUserId: widget.customerUserId, trainerId: '', selectedFileOption: AppString.camera, context: context);
      },
      noTapTitle: AppString.camera,
      yesTapTitle: AppString.gallery,
      context: context,
    );

    return selectedImage;
  }
}

Widget showActionButtonList(List<DietPlanScreenActionModel> dietPlansActionList) {
  return dietPlansActionList.isNotEmpty
      ? Column(
    children: [
      SizedBox(
        height: 40,
        child: Align(
          alignment: Alignment.centerLeft,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: dietPlansActionList.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (ctx, pos) => GestureDetector(
              onTap: dietPlansActionList[pos].onPressed,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200, width: 2.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      dietPlansActionList[pos].icon,
                      width: 16,
                      height: 16,
                      colorFilter: ColorFilter.mode(AppColors.primaryLightColor, BlendMode.srcIn),
                    ),
                    const SizedBox(width: 10),
                    textWidget(
                      title: dietPlansActionList[pos].label,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 10),
    ],
  )
      : const SizedBox.shrink();
}

class MobileAndWebImage extends StatelessWidget {
  final XFile file;
  const MobileAndWebImage({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isMobile) {
      return SizedBox(
        height: 100,
        width: 100,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.file(File(file.path)),
        ),
      );
    } else {
      return SizedBox(
        height: 100,
        width: 100,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(file.path),
        ),
      );
    }
  }
}
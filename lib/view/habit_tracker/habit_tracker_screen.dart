import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view/habit_tracker/weekly.dart';
import 'package:strong_kiddo/view_model/habit_tracker/habit_tracker_view_model.dart';

import '../../utils/app_string.dart';
import 'overall.dart';
import 'today.dart';

class HabitTrackerScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;
  const HabitTrackerScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<HabitTrackerScreen> createState() => _HabitTrackerScreenState();
}

class _HabitTrackerScreenState extends State<HabitTrackerScreen> with SingleTickerProviderStateMixin {
  late TabController tabController;
  int currentTabIndex = 0;
  final tabs = [
    Tab(text: AppString.today),
    Tab(text: AppString.weekly),
    Tab(text: AppString.overall),
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    tabController.addListener(() {
      currentTabIndex = tabController.index;
      setState(() {});
    });
    final classesViewModel = Provider.of<HabitTrackerViewModel>(context, listen: false);
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.trainerId = widget.trainerId;
    classesViewModel.initData();
    classesViewModel.callParallelApi(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final habitTrackerModel = context.watch<HabitTrackerViewModel>();
    final size = MediaQuery.of(context).size;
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
            AppString.habitTracker,
            style: textStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          /*  actions: [
            if (tabController.index == 2) ...{
              Transform.scale(
                scale: 0.7,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffF8F8F8),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  alignment: Alignment.center,
                  height: size.height / 40,
                  width: MediaQuery.of(context).size.width / 3,
                  child: DropdownButton(
                    focusColor: Colors.transparent,
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(fontSize: 15),
                    value: dropownValue,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      size: 30,
                      color: Color(0xff1C95EC),
                    ),
                    underline: const SizedBox.shrink(),
                    items: items.map((String items) {
                      return DropdownMenuItem(
                        value: items,
                        child: Text(items),
                      );
                    }).toList(),
                    onChanged: (String? newValue) async {
                      setState(() {
                        dropownValue = newValue!;
                      });
                    },
                  ),
                ),
              )
            }
          ],*/
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17.0),
          child: Column(
            children: [
              Container(
                height: 38,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: AppColors.instance.tabBackgroundColor,
                  borderRadius: BorderRadius.circular(100),
                ),
                width: size.width,
                child: TabBar(
                  controller: tabController,
                  tabs: tabs,
                  unselectedLabelColor: Colors.grey,
                  labelColor: AppColors.secondaryColor,
                  isScrollable: false,
                  indicatorWeight: 1,
                  labelStyle: textStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(58, 26),
                        blurRadius: 68,
                        color: const Color(0xff232C5D).withValues(alpha:0.06),
                      )
                    ],
                    borderRadius: BorderRadius.circular(100),
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  dividerHeight: 0,
                  onTap: (e) {},
                ),
              ),
              const SizedBox(height: 33),
              if (tabController.index == 0) ...{const Today()} else if (tabController.index == 1) ...{const Weekly()} else if (tabController.index == 2) ...{const OverAll()}
            ],
          ),
        ),
        bottomNavigationBar: tabController.index == 2 || habitTrackerModel.isListEmpty
            ? const SizedBox()
            : Container(
                margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                height: 40,
                child: SquareFilledButton(
                  onTap: () {
                    habitTrackerModel.navigateToCreateHabit(context);
                  },
                  title: AppString.addNewHabit,
                ),
              ),
      ),
    );
  }
}

class HabitShimmer extends StatelessWidget {
  const HabitShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemCount: 10,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return ShimmerContainer(width: double.maxFinite, height: screenHeight(context) * .15);
        },
      ),
    );
  }
}

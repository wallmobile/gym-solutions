import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/front_back_tab_bar.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../view_model/dashboard/new_workout/workout_view_model.dart';
import 'widgets/layout_widget.dart';

class SelectBodyPartScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const SelectBodyPartScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<SelectBodyPartScreen> createState() => _SelectBodyPartScreenState();
}

class _SelectBodyPartScreenState extends State<SelectBodyPartScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    },);
  }

  void initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    classesViewModel.customerUserId = widget.customerUserId;
    classesViewModel.trainerId = widget.trainerId;
    await classesViewModel.fetchExerciseTypeBodyParts(context: context);
  }


  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return LayoutWidget(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: textWidget(title: AppString.selectBodyPart, fontSize: screenWidth(context) * .043, fontWeight: FontWeight.w600),
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new_outlined),
          ),
        ),
        body: workoutTrackerViewModel.isLoading
            ? const SelectBodyPartShimmer()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(text: AppString.what, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                            TextSpan(text: AppString.areas, style: textStyleWidget(screenWidth(context) * .04,AppColors.secondaryColor, FontWeight.w600)),
                            TextSpan(text: AppString.wouldYouLike, style: textStyleWidget(screenWidth(context) * .04, AppColors.instance.textColor, FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const FrontBackTabBar(),
                    const SizedBox(height: 10),
                    if (workoutTrackerViewModel.isFront && workoutTrackerViewModel.frontBodyPart.isNotEmpty && !workoutTrackerViewModel.isLoading)
                     const FrontWidget(),
                    if (!workoutTrackerViewModel.isFront && workoutTrackerViewModel.backBodyPart.isNotEmpty && !workoutTrackerViewModel.isLoading)
                     const BackWidget(),
                  ],
                ),
              ),
        bottomNavigationBar: workoutTrackerViewModel.isLoading
            ? const SizedBox()
            : Container(
                height: 44,
                width: screenWidth(context) * .7,
                margin: const EdgeInsets.fromLTRB(40, 10, 40, 20),
                child: SquareFilledButton(
                  onTap: () {
                    workoutTrackerViewModel.navigateToSelectExercise(context: context);
                  },
                  title: AppString.next,
                  padding: EdgeInsets.zero,
                ),
              ),
      ),
    );
  }
}


class FrontWidget extends StatefulWidget {
  const FrontWidget({super.key});

  @override
  State<FrontWidget> createState() => _FrontWidgetState();
}

class _FrontWidgetState extends State<FrontWidget> {
  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return  Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: SizedBox(
            height: screenHeight(context) * .77,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: workoutTrackerViewModel.frontBodyPart.length,
              itemBuilder: (context, index) {
                final model = workoutTrackerViewModel.frontBodyPart[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      model.isSelected = !model.isSelected;
                      workoutTrackerViewModel.selectedFrontBodyPart.clear();
                      workoutTrackerViewModel.selectedFrontBodyPart.addAll(workoutTrackerViewModel.frontBodyPart.where((element) => element.isSelected));
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    constraints: const BoxConstraints(maxWidth: 125),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: model.isSelected ?AppColors.secondaryColor : Colors.grey.shade300)),
                    child: textWidget(
                        title: model.displayLocaleName, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500, color: model.isSelected ?AppColors.secondaryColor : AppColors.instance.textColor),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14)
            ),
            height: screenHeight(context) * .88,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: SvgPicture.asset(
                    'assets/body_parts/${workoutTrackerViewModel.customerGender.toLowerCase()}/${workoutTrackerViewModel.customerGender.toLowerCase()}-front.svg',
                    height: screenHeight(context) * .88,
                  ),
                ),
                ...workoutTrackerViewModel.selectedFrontBodyPart.map((e) {
                  return Align(
                    alignment: Alignment.topCenter,
                    child: e.path.isNotEmpty
                        ? SvgPicture.asset(
                            e.path,
                            height: screenHeight(context) * .88,
                          )
                        : const SizedBox(),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


class BackWidget extends StatefulWidget {
  const BackWidget({super.key});

  @override
  State<BackWidget> createState() => _BackWidgetState();
}

class _BackWidgetState extends State<BackWidget> {
  @override
  Widget build(BuildContext context) {
    final workoutTrackerViewModel = context.watch<WorkoutTrackerViewModel>();
    return  Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: SizedBox(
            height: screenHeight(context) * .77,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: workoutTrackerViewModel.backBodyPart.length,
              itemBuilder: (context, index) {
                final model = workoutTrackerViewModel.backBodyPart[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      model.isSelected = !model.isSelected;
                      workoutTrackerViewModel.selectedBackBodyPart.clear();
                      workoutTrackerViewModel.selectedBackBodyPart.addAll(workoutTrackerViewModel.backBodyPart.where((element) => element.isSelected));
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    constraints: const BoxConstraints(maxWidth: 125),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: model.isSelected ?AppColors.secondaryColor : Colors.grey.shade300)),
                    child: textWidget(
                        title: model.displayLocaleName, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500, color: model.isSelected ?AppColors.secondaryColor : AppColors.instance.textColor),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
            color: Colors.white,
             borderRadius: BorderRadius.circular(14)
            ),
            height: screenHeight(context) * .88,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: SvgPicture.asset(
                    'assets/body_parts/${workoutTrackerViewModel.customerGender.toLowerCase()}/${workoutTrackerViewModel.customerGender.toLowerCase()}-back.svg',
                    height: screenHeight(context) * .88,
                  ),
                ),
                ...workoutTrackerViewModel.selectedBackBodyPart.map((e) {
                  return Align(
                    alignment: Alignment.topCenter,
                    child: e.path.isNotEmpty ? SvgPicture.asset(e.path, height: screenHeight(context) * .88) : const SizedBox(),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}




class SelectBodyPartShimmer extends StatelessWidget {
  const SelectBodyPartShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child:Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          ShimmerContainer(height: 20, width: screenWidth(context) * .8),
          const SizedBox(height: 16),
          ShimmerContainer(height: 16, width: screenWidth(context) * .6),
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShimmerContainer(
                height: screenWidth(context) * .8,
                width : screenWidth(context) * .44,
              ),
              const SizedBox(width: 14),
              ShimmerContainer(
                height: screenWidth(context) * .8,
                width : screenWidth(context) * .44,
              ),
            ],
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';
import 'package:strong_kiddo/view_model/dashboard/new_workout/workout_view_model.dart';

import '../../../../utils/app_colors.dart';


void showApplyFilterPopup(BuildContext context,VoidCallback onApplyFilter){
  showDialog(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    builder: (context) {
    return Dialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.transparent)),
      child:  ApplyFilter(onApplyFilter:onApplyFilter,),
    );
  },);
}

class ApplyFilter extends StatefulWidget {
  final  VoidCallback onApplyFilter;
  const ApplyFilter({super.key, required this.onApplyFilter});

  @override
  State<ApplyFilter> createState() => _ApplyFilterState();
}

class _ApplyFilterState extends State<ApplyFilter> {
  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return SizedBox(
      height: screenHeight(context),
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                textWidget(title: AppString.applyFilter, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
                const SizedBox(height: 14),
                ListView.builder(
                  itemCount: workoutViewModel.filters.length,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final model = workoutViewModel.filters[index];
                    return GestureDetector(
                      onTap: () {
                        workoutViewModel.selectFilter(model);
                      },
                      child: Container(
                        width: double.maxFinite,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                          color: model.isSelected ? Colors.blue : Theme.of(context).scaffoldBackgroundColor,
                        ),
                        child: ListTile(
                          leading: model.isSelected ? const Icon(Icons.check_circle, color: Colors.white,size: 24) : null,
                          contentPadding: EdgeInsets.zero,
                          horizontalTitleGap: 4,
                          dense: true,
                          title: Text(
                            model.name,
                            style: textStyleWidget(
                              screenWidth(context) * .025,
                              model.isSelected ? Colors.white : AppColors.instance.textColor,
                              FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 54),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 48,
              margin: const EdgeInsets.fromLTRB(14,0,14,14),
              child: SquareFilledButton(
                title: AppString.applyFilter,
                onTap: ()=> widget.onApplyFilter.call(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


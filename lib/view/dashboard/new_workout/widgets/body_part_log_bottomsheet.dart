import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../model/dashboard/new_workout/body_part_sessions_log.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_string.dart';
import '../../../../utils/common_widgets.dart';
import '../../../../view_model/dashboard/new_workout/workout_view_model.dart';

void showBodyPartBottomSheet({
  required BuildContext context,
  BodyPartSessionsLog? model,
  required String bodyPart,
}) {
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    useSafeArea: true,
    builder: (context) {
      return BodyPartLogBottomsheet(model: model, bodyPart: bodyPart,);
    },
  );
}

class BodyPartLogBottomsheet extends StatefulWidget {
  final BodyPartSessionsLog? model;
  final String bodyPart;
  const BodyPartLogBottomsheet({super.key, this.model, required this.bodyPart});

  @override
  State<BodyPartLogBottomsheet> createState() => _BodyPartLogBottomsheetState();
}

class _BodyPartLogBottomsheetState extends State<BodyPartLogBottomsheet> {
  String errorString = '';
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final classesViewModel = Provider.of<WorkoutTrackerViewModel>(context, listen: false);
    await classesViewModel.recordSessionBodypart(context: context,bodyPart: widget.bodyPart);
  }

  @override
  Widget build(BuildContext context) {
    final workoutViewModel = context.watch<WorkoutTrackerViewModel>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {},
      child: Container(
        height: screenOriginalHeight(context) * .7,
        decoration: BoxDecoration(
          color: AppColors.instance.whiteBlack,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 4,
              width: 70,
              margin: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: AppColors.instance.shadowColor,
              ),
            ),
            textWidget(title: AppString.selectBodyPart, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 16),
            if (workoutViewModel.listLoading) const Expanded(child: Center(child: CircularProgressIndicator())),
            if (!workoutViewModel.listLoading && workoutViewModel.sessionBodyList.isEmpty)
              Expanded(
                child: Center(
                  child: EmptyWidget(title: AppString.noDataFound),
                ),
              ),
            if (!workoutViewModel.listLoading && workoutViewModel.sessionBodyList.isNotEmpty)
              Expanded(
                child: ListView.separated(
                  itemCount: workoutViewModel.sessionBodyList.length,
                  separatorBuilder: (context, index) => const Divider(color: Colors.grey),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    final model = workoutViewModel.sessionBodyList[index];
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      onTap: () {
                        setState(() {
                          model.isSelected = !model.isSelected;
                        });
                      },
                      leading: Text(model.bodyPartName),
                      trailing: model.isSelected
                          ? Icon(Icons.check_circle, color: AppColors.secondaryColor, size: 24)
                          : const Icon(
                              Icons.check,
                              color: Colors.grey,
                              size: 20,
                            ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 16),
            Container(
              height: 48,
              margin: const EdgeInsets.fromLTRB(40, 0, 40, 0),
              child: SquareFilledButton(
                onTap: () {
                  workoutViewModel.selectBodyPart(context, widget.model);
                },
                title: AppString.submit,
                color: AppColors.secondaryColor,
              ),
            ),
            if (errorString.isNotEmpty) ...[
              const SizedBox(height: 10),
              textWidget(title: errorString, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500, color: Colors.redAccent),
            ],
            const SizedBox(height: 20)
          ],
        ),
      ),
    );
  }
}

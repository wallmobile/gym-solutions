import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../utils/app_colors.dart';


void showStartWorkoutPopup({required BuildContext context, required Function() onConfirm, required Function() onCancel}){
  showDialog(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    builder: (context) {
    return Dialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
      child: StartWorkoutPopup(onConfirm: onConfirm,onCancel: onCancel,),
    );
  },);
}


class StartWorkoutPopup extends StatelessWidget {
  final Function() onConfirm;
  final Function() onCancel;
  const StartWorkoutPopup({super.key, required this.onConfirm,required this.onCancel,});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          textWidget(
            title: AppString.startWorkout,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .035,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 24),
          textWidget(
            title: AppString.startWorkoutMessage,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .03,
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: SquareFilledButton(onTap: onConfirm, title: AppString.yes),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SquareFilledButton(
                  onTap: onCancel,
                  title: AppString.no,
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderColor: Colors.redAccent,
                  textColor: Colors.redAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }
}

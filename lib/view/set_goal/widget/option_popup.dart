import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../utils/app_colors.dart';

void showOptionPopup({
  required BuildContext context,
  required Function() onConfirm,
  required Function() onCancel,
  String? confirmText,
  String? cancelText,
}) {
  showDialog(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    builder: (context) {
      return Dialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
        child: OptionPopup(onConfirm: onConfirm,onCancel: onCancel,confirmText: confirmText,cancelText: cancelText,),
      );
    },);
}


class OptionPopup extends StatelessWidget {
  final Function() onConfirm;
  final Function() onCancel;
  final String? confirmText;
  final String? cancelText;

  const OptionPopup({
    super.key,
    required this.onConfirm,
    required this.onCancel,
    this.confirmText,
    this.cancelText,
  });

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
            title: AppString.chooseOption,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .04,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 24),
          SquareFilledButton(onTap: onConfirm, title: confirmText ?? AppString.setManually),
          const SizedBox(height: 14),
          SquareFilledButton(
            onTap: onCancel,
            title: cancelText ?? AppString.skipAndSetLater,
            color: Theme.of(context).scaffoldBackgroundColor,
            borderColor: Colors.grey,
            textColor: AppColors.secondaryColor,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

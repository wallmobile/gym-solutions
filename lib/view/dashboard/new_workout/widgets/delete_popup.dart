import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../utils/app_colors.dart';

void showDeletePopUp({
  required BuildContext context,
  required Function() onConfirm,
  required Function() onCancel,
  IconData? icon,
  bool? isYesOnly,
  Color? iconColor,
  String? confirmText,
  String? cancelText,
  required String title,
  required String subTitle,
}) {
  showDialog(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    builder: (context) {
      return LayoutWidget(
        background: Colors.black12,
        child: Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
          child: DeletePopUp(
            onConfirm: onConfirm,
            onCancel: onCancel,
            title: title,
            subTitle: subTitle,
            iconColor: iconColor,
            icon: icon,
            isYesOnly: isYesOnly ?? false,
            confirmText: confirmText,
            cancelText: cancelText,
          ),
        ),
      );
    },
  );
}

class DeletePopUp extends StatelessWidget {
  final Function() onConfirm;
  final Function() onCancel;
  final String title;
  final IconData? icon;
  final Color? iconColor;
  final String subTitle;
  final bool isYesOnly;
  final String? confirmText;
  final String? cancelText;
  const DeletePopUp({
    super.key,
    required this.onConfirm,
    required this.onCancel,
    required this.title,
    required this.subTitle,
    this.icon,
    this.iconColor,
    required this.isYesOnly,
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
          FaIcon(icon ?? FontAwesomeIcons.trashCan, size: 50, color: iconColor ?? Colors.redAccent),
          const SizedBox(height: 18),
          textWidget(
            title: title,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .035,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          textWidget(
            title: subTitle,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .03,
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 24),
          if (!isYesOnly)
            Row(
              children: [
                Expanded(
                  child: SquareFilledButton(
                    onTap: onConfirm,
                    title: confirmText ?? AppString.yes,
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderColor: Colors.redAccent,
                    textColor: Colors.redAccent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SquareFilledButton(onTap: onCancel, title: cancelText ?? AppString.no),
                ),
              ],
            ),
          if (isYesOnly)
            SquareFilledButton(
              onTap: onConfirm,
              title: confirmText ?? AppString.yes,
            ),
        ],
      ),
    );
  }
}

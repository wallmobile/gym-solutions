import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/utils/platform_utils.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../../utils/app_colors.dart';

void showConfirmationPopup({
  required BuildContext context,
  required Function() onConfirm,
  Function()? onCancel,
  required String title,
  String? confirmText,
  String? cancelText,
  bool isConfirmOnly = true,
  bool showGif = false,
  required String subTitle,
  String? imagePath,
  String? lottieJson,
}) {
  showDialog(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    barrierDismissible: false,
    builder: (context) {
      return LayoutWidget(
        background: Colors.black12,
        child: Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.transparent)),
          child: ConfirmationPopup(
            onConfirm: onConfirm,
            onCancel: onCancel,
            title: title,
            subTitle: subTitle,
            imagePath: imagePath,
            lottieJson: lottieJson,
            confirmText: confirmText,
            isConfirmOnly: isConfirmOnly,
            showGif: showGif,
            cancelText: cancelText,
          ),
        ),
      );
    },
  );
}

class ConfirmationPopup extends StatelessWidget {
  final Function() onConfirm;
  final Function()? onCancel;
  final String title;
  final String subTitle;
  final String? imagePath;
  final String? lottieJson;
  final String? confirmText;
  final String? cancelText;
  final bool isConfirmOnly;
  final bool showGif;

  const ConfirmationPopup({
    super.key,
    required this.onConfirm,
    required this.onCancel,
    required this.title,
    required this.subTitle,
    this.imagePath,
    this.lottieJson,
    this.confirmText,
    this.cancelText,
    this.isConfirmOnly = true,
    this.showGif = false,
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
          if (PlatformUtils.isMobile) Lottie.asset(lottieJson ?? AppString.successAnimation, repeat: true),
          if (!PlatformUtils.isMobile && imagePath != null && imagePath!.isNotEmpty && !showGif)
            SvgPicture.asset(
              imagePath!,
              width: double.maxFinite,
              height: screenWidth(context) * .3,
              fit: BoxFit.fitHeight,
            ),
          if (!PlatformUtils.isMobile && showGif)
            Image.asset(
              'assets/images/success.gif',
              width: double.maxFinite,
              height: screenWidth(context) * .3,
            ),
          textWidget(
            title: title,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .04,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 12),
          textWidget(
            title: subTitle,
            textAlign: TextAlign.center,
            fontSize: screenWidth(context) * .03,
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 24),
          if (isConfirmOnly)
            Row(
              children: [
                Expanded(
                  child: SquareFilledButton(
                    onTap: onConfirm,
                    title: confirmText ?? AppString.yes,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SquareFilledButton(
                    onTap: onCancel ??
                        () {
                          Navigator.pop(context);
                        },
                    title: cancelText ?? AppString.no,
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderColor: Colors.redAccent,
                    textColor: Colors.redAccent,
                  ),
                ),
              ],
            ),
          if (!isConfirmOnly)
            SquareFilledButton(
              onTap: onConfirm,
              title: confirmText ?? AppString.yes,
            ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }
}

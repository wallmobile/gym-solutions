import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/widgets/mandatory_text_widget.dart';

import '../../utils/app_colors.dart';
import '../dashboard/new_workout/widgets/push_up_tile.dart';

class TextfieldWithUnit extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String unit;
  final String title;
  final TextInputType? keyboardType;
  final int maxLines;
  final List<String>? autofillHints;
  final bool onlyNumbersAllowed;
  final bool showTitle;
  final bool isMandatory;
  final bool isUnitVisble;
  final bool? readOnly;
  final Widget? prefix;
  final Widget? suffix;
  final EdgeInsets? padding;
  final EdgeInsets? contentPadding;
  final void Function()? onTap;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter> inputFormatters;

  const TextfieldWithUnit({
    super.key,
    required this.controller,
    required this.title,
    required this.hintText,
    this.unit = '',
    this.maxLines = 1,
    this.keyboardType,
    this.onlyNumbersAllowed = true,
    this.readOnly,
    this.showTitle = true,
    this.autofillHints,
    this.isUnitVisble = true,
    this.prefix,
    this.suffix,
    this.padding,
    this.contentPadding,
    this.onTap,
    this.textInputAction,
    this.inputFormatters = const [],
    this.isMandatory = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTitle) ...[
          MandatoryTextWidget(title: title, isMandatory: isMandatory),
          const SizedBox(height: 8),
        ],
        Container(
          padding: padding ?? const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: isUnitVisble
              ? Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        onChanged: (v) {},
                        onTap: onTap,
                        readOnly: readOnly ?? false,
                        cursorColor: AppColors.instance.antiScaffoldColor,
                        keyboardType: keyboardType ?? numberKeyboard,
                        autofocus: false,
                        maxLines: maxLines,
                        style: textStyle(),
                        autocorrect: true,
                        textInputAction: textInputAction,
                        inputFormatters: onlyNumbersAllowed ? [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))] : inputFormatters,
                        autofillHints: autofillHints ?? const ['10', "20", "30"],
                        decoration: InputDecoration(
                          hintText: hintText,
                          border: InputBorder.none,
                          prefixIcon: prefix,
                          suffixIcon: suffix,
                          contentPadding: contentPadding ?? const EdgeInsets.symmetric(vertical: 4),
                          hintStyle: textStyle(color: Colors.grey, fontWeight: FontWeight.w400, fontSize: screenWidth(context) * .027),
                          disabledBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    if (unit.isNotEmpty)
                      Text(
                        unit,
                        style: textStyle(
                          fontSize: screenWidth(context) * .03,
                          color: AppColors.primaryLightColor,
                        ),
                      ),
                  ],
                )
              : TextField(
                  controller: controller,
                  onChanged: (v) {},
                  onTap: onTap,
                  cursorColor: AppColors.instance.antiScaffoldColor,
                  keyboardType: keyboardType ?? numberKeyboard,
                  autofocus: false,
                  readOnly: readOnly ?? false,
                  maxLines: maxLines,
                  style: textStyle(),
                  autocorrect: true,
                  textInputAction: textInputAction,
                  inputFormatters: onlyNumbersAllowed ? [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))] : inputFormatters,
                  autofillHints: autofillHints ?? const ['10', "20", "30"],
                  decoration: InputDecoration(
                    hintText: hintText,
                    border: InputBorder.none,
                    prefixIcon: prefix,
                    suffixIcon: suffix,
                    contentPadding: contentPadding ?? const EdgeInsets.symmetric(vertical: 4),
                    hintStyle: textStyle(color: Colors.grey, fontWeight: FontWeight.w400, fontSize: screenWidth(context) * .027),
                    disabledBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                  ),
                ),
        ),
      ],
    );
  }
}

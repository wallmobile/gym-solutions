import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/square_filled_button.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../dashboard/new_workout/widgets/push_up_tile.dart';

class DatePickerBottomSheet extends StatefulWidget {
  final String? title, hintText, suffixText;
  final double? initialChildSize;
  final IconData? prefixIcon;
  final Color? prefixIconColor;
  final DateTime? selectedDate;
  final double minChildSize;
  final TextEditingController? controller;
  final void Function()? onSubmit;
  final void Function()? onDatePickerPress;

  const DatePickerBottomSheet({
    super.key,
    required this.title,
    required this.hintText,
    required this.initialChildSize,
    required this.prefixIcon,
    required this.prefixIconColor,
    required this.selectedDate,
    required this.suffixText,
    required this.controller,
    required this.onSubmit,
    required this.onDatePickerPress,
    this.minChildSize = 0.3,
  });

  @override
  State<DatePickerBottomSheet> createState() => _DatePickerBottomSheetState();
}

class _DatePickerBottomSheetState extends State<DatePickerBottomSheet> {
  @override
  Widget build(BuildContext context) {

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: widget.initialChildSize!,
      maxChildSize: 0.9,
      minChildSize: widget.minChildSize,
      builder: (context, scrollController) => SingleChildScrollView(
        controller: scrollController,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: AlignmentDirectional.topCenter,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                    top: 13,
                    child: Container(
                      width: 90,
                      height: 6,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: const Color(0xffb2b2b2)),
                    )),
                Column(
                  children: [
                    const SizedBox(
                      height: 27,
                    ),
                    textWidget(title: widget.title, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w500),
                    const Divider(),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.controller != null)
                    textFormFieldWidget(
                      context: context,
                      labelText: widget.hintText,
                      fontSize: screenWidth(context)  * 0.042,
                      autoFocus: true,
                      textEditingController: widget.controller,
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                      keyboardType: numberKeyboard,
                      maxLines: 1,
                      maxLength: 5,
                      border: OutlineInputBorder(
                          borderSide: BorderSide(
                        color: AppColors.hintLabelTextColor,
                      )),
                      prefixWidget: Icon(widget.prefixIcon, color: widget.prefixIconColor),
                      prefixTextColor: Theme.of(context).primaryColor,
                      suffixText: widget.suffixText,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please ${widget.hintText}';
                        }
                        return null;
                      },
                      onChanged: (String value) {},
                      onTapped: () {},
                    ),
                  const SizedBox(height: 16),
                  widget.selectedDate == null
                      ? Container()
                      : ClipPath(
                          clipper: const ShapeBorderClipper(shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4)))),
                          child: GestureDetector(
                            onTap: widget.onDatePickerPress,
                            child: Container(
                              height: 44,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: isLightMode(context) ? AppColors.whiteColor : AppColors.blackColor,
                                border: Border(
                                  bottom: BorderSide(color: AppColors.secondaryColor, width: 1.5),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    textWidget(
                                      title: DateFormat('dd/MM/yyyy').format(widget.selectedDate!),
                                      fontSize: screenWidth(context)  * 0.04,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    Icon(Icons.calendar_month_outlined, color: AppColors.secondaryColor),
                                  ],
                                ),
                              ),
                            ),
                          )),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: SquareFilledButton(
                              title: AppString.cancel,
                              textColor: AppColors.redCherry,
                              borderColor: AppColors.redCherry,
                              color: Colors.transparent,
                              onTap: () {
                                navigateToPreviousScreen(context);
                              }),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: SquareFilledButton(
                            title: AppString.submit,
                            onTap: () {
                              widget.onSubmit?.call();
                            },
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
class DatePickerWidget extends StatefulWidget {
  final TextEditingController? controller;
  DateTime? selectedDate;

  DatePickerWidget({
    super.key,
    required this.controller,
    required this.selectedDate,
  });

  @override
  State<DatePickerWidget> createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return  textFormFieldBorderWidget(
      labelText: AppString.dateOfBirth,
      hintText: AppString.dateOfBirth,
      prefixWidget: Icon(Icons.calendar_month_outlined,color: Theme.of(context).textTheme.titleMedium?.color),
      textEditingController: widget.controller,
      validator: (value) {return null;},
      onChanged: (String value) {},
      onTapped:() async{
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: widget.selectedDate,
          firstDate: DateTime(1950),
          lastDate: DateTime(2050),
        );
        if (picked != null && picked != widget.selectedDate) {
          widget.selectedDate = picked;
          widget.controller!.text = DateFormat("dd/MM/yyyy").format(widget.selectedDate!);
        }
      },
      fontSize: screenWidth * 0.033,
      keyboardType: TextInputType.text,
      inputFormatters: [],
      autoFocus: false, initialValue: null, maxLines: null, maxLength: null, readOnly: true, obscureText: false,
      context: context, icon: null,
      border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.greyBlurColor,)
      ),
      suffixWidget: null, suffixText: null,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../utils/common_widgets.dart';

class DatePickerTextFieldWidget extends StatefulWidget {
  final TextEditingController? textEditingController;
  final String? labelText;
  final DateTime? selectedDate;

  const DatePickerTextFieldWidget({
    super.key,
    required this.textEditingController,
    required this.labelText,
    required this.selectedDate,
  });

  @override
  State<DatePickerTextFieldWidget> createState() => _DatePickerTextFieldWidgetState();
}

class _DatePickerTextFieldWidgetState extends State<DatePickerTextFieldWidget> {

  Future<void> pickDate(DateTime selectedDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate)
    {
      setState(() {
        selectedDate = picked;
        widget.textEditingController!.text = DateFormat("dd/MM/yyyy").format(selectedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return textFormFieldBorderWidget(
      labelText: widget.labelText,
      textEditingController: widget.textEditingController,
      context: context,
      fontSize: screenWidth * 0.038,
      keyboardType: TextInputType.text,
      readOnly: true,
      prefixWidget: const Icon(Icons.calendar_month,size: 19,),
      // validator:  (value) {}, onChanged:(String value) {},
      onTapped:() async{
        await pickDate(widget.selectedDate!);
      },
    );
  }
}


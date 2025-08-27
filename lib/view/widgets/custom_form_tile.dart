import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/my_profile/question.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/widgets/mandatory_text_widget.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

class CustomFormTile extends StatefulWidget {
  final Question question;

  const CustomFormTile({super.key, required this.question});

  @override
  State<CustomFormTile> createState() => _CustomFormTileState();
}

class _CustomFormTileState extends State<CustomFormTile> {
  @override
  Widget build(BuildContext context) {
    switch (widget.question.type) {
      case 'TEXT':
        return TextfieldWithUnit(
          controller: widget.question.controller,
          title: widget.question.label,
          hintText: widget.question.label,
          isMandatory: widget.question.required,
          onlyNumbersAllowed: false,
          keyboardType: TextInputType.text,
        );
      case 'SINGLE_SELECT':
        return SingleSelectWidget(question: widget.question);
      case 'MULTI_SELECT':
        return MultiSelectWidget(question: widget.question);
    }
    return SizedBox.shrink();
  }
}

class SingleSelectWidget extends StatefulWidget {
  final Question question;

  const SingleSelectWidget({super.key, required this.question});

  @override
  State<SingleSelectWidget> createState() => _SingleSelectWidgetState();
}

class _SingleSelectWidgetState extends State<SingleSelectWidget> {
  @override
  void initState() {
    super.initState();
    if (widget.question.options.isNotEmpty) {
      widget.question.selectedOption = widget.question.options.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MandatoryTextWidget(title: widget.question.label, isMandatory: widget.question.required),
        ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 10),
          itemCount: widget.question.options.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final option = widget.question.options[index];
            return ListTile(
              title: Text(option.optionLabel, style: textStyle()),
              trailing: Radio<Options>(
                value: option,
                groupValue: widget.question.selectedOption,
                onChanged: (val) {
                  setState(() {
                    widget.question.selectedOption = val;
                  });
                },
              ),
              onTap: () {
                setState(() {
                  widget.question.selectedOption = option;
                });
              },
            );
          },
        ),
      ],
    );
  }
}

class MultiSelectWidget extends StatefulWidget {
  final Question question;

  const MultiSelectWidget({super.key, required this.question});

  @override
  State<MultiSelectWidget> createState() => _MultiSelectWidgetState();
}

class _MultiSelectWidgetState extends State<MultiSelectWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MandatoryTextWidget(title: widget.question.label, isMandatory: widget.question.required),
        ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 10),
          itemCount: widget.question.options.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final option = widget.question.options[index];
            return CheckboxListTile(
              value: option.isSelected,
              checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              title: Text(option.optionLabel, style: textStyle()),
              onChanged: (value) {
                setState(() {
                  option.isSelected = value ?? false;
                });
              },
            );
          },
        ),
      ],
    );
  }
}

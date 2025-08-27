import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/dashboard/new_workout/filter.dart';

import '../../utils/app_colors.dart';
import '../../utils/common_widgets.dart';

class TitleDropDown extends StatelessWidget {
  final List<Filter> list;
  final String title;
  final String hintText;
  final Filter? dropDownValue;
  final bool showTitle;
  final bool isMandatory;
  final Widget? prefix;
  final EdgeInsets? padding;
  final void Function(Filter?) onChanged;

  const TitleDropDown({
    super.key,
    required this.list,
    required this.title,
    required this.hintText,
    required this.onChanged,
    this.dropDownValue,
    this.showTitle = true,
    this.isMandatory = false,
    this.prefix,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
                children: [
                  TextSpan(
                    text: " $title",
                    style: textStyle(
                      fontSize: screenWidth(context) * .03,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if(isMandatory)
                    TextSpan(
                      text: " *",
                      style: textStyle(
                          fontSize: screenWidth(context) * .03,
                          fontWeight: FontWeight.w500,
                          color: AppColors.redCherry
                      ),
                    ),
                ]
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          width: double.maxFinite,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 4,vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if(prefix != null)...[
                const SizedBox(width: 4),
                prefix!,
                const SizedBox(width: 4),
              ],
              Expanded(
                child: DropdownButton<Filter>(
                  style: textStyle(color: AppColors.primaryLightColor),
                  isDense: true,
                  iconEnabledColor: AppColors.primaryLightColor,
                  isExpanded: true,
                  hint: Text(
                    hintText,
                    style: textStyle(color: AppColors.primaryLightColor, fontWeight: FontWeight.w400,fontSize: screenWidth(context) * .025,),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                  disabledHint: Text(
                    hintText,
                    style: textStyle(color: AppColors.primaryLightColor, fontWeight: FontWeight.w400, fontSize: screenWidth(context) * .25),
                  ),
                  dropdownColor: Theme.of(context).cardColor,
                  value: dropDownValue,
                  items: list.map<DropdownMenuItem<Filter>>((Filter value) {
                    return DropdownMenuItem<Filter>(
                      value: value,
                      child: Text(value.name,style:textStyle(fontSize: screenWidth(context)*.03,color: AppColors.secondaryColor),),
                    );
                  }).toList(),
                  underline: const SizedBox.shrink(),
                  focusColor: Colors.transparent,
                  onChanged: (newValue) => onChanged.call(newValue),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

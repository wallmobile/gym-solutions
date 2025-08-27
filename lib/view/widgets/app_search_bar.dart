import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/common_widgets.dart';

class AppSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onChanged;
  final Function()? onCancel;
  final Color? borderColor;
  final String hintText;
  final Color? cursorColor;

  const AppSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.hintText,
    this.cursorColor,
    this.onCancel,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: borderColor ?? Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(Icons.search_outlined, color: AppColors.instance.antiScaffoldColor),
          const SizedBox(width: 2),
          Expanded(
            child: TextFormField(
              controller: controller,
              onChanged: (value) {
                onChanged.call(value);
              },
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              cursorColor: cursorColor ?? AppColors.secondaryColor,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  isDense: true,
                  hintText: hintText,
                  hintStyle: textStyle(color: Colors.grey)),
            ),
          ),
          if (onCancel != null)
            GestureDetector(
              onTap: onCancel,
              child: Icon(Icons.close, color: AppColors.instance.antiScaffoldColor, size: 16),
            ),
          const SizedBox(width: 2),
        ],
      ),
    );
  }
}

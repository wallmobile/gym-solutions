import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_extension_utils.dart';
import 'package:strong_kiddo/utils/app_string.dart';

class ReadMoreTextWidget extends StatelessWidget {
  final String text;
  final int maxLines;
  final TextStyle style;

  const ReadMoreTextWidget({super.key, required this.text, this.maxLines = 2, required this.style});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            text.trim(),
            style: style,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if(text.runes.length > 100)
        GestureDetector(
          onTap: () {
            showReadMoreBottomSheet(context, text, style);
          },
          child: Text(
            AppString.readMore.capitalizeFirst,
            style: style.copyWith(color: AppColors.primaryLightColor),
          ),
        ),
      ],
    );
  }
}

class ReadMoreBottomsheet extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;

  const ReadMoreBottomsheet({super.key, required this.text, this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 3,
              width: 96,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
              ),
            ),
            SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                text,
                style: textStyle,
              ),
            )
          ],
        ),
      ),
    );
  }
}

void showReadMoreBottomSheet(BuildContext context, String text, TextStyle? textStyle) {
  showModalBottomSheet(
    context: context,
    barrierColor: Colors.black12,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      ),
    ),
    builder: (context) => ReadMoreBottomsheet(text: text, textStyle: textStyle),
    isScrollControlled: true,
    enableDrag: true,
    isDismissible: true,
  );
}
